Gboard: 18.5.4.993608717-release-arm64-v8a  
GooglePhotos: 7.92.0.977185651  
ProtonVPN: 5.22.3.0  
YouTube: 21.30.216  
Default Morphe settings for YouTube:  
- morphe_shorts_quality_default_wifi = 1080
- morphe_hide_end_screen_cards = true
- morphe_hide_end_screen_suggested_video = true
- morphe_header_logo = PREMIUM
- morphe_shorts_autoplay = true
- morphe_video_quality_default_wifi = 1080  

Non-root APK requires [MicroG-RE 7.4.0](https://github.com/MorpheApp/MicroG-RE/releases/tag/7.4.0)  
MicroG-RE for arm64-v8a: [microg-7.4.0-icon-arm64-v8a.apk](https://github.com/MorpheApp/MicroG-RE/releases/download/7.4.0/microg-7.4.0-icon-arm64-v8a.apk)  
Root APK (*-root.apk): original package name, no MicroG and no stream spoofing. Full apk with native libs, install it in place of the original app with root  
Use [zygisk-detach](https://github.com/j-hc/zygisk-detach) to detach the YouTube module from Play Store  

Patches: [dual-vot-patches](https://github.com/sashade8-ship-it/dual-vot-patches)  
Builder: [morphe-module](https://github.com/murikbmx/morphe-module), based on [revanced-magisk-module](https://github.com/j-hc/revanced-magisk-module)
  
Patches: hxreborn/morphe-patches/patches-1.95.0.mpp  
[Changelog](https://github.com/hxreborn/morphe-patches/releases/tag/v1.95.0)

<details><summary>Patches release notes (v1.95.0)</summary>

## [1.95.0](https://github.com/hxreborn/morphe-patches/compare/v1.94.0...v1.95.0) (2026-12-02)

### Bug Fixes

* **AliExpress - Patches menu:** skip restart prompt after empty reset ([332c2b2](https://github.com/hxreborn/morphe-patches/commit/332c2b2b6eb927faf7c4fef42ba1bd6238975ccb))
* **Duolingo - Patches menu:** skip restart prompt after empty reset ([372c90e](https://github.com/hxreborn/morphe-patches/commit/372c90ef922f816c893bc7858822cc9d9ba50fa4))
* **Liftoff - Patches menu:** place the entry inside the Resources card ([6568a72](https://github.com/hxreborn/morphe-patches/commit/6568a72cc2ed3ce68df87a2e0b46205338711148))
* **Liftoff - Patches menu:** skip restart prompt after empty reset ([26c6b78](https://github.com/hxreborn/morphe-patches/commit/26c6b785d90ba172b89fe7b24e069f3a6aa6edd8))
* **MovieBox - Unlock premium:** stop signing users out ([ad35b4b](https://github.com/hxreborn/morphe-patches/commit/ad35b4b8f87a368bbdef82b30be15d43b9e6745f)), closes [#1271](https://github.com/hxreborn/morphe-patches/issues/1271)
* **Network Analyzer:** confirm Tool Options reset before clearing it ([fc3660f](https://github.com/hxreborn/morphe-patches/commit/fc3660f1d67a88e82017115e7dd3aa8fd361d669))
* **Outlook - Patches menu:** skip restart prompt after empty reset ([2081a45](https://github.com/hxreborn/morphe-patches/commit/2081a4503e0e23d8db1f6a68ef9a177a189f441c))
* **Pepper - Disable analytics:** apply on older app versions ([b891812](https://github.com/hxreborn/morphe-patches/commit/b8918122ee3076a564ea8fc621e3ea2c5d5e81d2))
* **Pepper - Disable browsing history:** keep working across app updates ([1a19e92](https://github.com/hxreborn/morphe-patches/commit/1a19e92e7b836f3be98507a6db82a9fffa748bb8))
* **Pepper - Floating navigation bar:** say blur needs Android 12 ([54194ed](https://github.com/hxreborn/morphe-patches/commit/54194ed51715288bf36569951640cc431cda3bf9))
* **Photo Editor Pro - Patches menu:** align log page and choice dialogs ([51c74a0](https://github.com/hxreborn/morphe-patches/commit/51c74a0f26f93cc938285b35abec5e68e98cd5de))
* **Proton - Floating navigation bar:** pass side taps to the page ([65ee00d](https://github.com/hxreborn/morphe-patches/commit/65ee00d623ee83a57ef5e08d35e1c6d0c4d37cf3))
* **Proton - Floating navigation bar:** say blur needs Android 12 ([5f2bf98](https://github.com/hxreborn/morphe-patches/commit/5f2bf982a393d10e82cf8f62b9695e97ac1f9b49))
* **Proton - Floating navigation bar:** unclip the glass shadow ([42e87a4](https://github.com/hxreborn/morphe-patches/commit/42e87a489afaaf33ebbfab710f589e84d806a3d3))
* **Proton - Patches menu:** color dialog Cancel with the accent ([be7f501](https://github.com/hxreborn/morphe-patches/commit/be7f50125660914b6b9489a00e2232398fb89fcb))
* **Proton - Patches menu:** fade the scroll edges ([389bfd6](https://github.com/hxreborn/morphe-patches/commit/389bfd68d6cf54b197c19946e6cf8627f44e551d))
* **Proton - Patches menu:** skip restart prompt after empty reset ([eb5570e](https://github.com/hxreborn/morphe-patches/commit/eb5570e7307c15be2d22bafb6c6beea2bc8d36eb))
* **Proton Authenticator - AMOLED dark theme:** dim cards and dialogs ([40617db](https://github.com/hxreborn/morphe-patches/commit/40617db14dc06f0a955c7bd46dc853dce8c80672)), closes [#1278](https://github.com/hxreborn/morphe-patches/issues/1278)
* **Proton Lumo - Fix input spacing:** remove black bar with large fonts ([31dad97](https://github.com/hxreborn/morphe-patches/commit/31dad979f0b9762b67bab6e1c70a0d475a70f899)), closes [#1112](https://github.com/hxreborn/morphe-patches/issues/1112)
* **Proton Lumo - Fix input spacing:** remove the remaining black bar ([d9b2410](https://github.com/hxreborn/morphe-patches/commit/d9b24107d99573593e8faaad2860ff769e5c3af1)), closes [#1112](https://github.com/hxreborn/morphe-patches/issues/1112)
* **Proton Pass - Floating navigation bar:** clear the inset, slide out ([0200d50](https://github.com/hxreborn/morphe-patches/commit/0200d5006700c541585eab0400762173f73a7571)), closes [#1232](https://github.com/hxreborn/morphe-patches/issues/1232)
* **Proton VPN - Unlock NetShield:** show blocked ad and tracker counts ([f020633](https://github.com/hxreborn/morphe-patches/commit/f020633a29162f9bf481dfdcfe0510c334bf29f6)), closes [#1285](https://github.com/hxreborn/morphe-patches/issues/1285)
* **Shared - Floating navigation bar:** blur the bar on Android 12 and 13 ([7d24e34](https://github.com/hxreborn/morphe-patches/commit/7d24e34682c6f4a11897023f7e077f062f123c90)), closes [#1283](https://github.com/hxreborn/morphe-patches/issues/1283)
* **Shared - Patches menu:** cap dialog width, drop content min height ([277ba7b](https://github.com/hxreborn/morphe-patches/commit/277ba7be83d312b3e88154436aa3f22ccd3bb524))
* **Shared - Patches menu:** skip the restart prompt after an empty reset ([15257e2](https://github.com/hxreborn/morphe-patches/commit/15257e225d30128424754446409c074d9942e5e6))
* **Shared - Patches menu:** tint choice dialog radios with the accent ([59277f0](https://github.com/hxreborn/morphe-patches/commit/59277f0586a49b99968faec4aa3fbd84b7b73b7c))
* **Showly - Floating navigation bar:** say blur needs Android 12 ([955c892](https://github.com/hxreborn/morphe-patches/commit/955c8920768fa6770641240abffd8bd5120f5f7d))
* **TeraBox - Patches menu:** skip restart prompt after empty reset ([88022e3](https://github.com/hxreborn/morphe-patches/commit/88022e3e609e4fa5c506f2139eb8447dbc383e70))
* **TeraBox - Patches menu:** tint choice dialog radios with the accent ([3841ab7](https://github.com/hxreborn/morphe-patches/commit/3841ab79eec9c76654aa6bc2a0744e1e1a1cac9e))
* **TradingView - Floating navigation bar:** say blur needs Android 12 ([e1ca07c](https://github.com/hxreborn/morphe-patches/commit/e1ca07cdf8ea882deb9761d589a391a24fcef349))
* **TradingView - Patches menu:** center switches on multi-line rows ([7364f94](https://github.com/hxreborn/morphe-patches/commit/7364f94d7df793ce7bd06159db2c6351c8fa5d83))
* **TradingView - Patches menu:** skip restart prompt after empty reset ([e7cdb7d](https://github.com/hxreborn/morphe-patches/commit/e7cdb7d616ecf4f3a8e3f4d1ff04180bf81423c5))

### New Features

* **Liftoff - Patches menu:** add row icons and grouped rows ([2d448cc](https://github.com/hxreborn/morphe-patches/commit/2d448cca4f2044a72a0205bd47cde7b7dbe066c9))
* **Notein - Remove Google Play services prompt:** allow use without GMS ([1629e17](https://github.com/hxreborn/morphe-patches/commit/1629e17849cf3bbbf0a3aff4cf351a824bddca1c))
* **Proton Pass - Floating navigation bar:** follow hide on scroll ([46156e9](https://github.com/hxreborn/morphe-patches/commit/46156e923c6c9ca6da752023205c5a7b99945049))
* **Showly - Floating navigation bar:** add a glass search bar option ([df5737f](https://github.com/hxreborn/morphe-patches/commit/df5737f743b747d3db6c6cc4f200ba6fb0ab37f7)), closes [#1279](https://github.com/hxreborn/morphe-patches/issues/1279)
* **TeraBox - Hide navigation buttons:** hide Home, Tera AI or Discover ([bf562fe](https://github.com/hxreborn/morphe-patches/commit/bf562fe2edea08914247a583b52f87a6fd2a25c3)), closes [#1282](https://github.com/hxreborn/morphe-patches/issues/1282)
* **TeraBox - Patches menu:** restyle rows and add icons to every row ([38c6fcf](https://github.com/hxreborn/morphe-patches/commit/38c6fcfd10057ae305668e9b6a56cb116784df7a))
* **TeraBox - Start page:** open on Files instead of Home ([444b772](https://github.com/hxreborn/morphe-patches/commit/444b772e300bcbbf259d3b63bd346a2798c56239))
* **Viber - Patches menu:** add row icons and Material 3 row groups ([b76b791](https://github.com/hxreborn/morphe-patches/commit/b76b7917032ef51a6274c9f883022f610d3d9646))

</details>

Patches: jasonwu1994/Gboard-patches/patches-4.7.0.mpp  
[Changelog](https://github.com/jasonwu1994/Gboard-patches/releases/tag/v4.7.0)

<details><summary>Patches release notes (v4.7.0)</summary>

### ✨ New Features

* **Gboard:** new **Hide Long-Press Accents** patch: hides accented Latin letter variants in letter long-press popups while keeping long-press symbols (such as `@`, `#`, and digits), editing shortcuts, and non-Latin keyboards (such as Zhuyin and Japanese) untouched. Disabled by default; enable it under **Patches → Keys, Layout & Symbols → Hide Long-Press Accents**.
* **Gboard:** **Second Toolbar Row**: add a **Layout** section under **Patches → Second Toolbar Row** with three new controls:
  * **Button alignment**: choose between **Align left (match primary toolbar)**, **Center**, or **Distribute evenly** when there are fewer buttons than the full row width (automatically switches back to horizontal scrolling when buttons overflow).
  * **Icon size**: adjust icon size from **50%** to **150%** relative to Gboard's primary toolbar icons (default **Auto (100%)**).
  * **Row height**: adjust vertical row height and padding from **0%** (flush to the icons) to **150%** (default **Auto (100%)**).
  * The new sliders use a Material 3 Expressive track-and-handle control with a live value badge, haptic detents, and a one-tap **Reset** chip.
* **Gboard:** **Clipboard Enhancements**: **Columns** (under **Patches → Clipboard → Layout**) now adds a **Custom** option supporting **1–10** columns, in addition to the existing `1`, `2 (Default)`, and `3` presets.
* **Gboard:** **Hide Long-Press Accents**: add **Kept accented letters** and **Language presets** (supporting multi-select across 10 common language presets: FR, DE, ES, PT, IT, TR, PL, Nordic, CS/SK, and VI). Any letter in the kept list is automatically preserved in both lowercase and uppercase forms while other accented variants stay hidden; leaving the list empty hides all accented letters.
* **Gboard:** **Settings & Keyboard Preview**: text input dialogs and the bottom-right keyboard preview test box now automatically wrap to multiple lines (up to 6 lines) instead of scrolling on a single line, making longer entries easier to read at a glance.

### 🐛 Bug Fixes

* **Gboard:** **Second Toolbar Row**: match Gboard's primary toolbar icon size accurately by default (respecting `centerInside` intrinsic drawable bounds and live layout updates) so second-row icons no longer appear larger than stock toolbar icons on some devices.
* **Gboard:** **Second Toolbar Row**: fix toolbar buttons appearing disabled or missing on the first keyboard open after switching to Gboard or restarting the process. Buttons now automatically refresh in place as soon as Gboard finishes registering its toolbar actions.
* **Gboard:** **Clipboard Enhancements** and **Custom Symbols**: fix patching failure (`IndexOutOfBoundsException: Index 0 out of bounds for length 0`) on **Morphe Manager 2.10.0** (which bundles **Morphe Patcher 2.8.0**) by terminating trailing smali labels with `nop`, keeping full compatibility with both Morphe Manager 2.10.0 and earlier versions.

### ✨ 新功能

* **Gboard:** 新增 **Hide Long-Press Accents** Patch：隱藏拉丁字母長按彈窗中的重音字母變體，同時保留長按輸入符號（如 `@`、`#`、數字等）、長按編輯快捷鍵，且不影響注音、日文等非拉丁鍵盤。預設關閉，可在 **Patches → 按鍵、版面與符號 → 隱藏長按重音字母**開啟。
* **Gboard:** **第二排工具列**：在 **Patches → 第二排工具列** 下新增**版面配置**區塊，提供三項自訂選項：
  * **按鈕對齊方式**：按鈕數量少於一整排寬度時，可選擇**靠左（對齊主工具列）**、**置中**或**平均分散**（按鈕超出寬度時會自動回復左右滑動）。
  * **圖示大小**：可相對於 Gboard 主工具列圖示在 **50%–150%** 之間微調大小（預設**自動 (100%)**）。
  * **工具列高度**：可在 **0%**（完全貼合圖示、無額外上下留白）至 **150%** 之間調整垂直高度（預設**自動 (100%)**）。
  * 滑桿採用全新 Material 3 Expressive 樣式，支援即時數值標籤、震動刻度回饋與一鍵**重設**。
* **Gboard:** **剪貼簿增強**：**剪貼簿欄數**（位於 **Patches → 剪貼簿 → 版面配置**）除了既有的 `1`、`2（預設）`、`3` 欄外，新增**自訂**選項，支援設定 **1–10** 欄。
* **Gboard:** **隱藏長按重音字母**：新增**保留的重音字母**自訂清單與**語言範本**（支援複選 10 種常見語言範本：法文、德文、西班牙文、葡萄牙文、義大利文、土耳其文、波蘭文、北歐語系、捷克／斯洛伐克文、越南文）。清單內的字母會自動同時保留大小寫，其餘重音變體則繼續隱藏；清單留空即隱藏全部重音字母。
* **Gboard:** **設定頁與鍵盤預覽**：設定頁的文字輸入對話框與右下角鍵盤測試輸入框改為多行自動換行（最多顯示 6 行），輸入較長內容時能一眼檢視全部文字，不再單行向右捲動。

### 🐛 修復

* **Gboard:** **第二排工具列**：修正部分裝置上第二排圖示預設比主工具列偏大的問題，改為直接對齊 Gboard 原生主工具列圖示實際大小（包含 `centerInside` 內建尺寸與版面更新後即時同步）。
* **Gboard:** **第二排工具列**：修復首次切換到 Gboard 或冷啟動開啟鍵盤時，第二排工具列出現部分按鈕反灰無法點擊或短暫缺漏的問題；現在會在 Gboard 完成工具列動作註冊後自動原地更新按鈕狀態。
* **Gboard:** **剪貼簿增強**與**自訂符號**：修復在 **Morphe Manager 2.10.0**（內建 **Morphe Patcher 2.8.0**）上修補失敗（`IndexOutOfBoundsException: Index 0 out of bounds for length 0`）的問題，補齊所有結尾空 smali 標籤後的 `nop` 指令，同時相容 Morphe Manager 2.10.0 與先前版本。

</details>

CLI: MorpheApp/morphe-cli/morphe-desktop-2.6.2-all.jar  
Patches: RookieEnough/De-Vanced/patches-1.6.6.mpp  
[Changelog](https://github.com/RookieEnough/De-Vanced/releases/tag/v1.6.6)

<details><summary>Patches release notes (v1.6.6)</summary>

## [1.6.6](https://github.com/RookieEnough/De-Vanced/compare/v1.6.5...v1.6.6) (2026-11-29)

### 🐛 Bug Fixes

* **Google Photos:** Hide "Uncertified device" dialog ([ebaf6ec](https://github.com/RookieEnough/De-Vanced/commit/ebaf6ecfd8afbbffc67c93e9edbc07bb51080071))

</details>

Patches: sashade8-ship-it/dual-vot-patches/patches-2.4.0-dualvot.8.5.4.mpp  
[Changelog](https://github.com/sashade8-ship-it/dual-vot-patches/releases/tag/v2.4.0-dualvot.8.5.4)

<details><summary>Patches release notes (v2.4.0-dualvot.8.5.4)</summary>

## Dual VoT Patches 2.4.0-dualvot.8.5.4

Stable automated update based on Morphe Patches 2.4.0.

### Included

- Google/other and Yandex voice-over translation in one patch bundle.
- Separate player controls with mutual exclusion.
- Dual VoT volume controls and automatic reset when the video changes.
- Requests for previously untranslated Yandex videos.

### Validation

- Android patch bundle compiled successfully.
- Both translation patches are present in generated metadata.
- Required Dual VoT integration sources and bundle manifest were verified.

This release was produced automatically. Runtime regressions that cannot be
detected by compilation should be reported in this repository.

</details>  

Без изменений, перенесено из релиза 46:  
- youtube-dualvot-v21.30.216-arm64-v8a-2.4.0-dualvot.8.5.4.apk  
