# Morphe Dual VoT Module

[![CI](https://github.com/murikbmx/morphe-module/actions/workflows/ci.yml/badge.svg?event=schedule)](https://github.com/murikbmx/morphe-module/actions/workflows/ci.yml)

Magisk / KernelSU / APatch modules and non-root APKs (arm64-v8a) for:
- **YouTube** patched with [**dual-vot-patches**](https://github.com/sashade8-ship-it/dual-vot-patches): Morphe patches
  plus Google/other and Yandex voice-over translation in one bundle.
- **Google Photos** patched with [**De-Vanced**](https://github.com/RookieEnough/De-Vanced) (Morphe based):
  Pixel spoofing for unlimited storage, MicroG support for the non-root APK.
- **Gboard** (non-root APK only) patched with [**Gboard-patches**](https://github.com/jasonwu1994/Gboard-patches) (Morphe based):
  installs next to the original Gboard as "GboardWu" (`Package Rename`).
- **Proton VPN** (non-root APK only) patched with [**hxreborn/morphe-patches**](https://github.com/hxreborn/morphe-patches) (Morphe based):
  free plan unlocks (NetShield, split tunneling, custom DNS, LAN, profiles), no server change delay, no telemetry and promotions,
  AMOLED theme. Same package name as the original app: uninstall the original first.
  Not on archive.org/APKPure, so upload the stock bundle the patches need to the `stock-apks` release as
  `ch.protonvpn.android-<version>-arm64-v8a.apkm` (e.g. `ch.protonvpn.android-5.21.9.0-arm64-v8a.apkm`).
- **Poweramp Equalizer** (non-root APK only) patched with [**hxreborn/morphe-patches**](https://github.com/hxreborn/morphe-patches):
  `Unlock premium` (premium features, no trial). Same package name as the original app: uninstall the original first.
  The stock Play bundle (`build-NNNN-bundle-play`) comes from APKPure; if it is missing there, take it from the
  [Poweramp forum](https://forum.powerampapp.com/files/category/5-poweramp-equalizer/) and upload it to `stock-apks` as
  `com.maxmpz.equalizer-<version>-arm64-v8a.apkm`.
- **Twitch** (non-root APK only) patched with [**Lurk**](https://github.com/jordanwoodson/lurk-morphe-patches) (Morphe based):
  ad blocking (ad-free backup stream or muted ad breaks), no analytics, 7TV/BetterTTV/FrankerFaceZ emotes, deleted messages,
  auto-claim of channel points and Drops, background audio, sleep timer and more. Same package name as the original app:
  uninstall the original first. Sign in with the Twitch username and password (Google sign-in can fail in the re-signed app).
  The stock apk comes from APKPure.

Get the [latest release](../../releases).

## Features
- Morphe patches + `Voice over translation` + `Yandex voice-over translation`
- Picks the newest YouTube version supported by the patches (`version = "auto"`)
- Morphe settings with custom defaults (`settings-defaults` in `config.toml`), can still be changed in the app:
  header logo **Premium**, **Shorts autoplay** on, default video and Shorts quality on Wi-Fi **1080p**
- Daily CI: rebuilds an app automatically when a new release of its patches appears
- APKMirror on GitHub: optional WireGuard tunnel to your own server (secret `WG_CONFIG`, a wg-quick client config).
  Only APKMirror requests use it (`scripts/wg-netns.sh`); without the secret or when the server is down, APKMirror is skipped
- Module updates through the Magisk/KernelSU manager (`updateJson`)
- Module:
  - installs the matching stock YouTube version itself if needed
  - mounts the patched apk from `/data/adb/rvhc` (not from the modules dir) to avoid root detection
  - recompiles odex (`speed-profile`) after install
  - action button in the root manager to enable/disable mounting

Non-root APKs: install [MicroG-RE](https://github.com/MorpheApp/MicroG-RE/releases) first, then `youtube-dualvot-v*-non-root.apk`
and/or `googlephotos-devanced-v*-non-root.apk` from the release (`gboard-wu-v*.apk`, `proton-vpn-hxreborn-v*.apk` and `twitch-lurk-v*.apk` don't need MicroG). They install next to the original apps (different package names), no root needed.

Root APKs: `youtube-dualvot-v*-root.apk` and `googlephotos-devanced-v*-root.apk` are full apks patched like the modules
(native libs inside): original package names (`com.google.android.youtube`, `com.google.android.apps.photos`), no MicroG
(YouTube: also no stream spoofing). They need root to replace the original apps.

Use [zygisk-detach](https://github.com/j-hc/zygisk-detach) to detach YouTube from the Play Store.
If you see "Reflash needed" after reboots, try [rvmm-zygisk-mount](https://github.com/j-hc/rvmm-zygisk-mount).

## Configuration
Everything is in [`config.toml`](./config.toml). See [`CONFIG.md`](./CONFIG.md) for all options.

- `patches-version = "dev"` to build from dual-vot pre-releases
- `build-mode = "module"` or `"apk"` to build only one of them (default `both`)
- `excluded-patches` / `included-patches` / `patcher-args` to tune patches

## Building
### GitHub Actions
Two channels in two branches, two separate modules (install only one of them):

| | Stable | Dev |
|---|---|---|
| Branch | `main` (default) | `dev` |
| Module id | `youtube-dualvot-arm64` | `youtube-dualvot-dev-arm64` |
| Patches | latest stable dual-vot-patches release | newest release including pre-releases |
| Builds | daily [CI](../../actions/workflows/ci.yml) when a new release is out + manual | manual only |
| GitHub release | marked as latest | marked as pre-release, title ends with `(dev)` |
| Update channel | `update` branch | `update-dev` branch |

Manual run: Actions → **Build Modules** → **Run workflow** → pick the branch (`main` or `dev`).

Stock apks are taken from the own storage first (the `stock-apks` release of this repo), then archive.org,
APKPure, APKMirror (blocked on GitHub runners, works on a home PC) and Uptodown. Every stock apk downloaded from a mirror
is saved to the storage (last 3 versions per app are kept). If no source has the version the patches need,
the build log says which file to upload to `stock-apks` by hand, e.g. `com.google.android.youtube-21.30.216-arm64-v8a.apk`
(`.apkm` for split bundles). Stock apks are checked against the original Google signatures (`sig.txt`).
Each release holds only the apps built in that build; the other apps stay in their older releases.
Old releases are deleted automatically: the last 10 stable and 5 dev releases are kept, and older ones
only while they hold the newest files of an app.
Each build creates a GitHub release titled `YouTube <version> · Dual VoT <patches version>`
with a changelog (YouTube version, patches/CLI versions and the patches release notes).
Workflow permissions must allow write access (Settings → Actions → General → Workflow permissions).

### Own signing key (non-root APK)
Without it, APKs are signed with the public key from this repo, so anyone could make an "update" for your APK.
1. Run `scripts/make-keystore.sh` once (needs Java `keytool`). It creates `~/morphe-module-keystore/release.keystore`.
2. Add the printed `KEYSTORE_BASE64`, `KEYSTORE_PASSWORD`, `KEYSTORE_ALIAS` as repository secrets.
3. Back up the keystore. If you lose it, users will have to uninstall the APK to install new builds.

### Locally (Linux)
Requires `bash`, `jq`, `zip`, `curl`, `java` 21.
```console
$ git clone https://github.com/murikbmx/morphe-module --depth 1
$ cd morphe-module
$ ./build.sh
```
Output goes to `build/`. Local builds don't embed `updateJson`.

## Credits
Based on [revanced-magisk-module](https://github.com/j-hc/revanced-magisk-module) by j-hc.
Patches by [sashade8-ship-it/dual-vot-patches](https://github.com/sashade8-ship-it/dual-vot-patches) and [MorpheApp](https://github.com/MorpheApp/morphe-patches).

## Updates for non-root APKs
Use [Obtainium](https://github.com/ImranR98/Obtainium): add this repository and set "Filter APKs by regular expression"
per app: `youtube-dualvot-v.*-non-root\.apk` (root apk: `youtube-dualvot-v.*[0-9]-root\.apk`), `googlephotos-devanced-v.*-non-root\.apk` (root apk: `googlephotos-devanced-v.*[0-9]-root\.apk`), `gboard-wu-v.*\.apk`, `proton-vpn-hxreborn-v.*\.apk`, `twitch-lurk-v.*\.apk`.
A release holds only the apps built in it, so also set "Filter releases by title regular expression" to the app name
(`YouTube`, `Google Photos`, `Gboard`, `Proton VPN`, `Twitch`) and let Obtainium take the version from the APK, not from the release tag.
