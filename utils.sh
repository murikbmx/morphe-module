#!/usr/bin/env bash

MODULE_TEMPLATE_DIR="module"
CWD=$(pwd)
TEMP_DIR="temp"
BIN_DIR="bin"
BUILD_DIR="build"
# download sources, tried in this order:
#   stock     - own storage: the 'stock-apks' release of this repo (filled automatically by CI, or by hand)
#   archive   - archive.org mirror
#   apkpure   - APKPure app API (works on GitHub), used automatically for every app with pkg-name
#   apkmirror - blocks GitHub runners (403), but works from home PCs; on GitHub only through the WireGuard
#               tunnel of APKMIRROR_NETNS (secret WG_CONFIG, scripts/wg-netns.sh)
#   uptodown  - downloads need a captcha now, kept only as a last resort
DL_SRCS=("direct" "stock" "archive" "apkpure" "apkmirror" "uptodown")
STOCK_TAG="stock-apks"

if [ "${GITHUB_TOKEN-}" ]; then GH_HEADER="Authorization: token ${GITHUB_TOKEN}"; else GH_HEADER=; fi
NEXT_VER_CODE=${NEXT_VER_CODE:-$(date +'%Y%m%d')}
OS=$(uname -o)

toml_prep() {
	if [ ! -f "$1" ]; then return 1; fi
	if [ "${1##*.}" == toml ]; then
		__TOML__=$($TOML --output json --file "$1" .)
	elif [ "${1##*.}" == json ]; then
		__TOML__=$(cat "$1")
	else abort "config extension not supported"; fi
}
toml_get_table_names() { jq -r -e 'to_entries[] | select(.value | type == "object") | .key' <<<"$__TOML__"; }
toml_get_table_main() { jq -r -e 'to_entries | map(select(.value | type != "object")) | from_entries' <<<"$__TOML__"; }
toml_get_table() { jq -r -e ".\"${1}\"" <<<"$__TOML__"; }
toml_get() {
	local op quote_placeholder=$'\001'
	op=$(jq -r ".\"${2}\" | values" <<<"$1")
	if [ "$op" ]; then
		op="${op#"${op%%[![:space:]]*}"}"
		op="${op%"${op##*[![:space:]]}"}"
		op=${op//\\\'/$quote_placeholder}
		op=${op//"''"/$quote_placeholder}
		op=${op//"'"/'"'}
		op=${op//$quote_placeholder/$'\''}
		echo "$op"
	else return 1; fi
}

pr() { echo -e "\033[0;32m[+] ${1}\033[0m"; }
epr() {
	echo >&2 -e "\033[0;31m[-] ${1}\033[0m"
	if [ "${GITHUB_REPOSITORY-}" ]; then echo >&2 -e "::error::utils.sh [-] ${1}\n"; fi
}
wpr() {
	echo >&2 -e "\033[0;33m[!] ${1}\033[0m"
	if [ "${GITHUB_REPOSITORY-}" ]; then echo >&2 -e "::warning::utils.sh [!] ${1}\n"; fi
}

_clean_tmp() {
	rm -rf ./${TEMP_DIR}/*tmp.* ./${TEMP_DIR}/*tmp_* ./${TEMP_DIR}/*/*tmp.* ./${TEMP_DIR}/*-temporary-files ./*-temporary-files
}

abort() {
	epr "ABORT: ${1-}"
	_clean_tmp
	trap - SIGTERM SIGINT EXIT
	kill -9 -- -$$ 2>/dev/null
	exit 1
}
java() {
	if [ "${JAVA_HOME_21_X64-}" ]; then
		env -i JAVA_HOME="$JAVA_HOME_21_X64" "$JAVA_HOME_21_X64"/bin/java --enable-native-access=ALL-UNNAMED "$@"
	else
		env -i java --enable-native-access=ALL-UNNAMED "$@"
	fi
}

get_prebuilts() {
	local cli_src=$1 cli_ver=$2 patches_src=$3 patches_ver=$4
	pr "Getting prebuilts (${patches_src%/*})" >&2
	local cl_dir=${patches_src%/*}
	cl_dir=${TEMP_DIR}/${cl_dir,,}-rv
	[ -d "$cl_dir" ] || mkdir "$cl_dir"

	for src_ver in "Patches $patches_src $patches_ver" "CLI $cli_src $cli_ver"; do
		set -- $src_ver
		local tag=$1 src=$2 ver=${3-}

		local dir=${src%/*}
		dir=${TEMP_DIR}/${dir,,}-rv
		[ -d "$dir" ] || mkdir "$dir"

		local rv_rel="https://api.github.com/repos/${src}/releases" name_ver resp="" tag_name=""
		if [ "$ver" = "dev" ]; then
			resp=$(gh_req "$rv_rel" -) || return 1
			ver=$(jq -e -r '.[] | .tag_name' <<<"$resp" | get_highest_ver) || return 1
			resp=""
		fi
		if [ "$ver" = "latest" ]; then
			rv_rel+="/latest"
			# ask which release is the newest, so an old cached file is not reused; offline: the newest cached one
			if resp=$(gh_req "$rv_rel" -) && tag_name=$(jq -e -r '.tag_name' <<<"$resp"); then
				name_ver=$tag_name
			else
				resp="" tag_name=""
				name_ver="*"
			fi
		else
			rv_rel+="/tags/${ver}"
			name_ver="$ver"
		fi

		local file
		if [ "$tag" = "CLI" ]; then
			file=$(find "$dir" -maxdepth 1 -name "*cli-${name_ver#v}*.jar" -o -name "*desktop-${name_ver#v}*.jar" -type f 2>/dev/null)
			local grab_cl="false"
		elif [ "$tag" = "Patches" ]; then
			file=$(find "$dir" -maxdepth 1 -name "*patches-${name_ver#v}.*" -type f 2>/dev/null)
			local grab_cl="true"
		else abort unreachable; fi

		local url matches
		if [ "$name_ver" = "*" ]; then
			# several versions may be cached when an app pins one: take the newest
			file=$(grep -v '/[^/]*dev[^/]*$' <<<"$file" | sort -V | tail -1)
		else
			file=$(grep "/[^/]*${name_ver#v}[^/]*\$" <<<"$file" | head -1)
		fi
		if [ -z "$file" ]; then
			local asset name
			if [ -z "$resp" ]; then resp=$(gh_req "$rv_rel" -) || return 1; fi
			tag_name=$(jq -r '.tag_name' <<<"$resp") || return 1
			matches=$(jq -e '.assets | map(select(.name | (endswith("asc") or endswith("json")) | not))' <<<"$resp") || return 1
			if [ "$(jq 'length' <<<"$matches")" -gt 1 ]; then
				local matches_new
				matches_new=$(jq -e -r 'map(select(.name | contains("-dev") | not))' <<<"$matches")
				if [ "$(jq 'length' <<<"$matches_new")" -eq 1 ]; then
					matches=$matches_new
				fi
			fi
			if [ "$(jq 'length' <<<"$matches")" -eq 0 ]; then
				epr "No asset was found"
				return 1
			elif [ "$(jq 'length' <<<"$matches")" -ne 1 ]; then
				wpr "More than 1 asset was found for this release. Falling back to the first one found..."
			fi
			asset=$(jq -r ".[0]" <<<"$matches")
			url=$(jq -r .url <<<"$asset")
			name=$(jq -r .name <<<"$asset")
			if [ "$tag" = "Patches" ]; then
				local name_ext="${name##*.}"
				name="patches-${tag_name#v}.${name_ext}"
			fi

			file="${dir}/${name}"
			gh_dl "$file" "$url" >&2 || return 1
			echo "$tag: ${src}/${name}  " >>"${cl_dir}/changelog.md"
		else
			local grab_cl="false"
			name=$(basename "$file")
			tag_name=$(cut -d'-' -f2- <<<"$name")
			tag_name=v${tag_name%.*}
		fi

		if [ "$tag" = "Patches" ]; then
			if [ "$grab_cl" = "true" ]; then
				echo -e "[Changelog](https://github.com/${src}/releases/tag/${tag_name})\n" >>"${cl_dir}/changelog.md"
				# include the patches release notes in the build changelog
				local rel_body
				rel_body=$(jq -r '.body // ""' <<<"$resp" | tr -d '\r') || rel_body=""
				if [ -n "$rel_body" ]; then
					echo -e "<details><summary>Patches release notes (${tag_name})</summary>\n\n${rel_body}\n\n</details>\n" >>"${cl_dir}/changelog.md"
				fi
			fi
			local extensions_ext=""
			if [ "$REMOVE_RV_INTEGRATIONS_CHECKS" = "true" ]; then
				extensions_ext=$(unzip -l "${file}" "extensions/shared.*" 2>/dev/null | grep -o "shared\..*") extensions_ext="${extensions_ext#*.}"
			fi
			# bundles without extensions/shared.* (e.g. Gboard patches) have nothing to strip
			if [ "$REMOVE_RV_INTEGRATIONS_CHECKS" = "true" ] && [ -n "$extensions_ext" ]; then
				(
					mkdir -p "${file}-zip" || return 1
					unzip -qo "${file}" -d "${file}-zip" || return 1
					java -cp "${BIN_DIR}/paccer.jar:${BIN_DIR}/dexlib2.jar" com.jhc.Main "${file}-zip/extensions/shared.${extensions_ext}" "${file}-zip/extensions/shared-patched.${extensions_ext}" || return 1
					mv -f "${file}-zip/extensions/shared-patched.${extensions_ext}" "${file}-zip/extensions/shared.${extensions_ext}" || return 1
					rm "${file}" || return 1
					cd "${file}-zip" || abort
					zip -0rq "${CWD}/${file}" . || return 1
				) >&2
				rm -r "${file}-zip" || :
			fi
		fi
		echo -n "$file "
	done
	echo
}

# Makes a copy of a patches bundle with changed default values of Morphe settings.
# $1 patches bundle, $2 output bundle, $3 whitespace separated key=value list
# Keys can live in different extensions (extensions/*.mpe), e.g. youtube.mpe and shared-youtube.mpe.
# The extension that contains the most keys is modified first (e.g. YouTube, not YouTube Music),
# the remaining keys go to the next ones. Fails if any key is not found.
# Prints the applied list.
apply_settings_defaults() {
	local file=$1 out=$2 defaults=$3
	local work e k kv op="" o errs="" pending=() mine=() changed=() n
	pending=($(tr -s ' \t' '\n' <<<"$defaults" | grep '='))
	work=$(mktemp -d -p "$TEMP_DIR")
	unzip -qo "$file" 'extensions/*' -d "$work" || {
		rm -rf "$work"
		return 1
	}
	while IFS= read -r e; do
		[ ${#pending[@]} -eq 0 ] && break
		mine=()
		for kv in "${pending[@]}"; do grep -qaF "${kv%%=*}" "$e" && mine+=("$kv"); done
		[ ${#mine[@]} -eq 0 ] && continue
		if ! o=$(java -cp "${BIN_DIR}/dexlib2.jar" tools/SettingsDefaults.java "$e" "$e.new" "${mine[@]}" 2>&1); then
			# a key matched only as a substring: retry the keys one by one
			errs+="${e##*/}: ${o}; "
			local ok=()
			for kv in "${mine[@]}"; do
				if [ ${#ok[@]} -eq 0 ]; then
					java -cp "${BIN_DIR}/dexlib2.jar" tools/SettingsDefaults.java "$e" "$e.new" "$kv" >/dev/null 2>&1 && ok+=("$kv")
				else
					java -cp "${BIN_DIR}/dexlib2.jar" tools/SettingsDefaults.java "$e" "$e.new" "${ok[@]}" "$kv" >/dev/null 2>&1 && ok+=("$kv")
				fi
			done
			[ ${#ok[@]} -eq 0 ] && continue
			mine=("${ok[@]}")
			o=$(java -cp "${BIN_DIR}/dexlib2.jar" tools/SettingsDefaults.java "$e" "$e.new" "${mine[@]}" 2>&1) || continue
		fi
		mv -f "$e.new" "$e"
		changed+=("${e#"$work/"}")
		op+="${o}"$'\n'
		local rest=()
		for kv in "${pending[@]}"; do
			isoneof "$kv" "${mine[@]}" || rest+=("$kv")
		done
		pending=("${rest[@]}")
	done < <(for e in $(find "$work/extensions" -name '*.mpe' | sort); do
		n=0
		for kv in "${pending[@]}"; do grep -qaF "${kv%%=*}" "$e" && n=$((n + 1)); done
		echo "$n $e"
	done | sort -s -k1,1nr | cut -d' ' -f2-)
	if [ ${#pending[@]} -ne 0 ]; then
		epr "settings-defaults: not found in '$file': [${pending[*]%%=*}] ${errs}"
		rm -rf "$work"
		return 1
	fi
	cp -f "$file" "$out" || return 1
	(cd "$work" && zip -0q "${CWD}/${out}" "${changed[@]}") || {
		rm -rf "$work"
		return 1
	}
	rm -rf "$work"
	echo -n "${op%$'\n'}"
}

set_prebuilts() {
	APKSIGNER="${BIN_DIR}/apksigner.jar"
	local arch
	arch=$(uname -m)
	if [ "$arch" = aarch64 ]; then arch=arm64; elif [ "${arch:0:5}" = "armv7" ]; then arch=arm; fi
	HTMLQ="${BIN_DIR}/htmlq/htmlq-${arch}"
	AAPT2="${BIN_DIR}/aapt2/aapt2-${arch}"
	TOML="${BIN_DIR}/toml/tq-${arch}"
}

# Prints a config (json) with only the apps whose newest patches release is not built yet.
# State: built-patches.txt ("<table>|<source>/patches-<ver>.<ext>" per line, kept in the update branch),
# falls back to the "Patches:" lines of build.md. Apps that failed last time are retried.
config_update() {
	local state=""
	if [ -f built-patches.txt ]; then
		state=$(cat built-patches.txt)
	elif [ -f build.md ]; then
		state=""
	else abort "neither built-patches.txt nor build.md is available"; fi
	declare -A latest
	: >"$TEMP_DIR"/skipped
	local upped=() table_name t enabled src ver key resp tag_name asset want
	for table_name in $(toml_get_table_names); do
		if [ -z "$table_name" ]; then continue; fi
		t=$(toml_get_table "$table_name")
		enabled=$(toml_get "$t" enabled) || enabled=true
		if [ "$enabled" = "false" ]; then continue; fi
		src=$(toml_get "$t" patches-source) || src=$DEF_PATCHES_SRC
		ver=$(toml_get "$t" patches-version) || ver=$DEF_PATCHES_VER
		key="$src/$ver"
		if [[ ! -v latest["$key"] ]]; then
			local rv_rel="https://api.github.com/repos/${src}/releases"
			if [ "$ver" = "dev" ]; then
				resp=$(gh_req "$rv_rel" - | jq -e -r '.[0]') || continue
			elif [ "$ver" = "latest" ]; then
				resp=$(gh_req "$rv_rel/latest" -) || continue
			else
				resp=$(gh_req "$rv_rel/tags/${ver}" -) || continue
			fi
			tag_name=$(jq -e -r '.tag_name' <<<"$resp") || abort "config_update error: No tag name"
			asset=$(jq -e -r '[.assets[] | select(.name | (endswith("asc") or endswith("json")) | not) | .name][0]' <<<"$resp") || abort "config_update error: '$resp'"
			latest["$key"]="${src}/patches-${tag_name#v}.${asset##*.}"
		fi
		want=${latest["$key"]}
		if [ -n "$state" ]; then
			if grep -qxF "${table_name}|${want}" <<<"$state"; then
				echo "${table_name}: ${want}" >>"$TEMP_DIR"/skipped
				continue
			fi
		elif grep -q "^Patches: ${want}" build.md; then
			echo "${table_name}: ${want}" >>"$TEMP_DIR"/skipped
			continue
		fi
		upped+=("$table_name")
	done
	if [ ${#upped[@]} -gt 0 ]; then
		local query=""
		for table in "${upped[@]}"; do
			if [ -n "$query" ]; then query+=" or "; fi
			query+=".key == \"$table\""
		done
		jq "to_entries | map(select(${query} or (.value | type != \"object\"))) | from_entries" <<<"$__TOML__"
	fi
}

_req() {
	local ip="$1" op="$2"
	shift 2
	local dlp="$op"
	if [ "$op" != - ]; then
		if [ -f "$op" ]; then return; fi
		dlp="$(dirname "$op")/tmp.$(basename "$op")"
		if [ -f "$dlp" ]; then
			while [ -f "$dlp" ]; do sleep 1; done
			return
		fi
	fi
	# APKMIRROR_NETNS: APKMirror requests go through the WireGuard tunnel of that namespace (scripts/wg-netns.sh),
	# as the current user, so the files stay ours
	local run=()
	if [ -n "${APKMIRROR_NETNS-}" ] && [[ $ip == https://www.apkmirror.com/* ]]; then
		run=(sudo -n ip netns exec "$APKMIRROR_NETNS" setpriv --reuid="$(id -u)" --regid="$(id -g)" --clear-groups)
	fi
	if ! "${run[@]}" curl -L -c "$TEMP_DIR/cookie.txt" -b "$TEMP_DIR/cookie.txt" --connect-timeout 10 --retry 1 --fail -s -S "$@" "$ip" -o "$dlp"; then
		wpr "Request failed: $ip"
		if [ "$dlp" != - ]; then rm -f "$dlp"; fi
		return 1
	fi
	if [ "$dlp" != - ]; then
		mv -f "$dlp" "$op"
	fi
}
req() { _req "$1" "$2" -H "User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:108.0) Gecko/20100101 Firefox/108.0"; }
gh_req() { _req "$1" "$2" -H "$GH_HEADER"; }
gh_dl() {
	if [ ! -f "$1" ]; then
		pr "Getting '$1' from '$2'"
		_req "$2" "$1" -H "$GH_HEADER" -H "Accept: application/octet-stream"
	fi
}

log() { echo -e "$1  " >>"build.md"; }
# an app was not built: say why in the release notes and in the GitHub job summary
report_skip() {
	local table=$1 reason=$2
	log "⚠️ **${table} не собран:** ${reason}"
	if [ -n "${GITHUB_STEP_SUMMARY-}" ]; then
		printf '### ⚠️ %s не собран\n%s\n\n' "$table" "$reason" >>"$GITHUB_STEP_SUMMARY"
	fi
}
get_highest_ver() {
	local vers m
	vers=$(tee)
	m=$(head -1 <<<"$vers")
	if ! semver_validate "$m"; then echo "$m"; else sort -s -t- -k1,1Vr <<<"$vers" | head -1; fi
}
semver_validate() {
	local a="${1%-*}"
	local a="${a#v}"
	local ac="${a//[.0-9]/}"
	[ ${#ac} = 0 ]
}
# versions that end with an architecture (18.5.1.993608717-lite_beta-arm64-v8a): keep only the ones for $1
# (arm64-v8a, arm-v7a, x86, x86_64), versions without an architecture suffix are always kept
filter_arch_vers() {
	local want=$1 v
	if [ "$want" = arm-v7a ]; then want=armeabi-v7a; fi
	while IFS= read -r v; do
		if [[ $v =~ -(arm64-v8a|armeabi-v7a|x86|x86_64)$ ]] && { [ -z "$want" ] || [ "$want" = all ] || [ "${BASH_REMATCH[1]}" = "$want" ]; } ||
			! [[ $v =~ -(arm64-v8a|armeabi-v7a|x86|x86_64)$ ]]; then
			echo "$v"
		fi
	done
}
get_patch_last_supported_ver() {
	local list_patches=$1 pkg_name=$2 inc_sel=$3 is_experimental=$4 arch=${5-}
	# _exc_sel=$4 _exclusive=$5
	local op
	if [ "$inc_sel" ]; then
		if ! op=$(awk '{$1=$1}1' <<<"$list_patches"); then
			epr "list-patches: '$op'"
			return 1
		fi
		local ver vers="" NL=$'\n'
		while IFS= read -r line; do
			line="${line:1:${#line}-2}"
			ver=$(sed -n "/^Name: $line\$/,/^\$/p" <<<"$op" | sed -n "/^Compatible versions:\$/,/^\$/p" | tail -n +2)
			vers=${ver}${NL}
		done <<<"$(list_args "$inc_sel")"
		vers=$(awk '{$1=$1}1' <<<"$vers")
		if [ "$vers" ]; then
			get_highest_ver <<<"$vers"
			return
		fi
	fi
	op=$(patches_list_versions "$cli_jar" "$patches_jar" "$pkg_name" "$is_experimental") || return 1
	op=$(sed -n '/Most common compatible versions:/,$p' <<<"$op" | awk 'NR > 1 {print $1}')
	if [ -z "$op" ]; then
		abort "No patches found for '$pkg_name' in patches '$patches_jar'"
	elif [ "$op" = "Any" ]; then
		return
	fi
	local op_arch
	op_arch=$(filter_arch_vers "$arch" <<<"$op")
	if [ -z "$op_arch" ]; then
		epr "No version for architecture '$arch' in: $(paste -sd ' ' <<<"$op")"
		return 1
	fi
	get_highest_ver <<<"$op_arch" || return 1
}

patches_list_versions() {
	local cli_jar=$1 patches_jar=$2 pkg_name=$3 is_experimental=$4
	local cmd_base="java -jar '$cli_jar' list-versions"

	# TODO: remove this later
	local cli_name
	cli_name=$(basename "$cli_jar")
	if [ "${cli_name::8}" = "revanced" ]; then
		cmd_base+=" -b"
	elif [ "$is_experimental" = "true" ]; then
		cmd_base+=" -x"
	fi

	local cmd="${cmd_base} --patches='$patches_jar' -f '$pkg_name'"
	if op=$(eval "$cmd" 2>&1); then
		echo "$op"
		return
	fi

	cmd="${cmd_base} '$patches_jar' -f '$pkg_name'"
	if op=$(eval "$cmd" 2>&1); then
		echo "$op"
		return
	fi

	epr "Could not list versions ($pkg_name) $cli_jar: '$op'"
	return 1
}
patches_list() {
	local cli_jar=$1 patches_jar=$2 pkg_name=$3 is_experimental=$4
	local op
	if ! op=$(java -jar "$cli_jar" list-patches -p "$patches_jar" --filter-package-name "$pkg_name" --versions --packages -b 2>&1); then
		local cmd="java -jar '$cli_jar' list-patches --patches '$patches_jar' -f '$pkg_name' --with-versions --with-packages"
		if [ "$is_experimental" = "true" ]; then cmd+=" -x"; fi
		if ! op=$(eval "$cmd" 2>&1); then
			epr "Could not get patches list ($pkg_name) $cli_jar: '$op'"
			return 1
		fi

	fi
	echo "$op"
}

isoneof() {
	local i=$1 v
	shift
	for v; do [ "$v" = "$i" ] && return 0; done
	return 1
}

merge_splits() {
	local bundle=$1 output=$2
	pr "Merging splits"
	if [ ! -f "$TEMP_DIR/apkeditor.jar" ]; then
		local resp dlurl
		resp=$(gh_req "https://api.github.com/repos/REAndroid/APKEditor/releases/latest" -) || return 1
		dlurl=$(jq -e -r '.assets[] | select(.name | endswith(".jar")) | .browser_download_url' <<<"$resp") || return 1
		gh_dl "$TEMP_DIR/apkeditor.jar" "$dlurl" >/dev/null || return 1
	fi
	if ! OP=$(java -jar "$TEMP_DIR/apkeditor.jar" merge -i "$bundle" -o "${output}-unsigned" -clean-meta -f 2>&1); then
		epr "APKEditor error: $OP"
		return 1
	fi
	# sign the merged stock apk
	if ! OP=$(java -jar "$APKSIGNER" sign --ks ks-p12.keystore --ks-pass pass:123456789 --key-pass pass:123456789 --ks-key-alias jhc \
		--out "${output}" "${output}-unsigned"); then
		epr "apksigner error: $OP"
		return 1
	fi
	rm "${output}.idsig" "${output}-unsigned" 2>/dev/null || :
	return 0
}

# -------------------- apkmirror --------------------
apkmirror_search() {
	local resp="$1" dpi="$2" arch="$3" apk_bundle="$4" want_ver="${5-}"
	local dlurl="" node app_table emptyCheck

	local apparch=('universal' 'noarch' 'arm64-v8a + armeabi-v7a')
	if [ "$arch" != "all" ]; then
		apparch+=("$arch")
	fi

	local appdpi=("nodpi" "anydpi")
	if [ "$dpi" ]; then
		appdpi+=($dpi)
	fi

	for ((n = 1; n < 40; n++)); do
		node=$($HTMLQ "div.table-row.headerFont:nth-last-child($n)" -r "span:nth-child(n+3)" <<<"$resp")
		if [ -z "$node" ]; then break; fi
		emptyCheck=$($HTMLQ -t -w "div.table-cell:nth-child(1) > a:nth-child(1)" <<<"$node" | xargs)
		if [ -z "$emptyCheck" ]; then break; fi
		app_table=$($HTMLQ --text --ignore-whitespace <<<"$node")
		if [ "$(sed -n 3p <<<"$app_table")" != "$apk_bundle" ]; then continue; fi
		# exact version name, e.g. 18.5.4.993608717-release-arm64-v8a and not the -beta- variant of the same page
		if [ -n "$want_ver" ] && [ "$(sed -n 2p <<<"$app_table" | xargs)" != "$want_ver" ]; then continue; fi
		dlurl=$($HTMLQ --base https://www.apkmirror.com --attribute href "div:nth-child(1) > a:nth-child(1)" <<<"$node")
		if isoneof "$(sed -n 6p <<<"$app_table")" "${appdpi[@]}" &&
			isoneof "$(sed -n 4p <<<"$app_table")" "${apparch[@]}"; then
			echo "$dlurl"
			return 0
		fi
	done
	if [ "$n" -eq 2 ] && [ "$dlurl" ]; then
		# only one apk exists, return it
		echo "$dlurl"
		return 0
	fi
	return 1
}
dl_apkmirror() {
	local url=$1 version=${2// /-} output=$3 arch=$4 dpi=$5 is_bundle=false

	if [ -f "${output}.apkm" ]; then
		merge_splits "${output}.apkm" "${output}"
		return 0
	fi

	if [ "$arch" = "arm-v7a" ]; then arch="armeabi-v7a"; fi
	local resp node app_table apkmname dlurl=""
	apkmname=$($HTMLQ "h1.marginZero" --text <<<"$__APKMIRROR_RESP__")
	apkmname="${apkmname,,}" apkmname="${apkmname// /-}" apkmname="${apkmname//[^a-z0-9-]/}"
	# "Gboard - the Google Keyboard" -> gboard-the-google-keyboard
	while [[ $apkmname == *--* ]]; do apkmname=${apkmname//--/-}; done
	# version names like 18.5.4.993608717-release-arm64-v8a (Gboard) or 18.5.1.993608717-lite_beta-arm64-v8a
	# (Gboard Lite) have pages without the suffix: ".../gboard-the-google-keyboard-18-5-1-993608717-release/"
	local url_ver=${version%%-*}
	url="${url}/${apkmname}-${url_ver//./-}-release/"
	resp=$(req "$url" -) || return 1
	node=$($HTMLQ "div.table-row.headerFont:nth-last-child(1)" -r "span:nth-child(n+3)" <<<"$resp")
	if [ "$node" ]; then
		for type in APK BUNDLE APK_ANY BUNDLE_ANY; do
			# first pass: exact version name match, second pass: any variant of the page
			local want=$2
			if [ "${type%_ANY}" != "$type" ]; then want=""; fi
			if dlurl=$(apkmirror_search "$resp" "$dpi" "$arch" "${type%_ANY}" "$want"); then
				if [ "${type%_ANY}" = "BUNDLE" ]; then
					is_bundle=true
				else is_bundle=false; fi
				break 2
			fi
		done
		if [ -z "$dlurl" ]; then return 1; fi
		resp=$(req "$dlurl" -)
	fi
	url=$(echo "$resp" | $HTMLQ --base https://www.apkmirror.com --attribute href "a.btn") || return 1
	url=$(req "$url" - | $HTMLQ --base https://www.apkmirror.com --attribute href "span > a[rel = nofollow]") || return 1

	if [ "$is_bundle" = true ]; then
		req "$url" "${output}.apkm" || return 1
		merge_splits "${output}.apkm" "${output}"
	else
		req "$url" "${output}" || return 1
	fi
}
get_apkmirror_vers() {
	local vers apkm_resp
	apkm_resp=$(req "https://www.apkmirror.com/uploads/?appcategory=${__APKMIRROR_CAT__}" -)
	vers=$(sed -n 's;.*Version:</span><span class="infoSlide-value">\(.*\) </span>.*;\1;p' <<<"$apkm_resp" | awk '{$1=$1}1')

	vers=$(grep -iv "\(beta\|alpha\)" <<<"$vers")
	local v r_vers=()
	local IFS=$'\n'
	for v in $vers; do
		grep -iq "${v} \(beta\|alpha\)" <<<"$apkm_resp" || r_vers+=("$v")
	done
	echo "${r_vers[*]}"
}
get_apkmirror_pkg_name() { sed -n 's;.*id=\(.*\)" class="accent_color.*;\1;p' <<<"$__APKMIRROR_RESP__"; }
get_apkmirror_resp() {
	__APKMIRROR_RESP__=$(req "${1}" -) || return 1
	__APKMIRROR_CAT__="${1##*/}"
}

# -------------------- uptodown --------------------
get_uptodown_resp() {
	__UPTODOWN_RESP__=$(req "${1}/versions" -) || return 1
	__UPTODOWN_RESP_PKG__=$(req "${1}/download" -) || return 1
}
get_uptodown_vers() { $HTMLQ --text ".version" <<<"$__UPTODOWN_RESP__"; }
dl_uptodown() {
	local uptodown_dlurl=$1 version=$2 output=$3 arch=$4 _dpi=$5
	if [ "$arch" = "arm-v7a" ]; then arch="armeabi-v7a"; fi

	local apparch=('arm64-v8a, armeabi-v7a, x86_64' 'arm64-v8a, armeabi-v7a, x86, x86_64' 'arm64-v8a, armeabi-v7a')
	if [ "$arch" != "all" ]; then
		apparch+=("$arch")
	fi

	local op resp data_code
	data_code=$($HTMLQ "#detail-app-name" --attribute data-code <<<"$__UPTODOWN_RESP__")
	local versionURL=""
	local is_bundle=false
	for i in {1..20}; do
		resp=$(req "${uptodown_dlurl}/apps/${data_code}/versions/${i}" -)
		if ! op=$(jq -e -r ".data | map(select(.version == \"${version}\")) | .[0]" <<<"$resp"); then
			continue
		fi
		if [ "$(jq -e -r ".kindFile" <<<"$op")" = "xapk" ]; then is_bundle=true; fi
		if versionURL=$(jq -e -r '.versionURL' <<<"$op"); then break; else return 1; fi
	done
	if [ -z "$versionURL" ]; then return 1; fi
	versionURL=$(jq -e -r '.url + "/" + .extraURL + "/" + (.versionID | tostring)' <<<"$versionURL")
	resp=$(req "$versionURL" -) || return 1

	local data_version files node_arch="" data_file_id node_class
	data_version=$($HTMLQ '.button.variants' --attribute data-version <<<"$resp") || return 1
	if [ "$data_version" ]; then
		files=$(req "${uptodown_dlurl%/*}/app/${data_code}/version/${data_version}/files" - | jq -e -r .content) || return 1
		for ((n = 1; n < 12; n += 1)); do
			node_class=$($HTMLQ -w -t ".content > :nth-child($n)" --attribute class <<<"$files") || return 1
			if [ "$node_class" != "variant" ]; then
				node_arch=$($HTMLQ -w -t ".content > :nth-child($n)" <<<"$files" | xargs) || return 1
				continue
			fi
			if [ -z "$node_arch" ]; then return 1; fi
			if ! isoneof "$node_arch" "${apparch[@]}"; then continue; fi

			file_type=$($HTMLQ -w -t ".content > :nth-child($n) > .v-file > span" <<<"$files") || return 1
			if [ "$file_type" = "xapk" ]; then is_bundle=true; else is_bundle=false; fi
			data_file_id=$($HTMLQ ".content > :nth-child($n) > .v-report" --attribute data-file-id <<<"$files") || return 1
			resp=$(req "${uptodown_dlurl}/download/${data_file_id}-x" -)
			break
		done
		if [ $n -eq 12 ]; then return 1; fi
	fi
	local data_url
	data_url=$($HTMLQ "#detail-download-button" --attribute data-url <<<"$resp") || return 1
	if [ $is_bundle = true ]; then
		req "https://dw.uptodown.com/dwn/${data_url}" "$output.apkm" || return 1
		merge_splits "${output}.apkm" "${output}"
	else
		req "https://dw.uptodown.com/dwn/${data_url}" "$output"
	fi
}
get_uptodown_pkg_name() { $HTMLQ --text "tr.full:nth-child(1) > td:nth-child(3)" <<<"$__UPTODOWN_RESP_PKG__"; }

# -------------------- stock (own storage) --------------------
# assets of the '${STOCK_TAG}' release: <package>-<version>-<arch>.apk / .apkm, arch: arm64-v8a, arm-v7a, x86, x86_64 or all
get_stock_resp() { __STOCK_RESP__=$(gh_req "$1" -) || return 1; }
get_stock_pkg_name() { return 1; }
get_stock_vers() {
	jq -r --arg p "${pkg_name}-" '.assets[].name | select(startswith($p)) | ltrimstr($p)' <<<"$__STOCK_RESP__" |
		sed 's/-\(all\|arm64-v8a\|arm-v7a\|x86\|x86_64\)\.\(apk\|apkm\)$//'
}
dl_stock() {
	local _url=$1 _version=$2 output=$3 arch=$4
	local name asset=""
	for name in "${pkg_name}-${ver_arch}.apkm" "${pkg_name}-${ver_arch}.apk" \
		"${pkg_name}-${version_f}-all.apkm" "${pkg_name}-${version_f}-all.apk"; do
		asset=$(jq -r --arg n "$name" '.assets[] | select(.name == $n) | .url' <<<"$__STOCK_RESP__")
		if [ -n "$asset" ]; then break; fi
	done
	if [ -z "$asset" ]; then return 1; fi
	if [ "${name##*.}" = apkm ]; then
		gh_dl "${output}.apkm" "$asset" || return 1
		merge_splits "${output}.apkm" "$output"
	else
		gh_dl "$output" "$asset"
	fi
}

# -------------------- apkpure --------------------
# APKPure app API (the one apps like apkeep use). The response is protobuf, tools/apkpure.py finds the link.
get_apkpure_resp() {
	local abis
	case "${arch-}" in
	arm64-v8a) abis="arm64-v8a" ;;
	arm-v7a) abis="armeabi-v7a,armeabi" ;;
	x86 | x86_64) abis="$arch" ;;
	*) abis="arm64-v8a,armeabi-v7a,armeabi" ;;
	esac
	__APKPURE_RESP__="${TEMP_DIR}/apkpure-${pkg_name}-${abis%%,*}.bin"
	rm -f "$__APKPURE_RESP__"
	_req "${1}?hl=en-US&package_name=${pkg_name}" "$__APKPURE_RESP__" \
		-H "User-Agent: okhttp/4.12.0" -H "x-sv: 29" -H "x-abis: ${abis}" -H "x-gp: 1"
}
get_apkpure_pkg_name() { return 1; }
get_apkpure_vers() { python3 -I tools/apkpure.py "$__APKPURE_RESP__" --versions; }
dl_apkpure() {
	local _url=$1 version=$2 output=$3
	local found kind link
	found=$(python3 -I tools/apkpure.py "$__APKPURE_RESP__" "$version") || return 1
	kind=${found%% *} link=${found#* }
	if [ "$kind" = APK ]; then
		_req "$link" "$output" -H "User-Agent: okhttp/4.12.0"
		return
	fi
	# XAPK: <pkg>.apk + config.*.apk (+ manifest.json, icon) -> repack the apks as an .apkm-like bundle with base.apk
	local work
	work=$(mktemp -d -p "$TEMP_DIR")
	if ! _req "$link" "$work/app.xapk" -H "User-Agent: okhttp/4.12.0" || ! unzip -qo "$work/app.xapk" '*.apk' -d "$work/x"; then
		rm -rf "$work"
		return 1
	fi
	if [ -f "$work/x/${pkg_name}.apk" ]; then mv -f "$work/x/${pkg_name}.apk" "$work/x/base.apk"; fi
	if [ ! -f "$work/x/base.apk" ]; then
		rm -rf "$work"
		return 1
	fi
	(cd "$work/x" && zip -0qr "${CWD}/${output}.apkm" ./*.apk) || {
		rm -rf "$work"
		return 1
	}
	rm -rf "$work"
	merge_splits "${output}.apkm" "$output"
}

# -------------------- archive --------------------
dl_archive() {
	local url=$1 version=$2 output=$3 arch=$4
	local path version=${version// /}

	if [ -f "${output}.apkm" ]; then
		merge_splits "${output}.apkm" "$output"
		return 0
	fi

	if ! path=$(grep -m1 "${version_f#v}-${arch// /}" <<<"$__ARCHIVE_RESP__"); then
		path=$(grep -m1 "${version_f#v}-all" <<<"$__ARCHIVE_RESP__") || return 1
	fi

	if [ "${path##*.}" = "apkm" ]; then
		req "${url}/${path}" "${output}.apkm" || return 1
		merge_splits "${output}.apkm" "$output"
	else
		req "${url}/${path}" "${output}" || return 1
	fi
}
get_archive_resp() {
	__ARCHIVE_PKG_NAME__=$(awk -F/ '{print $NF}' <<<"$1")
	local r
	r=$(req "$1" -)
	if [ -z "$r" ]; then return 1; else __ARCHIVE_RESP__=$(sed -n 's;^<a href="\(.*\)"[^"]*;\1;p' <<<"$r"); fi
}
get_archive_vers() { sed 's/^[^-]*-//;s/-\(all\|arm64-v8a\|arm-v7a\)\.\(apk\|apkm\)//g' <<<"$__ARCHIVE_RESP__"; }
get_archive_pkg_name() { echo "$__ARCHIVE_PKG_NAME__"; }

# -------------------- direct --------------------
dl_direct() {
	local url=$1 version=${2// /-} output=$3 arch=$4 _dpi=$5
	if ! grep -q "${version_f#v}-${arch// /}" <<<"$url"; then
		epr "Given direct-dlurl for $output is not compatible. Set proper 'arch' and 'version' options."
		return 1
	fi
	if [ "${url##*.}" = "apkm" ]; then
		req "$url" "${output}.apkm" || return 1
		merge_splits "${output}.apkm" "$output"
	else
		req "$url" "${output}" || return 1
	fi
}
get_direct_vers() { cut -d- -f2 <<<"$__DIRECT_APKNAME__"; }
get_direct_pkg_name() { cut -d- -f1 <<<"$__DIRECT_APKNAME__"; }
get_direct_resp() { __DIRECT_APKNAME__=$(awk -F/ '{print $NF}' <<<"$1"); }
# --------------------------------------------------

patch_apk() {
	local stock_input=$1 patched_apk=$2 patcher_args=$3 cli_jar=$4 patches_jar=$5
	local tmp_files
	tmp_files="$(pwd)/$(mktemp -d -p "$TEMP_DIR")"

	# own signing key from env (GitHub secrets), falls back to the public key shipped with the repo
	local ks_file="${KS_FILE:-ks.keystore}" ks_pass="${KS_PASS:-123456789}" ks_alias="${KS_ALIAS:-jhc}" ks_key_pass="${KS_KEY_PASS:-${KS_PASS:-123456789}}"
	local cmd="java -jar '$cli_jar' patch '$stock_input' -o '$patched_apk' -p '$patches_jar' --keystore='$ks_file' \
--keystore-entry-password='$ks_key_pass' --keystore-password='$ks_pass' --signer='$ks_alias' --keystore-entry-alias='$ks_alias' -t '$tmp_files' $patcher_args"

	# TODO: remove this later
	local cli_name
	cli_name=$(basename "$cli_jar")
	if [ "${cli_name::8}" = "revanced" ]; then
		cmd+=" -b"
		if [ "$OS" = "Android" ]; then cmd+=" --custom-aapt2-binary='${AAPT2}'"; fi
	fi

	local cmd_log=${cmd//"$ks_pass"/***}
	cmd_log=${cmd_log//"$ks_key_pass"/***}
	pr "$cmd_log"
	PATCH_FAIL_REASON=""
	local plog="${tmp_files}.log"
	if ! (set -o pipefail; eval "$cmd" 2>&1 | tee "$plog"); then
		rm "$patched_apk" "$plog" 2>/dev/null || :
		return 1
	fi
	# safety net: the stock apk must be exactly the version the patches were chosen for
	# (e.g. not the -beta- variant of the same APKMirror page), and at least one patch must be applied
	local got
	got=$(sed -n "s/.*incompatible with ${pkg_name-} \(.*\)\$/\1/p" "$plog" | head -1)
	if [ -n "${version-}" ] && [ -n "$got" ] && [ "$got" != "${version}" ]; then
		epr "Stock apk is version '$got', but the patches need '${version}'. Not using it."
		PATCH_FAIL_REASON="Скачан оригинал версии ${got}, а патчам нужна ${version}."
		rm -f "$patched_apk" "$plog"
		return 1
	fi
	if ! grep -q "Applied: " "$plog"; then
		epr "No patch was applied to '$stock_input'"
		PATCH_FAIL_REASON="Ни один патч не применился."
		rm -f "$patched_apk" "$plog"
		return 1
	fi
	rm -f "$plog"
	[ -f "$patched_apk" ]
}

check_sig() {
	local file=$1 pkg_name=$2
	local sig
	if grep -q "$pkg_name" sig.txt; then
		sig=$(java -jar "$APKSIGNER" verify --print-certs "$file" | grep ^Signer | grep SHA-256 | tail -1 | awk '{print $NF}')
		echo "$pkg_name signature: ${sig}"
		grep -qFx "$sig $pkg_name" sig.txt
	fi
}

build_rv() {
	eval "declare -A args=${1#*=}"
	local version="" pkg_name=""
	local mode_arg=${args[build_mode]} version_mode=${args[version]}
	local app_name=${args[app_name]}
	local app_name_l=${app_name,,}
	app_name_l=${app_name_l// /-}
	local table=${args[table]}
	local dl_from=${args[dl_from]}
	local arch=${args[arch]}
	local arch_f="${arch// /}"

	local p_patcher_args=()
	if [ "${args[excluded_patches]}" ]; then p_patcher_args+=("$(join_args "${args[excluded_patches]}" -d)"); fi
	if [ "${args[included_patches]}" ]; then p_patcher_args+=("$(join_args "${args[included_patches]}" -e)"); fi
	[ "${args[exclusive_patches]}" = true ] && p_patcher_args+=("--exclusive")

	local tried_dl=()
	if [ "${args[pkg_name]}" ]; then
		pkg_name="${args[pkg_name]}"
	else
		for dl_p in "${DL_SRCS[@]}"; do
			if [ -z "${args[${dl_p}_dlurl]}" ] || isoneof "$dl_p" stock apkpure; then continue; fi
			if ! get_"${dl_p}"_resp "${args[${dl_p}_dlurl]}" || ! pkg_name=$(get_"${dl_p}"_pkg_name); then
				args[${dl_p}_dlurl]=""
				wpr "Could not find ${table} in ${dl_p}, trying the next source"
				continue
			fi
			tried_dl+=("$dl_p")
			dl_from=$dl_p
			break
		done
	fi

	if [ -z "$pkg_name" ]; then
		epr "empty pkg name, not building ${table}."
		report_skip "$table" "не удалось определить имя пакета (задайте pkg-name в config.toml)."
		return 0
	fi
	pr "Package name of '${table}' is '$pkg_name'"
	local list_patches

	local is_experimental="false"
	if [ "$version_mode" = "experimental" ]; then is_experimental="true"; fi
	if ! list_patches=$(patches_list "$cli_jar" "$patches_jar" "$pkg_name" "$is_experimental"); then
		report_skip "$table" "не удалось получить список патчей для ${pkg_name}."
		return 1
	fi
	local get_latest_ver=false
	if isoneof "$version_mode" "auto" "experimental"; then
		# pick the version from the whole patches bundle (list-versions), not only from included patches,
		# so the stock app always matches what the patches require
		if ! version=$(get_patch_last_supported_ver "$list_patches" "$pkg_name" "" "$is_experimental" "$arch"); then
			epr "get_patch_last_supported_ver failed '$list_patches'"
			report_skip "$table" "не удалось определить, какая версия ${pkg_name} нужна патчам."
			return
		elif [ -z "$version" ]; then get_latest_ver="true"; fi
	elif [ "$version_mode" = "latest" ]; then
		get_latest_ver="true"
		p_patcher_args+=("-f")
	else
		version=$version_mode
		p_patcher_args+=("-f")
	fi
	if [ $get_latest_ver = "true" ]; then
		if ! isoneof "$dl_from" "${tried_dl[@]}"; then
			if ! get_"${dl_from}"_resp "${args[${dl_from}_dlurl]}"; then
				abort "ERROR: Could not get '${table}' from '${dl_from}'"
			fi
		fi
		pkgvers=$(get_"${dl_from}"_vers)
		version=$(get_highest_ver <<<"$pkgvers") || version=$(head -1 <<<"$pkgvers")
	fi
	if [ -z "$version" ]; then
		epr "empty version, not building ${table}."
		report_skip "$table" "не удалось определить версию для сборки."
		return 0
	fi

	if [ "$mode_arg" = module ]; then
		build_mode_arr=(module)
	elif [ "$mode_arg" = apk ]; then
		build_mode_arr=(apk)
	elif [ "$mode_arg" = both ]; then
		build_mode_arr=(apk module)
	fi
	# root apk: patched like the module (original package name, no MicroG), but a full apk with native libs
	if [ "${args[root_apk]}" = true ]; then build_mode_arr+=(root); fi

	pr "Choosing version '${version}' for ${table}"
	local version_f=${version// /}
	version_f=${version_f#v}
	# "<version>-<arch>" for file names; versions like 18.5.4.993608717-release-arm64-v8a already end with the arch
	local ver_arch="${version_f}-${arch_f}"
	if [[ $version_f == *"-${arch_f}" ]] || { [ "$arch_f" = arm-v7a ] && [[ $version_f == *-armeabi-v7a ]]; }; then ver_arch=$version_f; fi
	local stock_apk="${TEMP_DIR}/${pkg_name}-${ver_arch}.apk" stock_from=""
	if [ ! -f "$stock_apk" ]; then
		for dl_p in "${DL_SRCS[@]}"; do
			if [ -z "${args[${dl_p}_dlurl]}" ]; then continue; fi
			pr "Downloading '${table}' from '${dl_p}'"
			if ! isoneof "$dl_p" "${tried_dl[@]}"; then
				if ! get_"${dl_p}"_resp "${args[${dl_p}_dlurl]}"; then
					wpr "Could not get '${table}' from '${dl_p}', trying the next source"
					continue
				fi
			fi
			if ! dl_"${dl_p}" "${args[${dl_p}_dlurl]}" "$version" "$stock_apk" "$arch" "${args[dpi]}" "$get_latest_ver"; then
				wpr "Could not download '${table}' from '${dl_p}', trying the next source. version '${version}', arch '${arch}', dpi '${args[dpi]}'"
				continue
			fi
			stock_from=$dl_p
			break
		done
		if [ ! -f "$stock_apk" ]; then
			epr "Stock apk ${version} not found in any source (${DL_SRCS[*]}): $stock_apk"
			local hint_url="https://www.apkmirror.com"
			if [ -n "${args[apkmirror_hint]-}" ]; then hint_url=${args[apkmirror_hint]}; fi
			epr "Fix: download ${pkg_name} ${version} (${arch}) yourself, e.g. from ${hint_url}, and upload it to the '${STOCK_TAG}' release of this repo as '${pkg_name}-${ver_arch}.apk' ('.apkm' for split bundles), then run the build again"
			log "⚠️ ${table} не собран: не удалось скачать оригинал. Нужна версия **${version}** (${arch})."
			log "Скачайте её, например, с ${hint_url} и загрузите в релиз '${STOCK_TAG}' с именем \`${pkg_name}-${ver_arch}.apk\` (или \`.apkm\` для split-архива), затем запустите сборку снова."
			if [ -n "${GITHUB_STEP_SUMMARY-}" ]; then
				{
					echo "### ⚠️ ${table} не собран"
					echo "Не удалось скачать оригинал ни из одного источника."
					echo ""
					echo "- Нужна версия: **${version}** (${arch})"
					echo "- Где взять: ${hint_url}"
					echo "- Куда загрузить: релиз [${STOCK_TAG}](${GITHUB_SERVER_URL:-https://github.com}/${GITHUB_REPOSITORY:-murikbmx/morphe-module}/releases/tag/${STOCK_TAG}), имя файла \`${pkg_name}-${ver_arch}.apk\` (или \`.apkm\`)"
					echo "- Потом запустите сборку снова"
					echo ""
				} >>"$GITHUB_STEP_SUMMARY"
			fi
			return 0
		fi
	fi

	local sig_op
	if [ -f "${stock_apk}.apkm" ]; then
		rm -rf "${stock_apk}-zip" || :
		unzip -j "${stock_apk}.apkm" '*.apk' -d "${stock_apk}-zip" >/dev/null
		# every split, not only base.apk: the splits carry the native libs that end up in the patched apks
		local a
		for a in "${stock_apk}-zip"/*.apk; do
			if ! sig_op=$(check_sig "$a" "$pkg_name" 2>&1); then
				epr "Not building $table, apk signature mismatch '$a': $sig_op"
				report_skip "$table" "подпись скачанного оригинала ${version} (${a##*/}) не совпадает с подписью Google. Файл подозрительный, его не используем."
				rm -rf "${stock_apk}-zip" || :
				return 0
			fi
		done
		if [ ! -f "${stock_apk}-zip/base.apk" ]; then
			epr "Not building $table, no base.apk in '${stock_apk}.apkm'"
			report_skip "$table" "в скачанном оригинале ${version} нет base.apk."
			rm -rf "${stock_apk}-zip" || :
			return 0
		fi
		rm -rf "${stock_apk}-zip" || :
	else
		if ! sig_op=$(check_sig "$stock_apk" "$pkg_name" 2>&1); then
			epr "Not building $table, apk signature mismatch '$stock_apk': $sig_op"
			report_skip "$table" "подпись скачанного оригинала ${version} не совпадает с подписью Google. Файл подозрительный, его не используем."
			return 0
		fi
	fi
	# keep what was downloaded from a mirror in the own storage (uploaded by the workflow after the build)
	if [ -n "$stock_from" ] && [ "$stock_from" != stock ] && [ -n "${GITHUB_REPOSITORY-}" ]; then
		if [ -f "${stock_apk}.apkm" ]; then
			echo "${stock_apk}.apkm|${pkg_name}-${ver_arch}.apkm" >>"${TEMP_DIR}/stock-upload.list"
		else
			echo "${stock_apk}|${pkg_name}-${ver_arch}.apk" >>"${TEMP_DIR}/stock-upload.list"
		fi
	fi
	log "${table}: ${version}"
	if [ "${args[patcher_args]}" ]; then p_patcher_args+=("${args[patcher_args]}"); fi

	local branding_patch
	branding_patch=$(grep "^Name: " <<<"$list_patches" | grep -i "custom branding" || :) branding_patch=${branding_patch#*: }
	if [[ ${p_patcher_args[*]} =~ $branding_patch ]]; then
		branding_patch=""
	fi

	local microg_patch
	microg_patch=$(grep "^Name: " <<<"$list_patches" | grep -i "gmscore\|microg" || :) microg_patch=${microg_patch#*: }
	if [ -n "$microg_patch" ] && [[ ${p_patcher_args[*]} =~ $microg_patch ]]; then
		wpr "Cannot include/exclude microg patch as that's done by rvmm builder automatically."
		p_patcher_args=("${p_patcher_args[@]//-[ei] ${microg_patch}/}")
	fi

	# patches version for file names and module.prop, e.g. "1.5.0" from ".../patches-1.5.0.mpp"
	local patches_ver
	patches_ver=$(basename "${args[ptjar]}") patches_ver=${patches_ver#patches-} patches_ver=${patches_ver%.*}

	if [ -n "${args[settings_defaults]}" ]; then
		local sd_jar="${TEMP_DIR}/${app_name_l}-${args[rv_brand],,}-settings.${args[ptjar]##*.}" sd_op
		sd_jar=${sd_jar// /-}
		if ! sd_op=$(apply_settings_defaults "${args[ptjar]}" "$sd_jar" "${args[settings_defaults]}"); then
			epr "Not building ${table}: could not apply settings-defaults"
			report_skip "$table" "не удалось применить настройки по умолчанию (settings-defaults): вероятно, в новых патчах изменились названия настроек."
			return 0
		fi
		pr "Default settings for ${table}: $(tr '\n' ',' <<<"$sd_op" | sed 's/,$//')"
		log "Default Morphe settings for ${table}:"
		log "$(sed 's/^\(.*\) -> \(.*\) (.*)$/- \1 = \2/' <<<"$sd_op")"
		args[ptjar]=$sd_jar
	fi

	local patcher_args patched_apk build_mode
	local rv_brand_f=${args[rv_brand],,}
	rv_brand_f=${rv_brand_f// /-}
	for build_mode in "${build_mode_arr[@]}"; do
		patcher_args=("${p_patcher_args[@]}")
		pr "Building '${table}' in '$build_mode' mode"
		patched_apk="${TEMP_DIR}/${app_name_l}-${rv_brand_f}-${ver_arch}-${build_mode}.apk"

		if [ "$build_mode" = "apk" ]; then
			if [ -n "$microg_patch" ]; then
				patcher_args+=("-e \"${microg_patch}\"")
			fi
			if [ -n "${args[apk_excluded_patches]}" ]; then patcher_args+=("$(join_args "${args[apk_excluded_patches]}" -d)"); fi
		elif [ "$build_mode" = "module" ] || [ "$build_mode" = "root" ]; then
			if [ -n "$microg_patch" ]; then
				patcher_args+=("-d \"${microg_patch}\"")
			fi
			if [ -n "$branding_patch" ]; then
				patcher_args+=("-d \"${branding_patch}\"")
			fi
			if [ -n "${args[module_excluded_patches]}" ]; then patcher_args+=("$(join_args "${args[module_excluded_patches]}" -d)"); fi
			if [ "$build_mode" = root ] && [ -n "${args[root_included_patches]}" ]; then
				patcher_args+=("$(join_args "${args[root_included_patches]}" -e)")
			fi
		else
			abort unreachable
		fi

		if [ "${args[enable_update_checks]}" = "true" ] && [ "$build_mode" = "apk" ] && [ -n "${GITHUB_REPOSITORY-}" ]; then
			local p="$TEMP_DIR/jhc-update-check.mpp"
			if [ ! -f $p ]; then
				local resp dlurl
				resp=$(gh_req "https://api.github.com/repos/j-hc/morphe-jhc-update-check-patch/releases/latest" -) || return 1
				dlurl=$(jq -e -r '.assets[0] | .browser_download_url' <<<"$resp") || return 1
				gh_dl $p "$dlurl" >/dev/null || return 1
			fi
			patcher_args+=("-p '$p'")

			local v
			v=$(git tag --sort=committerdate | tail -1) || :
			if [[ $v =~ ^[0-9]+$ ]]; then
				v=$((v + 1))
				patcher_args+=("-e 'j-hc Update Check'")
				patcher_args+=("-e 'j-hc Update Check Res' -OcurrentTag='\"$v\"' -OupdateRepo='\"${GITHUB_REPOSITORY}\"'")
			else
				epr "'$v' is not a proper version tag"
			fi
		fi

		if grep -Fq -- '--striplibs' <<<"$(java 2>&1 -jar "$cli_jar" patch)"; then
			# bug in --striplibs ?
			if [ "$build_mode" = "module" ]; then
				patcher_args+=("--striplibs mips")
			else
				if [ "$arch" = "arm64-v8a" ]; then
					patcher_args+=("--striplibs arm64-v8a")
				elif [ "$arch" = "arm-v7a" ]; then
					patcher_args+=("--striplibs armeabi-v7a")
				elif [ "$arch" = "x86" ]; then
					patcher_args+=("--striplibs x86")
				elif [ "$arch" = "x86_64" ]; then
					patcher_args+=("--striplibs x86_64")
				else
					patcher_args+=("--striplibs arm64-v8a,armeabi-v7a")
				fi
			fi
		fi

		# with a root apk next to it, the non-root apk gets a '-non-root' suffix
		local apk_sfx=""
		if [ "${args[root_apk]}" = true ]; then apk_sfx="-non-root"; fi
		if [ "$build_mode" = root ]; then apk_sfx="-root"; fi
		local apk_output="${BUILD_DIR}/${app_name_l}-${rv_brand_f}-v${ver_arch}-${patches_ver}${apk_sfx}.apk"
		# the extra bundle goes last: the CLI binds every -e/-d to the bundle given before it,
		# so the patch selection is repeated for it (a name missing from a bundle is ignored)
		if [ -n "${args[extra_ptjar]-}" ]; then
			local a sel=()
			for a in "${patcher_args[@]}"; do
				if [[ $a == "-e "* || $a == "-d "* ]]; then sel+=("$a"); fi
			done
			patcher_args+=("-p '${args[extra_ptjar]}'" "${sel[@]}")
		fi
		# patch-bundle: give the CLI the untouched split bundle, not the merged apk re-signed with our key
		# (for patches that need the developer certificate of the stock app)
		local patch_input=$stock_apk
		if [ "${args[patch_bundle]}" = true ] && [ -f "${stock_apk}.apkm" ]; then patch_input="${stock_apk}.apkm"; fi
		if [ "${NORB:-}" != true ] || { [ ! -f "$patched_apk" ] && [ ! -f "$apk_output" ]; }; then
			if ! patch_apk "$patch_input" "$patched_apk" "${patcher_args[*]}" "${args[cli]}" "${args[ptjar]}"; then
				epr "Building '${table}' failed!"
				# only the extra root apk failed: the module and the non-root apk are built,
				# so the app still counts as built and the daily CI does not rebuild it every day
				if [ "$build_mode" = root ]; then
					report_skip "$table (root-APK)" "ошибка при патчинге. Модуль и обычный APK собраны. ${PATCH_FAIL_REASON:-Подробности в логе сборки.}"
					continue
				fi
				report_skip "$table" "ошибка при патчинге (${build_mode}). ${PATCH_FAIL_REASON:-Подробности в логе сборки.}"
				return 0
			fi
		fi
		if [ "$build_mode" = apk ] || [ "$build_mode" = root ]; then
			if [ "${NORB:-}" != true ] || { [ ! -f "$patched_apk" ] && [ ! -f "$apk_output" ]; }; then
				mv -f "$patched_apk" "$apk_output"
			else
				cp -f "$patched_apk" "$apk_output"
			fi
			pr "Built ${table} (${build_mode/apk/non-root} apk): '${apk_output}'"
			continue
		fi
		local base_template
		base_template=$(mktemp -d -p "$TEMP_DIR")
		cp -a $MODULE_TEMPLATE_DIR/. "$base_template"
		local upj="${table,,}-update.json"

		module_config "$base_template" "$pkg_name" "$version" "$arch"

		module_prop \
			"${args[module_prop_name]}" \
			"${app_name} ${args[rv_brand]}" \
			"${version} (patches ${patches_ver})" \
			"${app_name} ${args[rv_brand]} module" \
			"https://raw.githubusercontent.com/${GITHUB_REPOSITORY-}/${UPDATE_BRANCH:-update}/${upj}" \
			"$base_template"

		local module_output="${app_name_l}-${rv_brand_f}-module-v${ver_arch}-${patches_ver}.zip"
		pr "Packing module ${table}"
		cp -f "$patched_apk" "${base_template}/base.apk"

		if [ "${args[include_stock]}" != "disable" ]; then
			mkdir -p "${base_template}/stock/"
			if [ "${args[include_stock]}" = "merged" ]; then
				cp -f "$stock_apk" "${base_template}/stock/base.apk"
			elif [ "${args[include_stock]}" = "split" ]; then
				if [ ! -f "${stock_apk}.apkm" ]; then
					epr "Cannot include as 'split' because stock apk of $table_name is not a bundle"
					return 0
				fi
				if [ "$arch" = "arm64-v8a" ]; then
					unzip -j "${stock_apk}.apkm" '*.apk' -x '*x86_64.apk' -x '*x86.apk' -x '*armeabi_v7a.apk' -d "${base_template}/stock/" >/dev/null 2>&1
				elif [ "$arch" = "arm-v7a" ]; then
					unzip -j "${stock_apk}.apkm" '*.apk' -x '*x86_64.apk' -x '*x86.apk' -x '*arm64_v8a.apk' -d "${base_template}/stock/" >/dev/null 2>&1
				elif [ "$arch" = "x86" ]; then
					unzip -j "${stock_apk}.apkm" '*.apk' -x '*x86_64.apk' -x '*arm64_v8a.apk' -x '*armeabi_v7a.apk' -d "${base_template}/stock/" >/dev/null 2>&1
				elif [ "$arch" = "x86_64" ]; then
					unzip -j "${stock_apk}.apkm" '*.apk' -x '*x86.apk' -x '*arm64_v8a.apk' -x '*armeabi_v7a.apk' -d "${base_template}/stock/" >/dev/null 2>&1
				else
					unzip -j "${stock_apk}.apkm" '*.apk' -x '*x86_64.apk' -x '*x86.apk' -d "${base_template}/stock/" >/dev/null 2>&1
				fi
			fi
		fi

		pushd >/dev/null "$base_template" || abort "Module template dir not found"
		zip -"$COMPRESSION_LEVEL" -FSqr "${CWD}/${BUILD_DIR}/${module_output}" .
		popd >/dev/null || :
		pr "Built ${table} (root): '${BUILD_DIR}/${module_output}'"
	done
	# state for the daily CI: this app is built from this patches release
	echo "${args[table_name]}|${args[patches_src]}/$(basename "$patches_jar")" >>"${TEMP_DIR}/built.list"
}

list_args() { tr -d '\t\r' <<<"$1" | tr -s ' ' | sed 's/" "/"\n"/g' | sed 's/\([^"]\)"\([^"]\)/\1'\''\2/g' | grep -v '^$' || :; }
join_args() { list_args "$1" | sed "s/^/${2} /" | paste -sd " " - || :; }

module_config() {
	local ma=""
	if [ "$4" = "arm64-v8a" ]; then
		ma="arm64"
	elif [ "$4" = "arm-v7a" ]; then
		ma="arm"
	fi
	echo "PKG_NAME=$2
PKG_VER=$3
MODULE_ARCH=$ma" >"$1/config"
}
module_prop() {
	echo "id=${1}
name=${2}
version=v${3}
versionCode=${NEXT_VER_CODE}
author=murikbmx
description=${4}" >"${6}/module.prop"

	if [ "$ENABLE_MODULE_UPDATE" = true ]; then echo "updateJson=${5}" >>"${6}/module.prop"; fi
}
