#!/usr/bin/env bash

set -euo pipefail
shopt -s nullglob

source utils.sh

trap "abort" INT

if [ "${1-}" = "clean" ]; then
	rm -r "$TEMP_DIR" "$BUILD_DIR" build.md
	exit 0
fi

jq --version >/dev/null || abort "\`jq\` is not installed. install it with 'apt install jq' or equivalent"
java --version >/dev/null || abort "\`java\` is not installed. install it with 'apt install openjdk-21-jre' or equivalent"
zip --version >/dev/null || abort "\`zip\` is not installed. install it with 'apt install zip' or equivalent"

set_prebuilts

vtf() { if ! isoneof "${1}" "true" "false"; then abort "ERROR: '${1}' is not a valid option for '${2}': only true or false is allowed"; fi; }

# -- Main config --
toml_prep "${1:-config.toml}" || abort "could not find config file '${1:-config.toml}'\n\tUsage: $0 <config.toml>"
main_config_t=$(toml_get_table_main)
COMPRESSION_LEVEL=$(toml_get "$main_config_t" compression-level) || COMPRESSION_LEVEL="9"
if ! PARALLEL_JOBS=$(toml_get "$main_config_t" parallel-jobs); then
	if [ "$OS" = Android ]; then PARALLEL_JOBS=1; else PARALLEL_JOBS=$(nproc); fi
fi
PARALLEL_JOBS=1 # TODO: multiple jobs were broken by recent cli versions. and i cant bother to fix it so instead, i disable it.
REMOVE_RV_INTEGRATIONS_CHECKS=$(toml_get "$main_config_t" remove-rv-integrations-checks) || REMOVE_RV_INTEGRATIONS_CHECKS="true"
DEF_PATCHES_VER=$(toml_get "$main_config_t" patches-version) || DEF_PATCHES_VER="latest"
DEF_CLI_VER=$(toml_get "$main_config_t" cli-version) || DEF_CLI_VER="latest"
DEF_PATCHES_SRC=$(toml_get "$main_config_t" patches-source) || DEF_PATCHES_SRC="MorpheApp/morphe-patches"
DEF_CLI_SRC=$(toml_get "$main_config_t" cli-source) || DEF_CLI_SRC="MorpheApp/morphe-cli"
DEF_RV_BRAND=$(toml_get "$main_config_t" rv-brand) || DEF_RV_BRAND="Morphe"
mkdir -p "$TEMP_DIR" "$BUILD_DIR"
_clean_tmp # leftovers of an interrupted run: a half-downloaded tmp.* file makes the download wait for it forever

if [ "${2-}" = "--config-update" ]; then
	config_update
	exit 0
fi
# file name prefixes of every enabled app ("youtube-dualvot"), used by the workflow to carry unchanged apps over
if [ "${2-}" = "--list-prefixes" ]; then
	for table_name in $(toml_get_table_names); do
		t=$(toml_get_table "$table_name")
		enabled=$(toml_get "$t" enabled) || enabled=true
		if [ "$enabled" = false ]; then continue; fi
		a=$(toml_get "$t" app-name) || a=$table_name
		b=$(toml_get "$t" rv-brand) || b=$DEF_RV_BRAND
		a=${a,,} b=${b,,}
		echo "${a// /-}-${b// /-}"
	done
	exit 0
fi

: >build.md
ENABLE_MODULE_UPDATE=$(toml_get "$main_config_t" enable-module-update) || ENABLE_MODULE_UPDATE=true
if [ "$ENABLE_MODULE_UPDATE" = true ] && [ -z "${GITHUB_REPOSITORY-}" ]; then
	pr "You are building locally. Module updates will not be enabled."
	ENABLE_MODULE_UPDATE=false
fi
if ((COMPRESSION_LEVEL > 9)) || ((COMPRESSION_LEVEL < 0)); then abort "compression-level must be within 0-9"; fi

rm -rf module/bin/*/tmp.*
for file in "$TEMP_DIR"/*/changelog.md; do
	[ -f "$file" ] && : >"$file"
done

mkdir -p ${MODULE_TEMPLATE_DIR}/bin/arm64 ${MODULE_TEMPLATE_DIR}/bin/arm ${MODULE_TEMPLATE_DIR}/bin/x86 ${MODULE_TEMPLATE_DIR}/bin/x64

idx=0
for table_name in $(toml_get_table_names); do
	if [ -z "$table_name" ]; then continue; fi
	t=$(toml_get_table "$table_name")
	enabled=$(toml_get "$t" enabled) || enabled=true
	vtf "$enabled" "enabled"
	if [ "$enabled" = false ]; then continue; fi
	if ((idx >= PARALLEL_JOBS)); then
		wait -n
		idx=$((idx - 1))
	fi

	declare -A app_args=()
	patches_src=$(toml_get "$t" patches-source) || patches_src=$DEF_PATCHES_SRC
	patches_ver=$(toml_get "$t" patches-version) || patches_ver=$DEF_PATCHES_VER
	cli_src=$(toml_get "$t" cli-source) || cli_src=$DEF_CLI_SRC
	cli_ver=$(toml_get "$t" cli-version) || cli_ver=$DEF_CLI_VER

	if ! PREBUILTS="$(get_prebuilts "$cli_src" "$cli_ver" "$patches_src" "$patches_ver")"; then
		epr "Could not get prebuilts"
		report_skip "$table_name" "не удалось скачать патчи (${patches_src}, ${patches_ver}) или Morphe CLI."
		continue
	fi
	read -r patches_jar cli_jar <<<"$PREBUILTS"
	app_args[cli]=$cli_jar
	app_args[ptjar]=$patches_jar
	app_args[rv_brand]=$(toml_get "$t" rv-brand) || app_args[rv_brand]=$DEF_RV_BRAND
	app_args[patch_bundle]=$(toml_get "$t" patch-bundle) && vtf "${app_args[patch_bundle]}" "patch-bundle" || app_args[patch_bundle]="false"
	app_args[enable_update_checks]=$(toml_get "$t" enable-update-checks) && vtf "${app_args[enable_update_checks]}" "enable-update-checks" || app_args[enable_update_checks]="false"

	app_args[excluded_patches]=$(toml_get "$t" excluded-patches) || app_args[excluded_patches]=""
	if [ -n "${app_args[excluded_patches]}" ] && [[ ${app_args[excluded_patches]} != *'"'* ]]; then abort "patch names inside excluded-patches must be quoted"; fi
	app_args[included_patches]=$(toml_get "$t" included-patches) || app_args[included_patches]=""
	# patches excluded only from the root module / only from the non-root apk
	app_args[module_excluded_patches]=$(toml_get "$t" module-excluded-patches) || app_args[module_excluded_patches]=""
	if [ -n "${app_args[module_excluded_patches]}" ] && [[ ${app_args[module_excluded_patches]} != *'"'* ]]; then abort "patch names inside module-excluded-patches must be quoted"; fi
	app_args[apk_excluded_patches]=$(toml_get "$t" apk-excluded-patches) || app_args[apk_excluded_patches]=""
	if [ -n "${app_args[apk_excluded_patches]}" ] && [[ ${app_args[apk_excluded_patches]} != *'"'* ]]; then abort "patch names inside apk-excluded-patches must be quoted"; fi
	if [ -n "${app_args[included_patches]}" ] && [[ ${app_args[included_patches]} != *'"'* ]]; then abort "patch names inside included-patches must be quoted"; fi
	app_args[exclusive_patches]=$(toml_get "$t" exclusive-patches) && vtf "${app_args[exclusive_patches]}" "exclusive-patches" || app_args[exclusive_patches]=false
	app_args[version]=$(toml_get "$t" version) || app_args[version]="auto"
	app_args[app_name]=$(toml_get "$t" app-name) || app_args[app_name]=$table_name
	app_args[patcher_args]=$(toml_get "$t" patcher-args) || app_args[patcher_args]=""
	app_args[settings_defaults]=$(toml_get "$t" settings-defaults) || app_args[settings_defaults]=""
	app_args[table]=$table_name
	app_args[table_name]=$table_name
	app_args[patches_src]=$patches_src
	app_args[build_mode]=$(toml_get "$t" build-mode) && {
		if ! isoneof "${app_args[build_mode]}" both apk module; then
			abort "ERROR: build-mode '${app_args[build_mode]}' is not a valid option for '${table_name}': only 'both', 'apk' or 'module' is allowed"
		fi
	} || app_args[build_mode]=apk
	app_args[root_apk]=$(toml_get "$t" root-apk) && vtf "${app_args[root_apk]}" "root-apk" || app_args[root_apk]=false
	if [ "${app_args[root_apk]}" = true ] && [ "${app_args[build_mode]}" = apk ]; then
		abort "ERROR: root-apk needs build-mode 'both' or 'module' for '${table_name}'"
	fi
	# patches enabled only in the root apk (e.g. a higher version code against Play Store updates)
	app_args[root_included_patches]=$(toml_get "$t" root-apk-included-patches) || app_args[root_included_patches]=""
	if [ -n "${app_args[root_included_patches]}" ] && [[ ${app_args[root_included_patches]} != *'"'* ]]; then abort "patch names inside root-apk-included-patches must be quoted"; fi
	# a second patches bundle passed to the CLI next to the main one (e.g. universal patches from MorpheApp/morphe-patches).
	# Its patches are applied only if they are enabled by default or named in the patch lists above
	app_args[extra_ptjar]=""
	if extra_src=$(toml_get "$t" extra-patches-source); then
		extra_ver=$(toml_get "$t" extra-patches-version) || extra_ver=latest
		if ! extra_pb="$(get_prebuilts "$cli_src" "$cli_ver" "$extra_src" "$extra_ver")"; then
			epr "Could not get extra patches"
			report_skip "$table_name" "не удалось скачать дополнительные патчи (${extra_src}, ${extra_ver})."
			continue
		fi
		read -r extra_jar _ <<<"$extra_pb"
		app_args[extra_ptjar]=$extra_jar
	fi
	app_args[include_stock]=$(toml_get "$t" include-stock) && {
		if ! isoneof "${app_args[include_stock]}" disable merged split; then
			abort "ERROR: include-stock '${app_args[include_stock]}' is not a valid option for '${table_name}': only 'disable', 'merged' or 'split' is allowed"
		fi
	} || app_args[include_stock]=merged

	for dl_from in "${DL_SRCS[@]}"; do
		if app_args[${dl_from}_dlurl]=$(toml_get "$t" "${dl_from}-dlurl"); then
			app_args[${dl_from}_dlurl]=${app_args[${dl_from}_dlurl]%/}
			app_args[${dl_from}_dlurl]=${app_args[${dl_from}_dlurl]%download}
			app_args[${dl_from}_dlurl]=${app_args[${dl_from}_dlurl]%/}
			app_args[dl_from]=${dl_from}
		else
			app_args[${dl_from}_dlurl]=""
		fi
	done
	# APKMirror answers 403 to GitHub runners and Uptodown needs a captcha: don't even try them on GitHub
	# (they still work for local builds). Set MIRRORS_ON_CI=true to try them anyway.
	app_args[apkmirror_hint]=${app_args[apkmirror_dlurl]}
	# APKMirror works on GitHub through the home WireGuard tunnel (APKMIRROR_NETNS, set when it is up)
	if [ "${GITHUB_ACTIONS-}" = true ] && [ "${MIRRORS_ON_CI-}" != true ]; then
		if [ -z "${APKMIRROR_NETNS-}" ]; then app_args[apkmirror_dlurl]=""; fi
		app_args[uptodown_dlurl]=""
	fi
	# APKPure API is used for every app with a known package name (it works on GitHub too)
	if [ -n "${app_args[pkg_name]-}" ] || toml_get "$t" pkg-name >/dev/null; then
		app_args[apkpure_dlurl]="https://api.pureapk.com/m/v3/cms/app_version"
		# enough on its own: an app found only on APKPure needs no other dlurl
		app_args[dl_from]=${app_args[dl_from]:-apkpure}
	else
		app_args[apkpure_dlurl]=""
	fi
	# own storage of stock apks (the 'stock-apks' release), only when building on GitHub or with STOCK_REPO set
	if [ -n "${STOCK_REPO:-${GITHUB_REPOSITORY-}}" ]; then
		app_args[stock_dlurl]="https://api.github.com/repos/${STOCK_REPO:-${GITHUB_REPOSITORY}}/releases/tags/${STOCK_TAG}"
	else
		app_args[stock_dlurl]=""
	fi
	if [ -z "${app_args[dl_from]-}" ]; then abort "ERROR: no 'dlurl' option was set for '$table_name'. (${DL_SRCS[*]})"; fi
	app_args[arch]=$(toml_get "$t" arch) || app_args[arch]="all"
	if ! isoneof "${app_args[arch]}" "both" "all" "arm64-v8a" "arm-v7a" "x86_64" "x86"; then
		abort "wrong arch '${app_args[arch]}' for '$table_name'"
	fi

	app_args[pkg_name]=$(toml_get "$t" pkg-name) || app_args[pkg_name]=""
	app_args[dpi]=$(toml_get "$t" dpi) || app_args[dpi]=""
	table_name_f=${table_name,,}
	table_name_f=${table_name_f// /-}
	app_args[module_prop_name]=$(toml_get "$t" module-prop-name) || app_args[module_prop_name]="${table_name_f}-dualvot"

	if [ "${app_args[arch]}" = both ]; then
		app_args[table]="$table_name (arm64-v8a)"
		app_args[arch]="arm64-v8a"
		module_prop_name_b=${app_args[module_prop_name]}
		app_args[module_prop_name]="${module_prop_name_b}-arm64"
		idx=$((idx + 1))
		build_rv "$(declare -p app_args)" &
		app_args[table]="$table_name (arm-v7a)"
		app_args[arch]="arm-v7a"
		app_args[module_prop_name]="${module_prop_name_b}-arm"
		if ((idx >= PARALLEL_JOBS)); then
			wait -n
			idx=$((idx - 1))
		fi
		idx=$((idx + 1))
		build_rv "$(declare -p app_args)" &
	else
		if [ "${app_args[arch]}" = "arm64-v8a" ]; then
			app_args[module_prop_name]="${app_args[module_prop_name]}-arm64"
		elif [ "${app_args[arch]}" = "arm-v7a" ]; then
			app_args[module_prop_name]="${app_args[module_prop_name]}-arm"
		fi
		idx=$((idx + 1))
		build_rv "$(declare -p app_args)" &
	fi
done
wait
_clean_tmp
if [ -z "$(ls -A1 "${BUILD_DIR}")" ]; then abort "All builds failed."; fi

if [ -n "$(find "$BUILD_DIR" -maxdepth 1 -name '*.apk' ! -name '*[0-9]-root.apk')" ]; then
	# link the current MicroG-RE release for non-root APK users
	MICROG_URL="https://github.com/MorpheApp/MicroG-RE/releases/latest" MICROG_TAG="" MICROG_APK=""
	if MICROG_RESP=$(gh_req "https://api.github.com/repos/MorpheApp/MicroG-RE/releases/latest" -); then
		MICROG_TAG=$(jq -r '.tag_name // ""' <<<"$MICROG_RESP")
		MICROG_URL=$(jq -r ".html_url // \"$MICROG_URL\"" <<<"$MICROG_RESP")
		MICROG_APK=$(jq -r '[.assets[] | select(.name | test("-icon-arm64-v8a\\.apk$"))][0].browser_download_url // ""' <<<"$MICROG_RESP")
	fi
	log "\nNon-root APK requires [MicroG-RE${MICROG_TAG:+ $MICROG_TAG}](${MICROG_URL})"
	if [ -n "$MICROG_APK" ]; then log "MicroG-RE for arm64-v8a: [$(basename "$MICROG_APK")](${MICROG_APK})"; fi
fi
if [ -n "$(find "$BUILD_DIR" -maxdepth 1 -name '*[0-9]-root.apk')" ]; then
	log "Root APK (*-root.apk): original package name, no MicroG (YouTube: no stream spoofing). Full apk with native libs, install it in place of the original app with root"
fi
log "Use [zygisk-detach](https://github.com/j-hc/zygisk-detach) to detach the YouTube module from Play Store"
log "\nPatches: [dual-vot-patches](https://github.com/sashade8-ship-it/dual-vot-patches)"
log "Builder: [morphe-module](https://github.com/${GITHUB_REPOSITORY:-murikbmx/morphe-module}), based on [revanced-magisk-module](https://github.com/j-hc/revanced-magisk-module)\n"
log "$(cat "$TEMP_DIR"/*/changelog.md)"

SKIPPED=$(cat "$TEMP_DIR"/skipped 2>/dev/null || :)
if [ -n "$SKIPPED" ]; then
	log "\nSkipped:"
	log "$SKIPPED"
fi

pr "Done"
