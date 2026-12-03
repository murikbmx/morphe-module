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
Root APK (*-root.apk): original package name, no MicroG (YouTube: no stream spoofing). Full apk with native libs, install it in place of the original app with root  
Use [zygisk-detach](https://github.com/j-hc/zygisk-detach) to detach the YouTube module from Play Store  

Patches: [dual-vot-patches](https://github.com/sashade8-ship-it/dual-vot-patches)  
Builder: [morphe-module](https://github.com/murikbmx/morphe-module), based on [revanced-magisk-module](https://github.com/j-hc/revanced-magisk-module)
  
Patches: hxreborn/morphe-patches/patches-1.96.0.mpp  
[Changelog](https://github.com/hxreborn/morphe-patches/releases/tag/v1.96.0)

<details><summary>Patches release notes (v1.96.0)</summary>

## [1.96.0](https://github.com/hxreborn/morphe-patches/compare/v1.95.0...v1.96.0) (2026-12-03)

### Bug Fixes

* **BeReal - Remove late flag:** hide the toggle behind other screens ([07ad53e](https://github.com/hxreborn/morphe-patches/commit/07ad53e5f33bd8aecdd786dc33364b0430c96832))
* **BeReal - Remove late flag:** show the toggle only on late main posts ([3c4122b](https://github.com/hxreborn/morphe-patches/commit/3c4122b77557d28d7c812239a0028f2bd2ad3a9d))
* **BeReal - Remove late flag:** use the timer window for on time posts ([17d013c](https://github.com/hxreborn/morphe-patches/commit/17d013c5669f2bf8b908e1bfcbeb343477c37d98))
* **Liftoff - Patches menu:** match status bar icons to the menu surface ([a255613](https://github.com/hxreborn/morphe-patches/commit/a255613e88146885b54c98088e86b899c02110d4))
* **Liftoff - Patches menu:** restore the settings row on return ([6ce3d57](https://github.com/hxreborn/morphe-patches/commit/6ce3d57b552212929ab0e3829fa0904768bf7031))
* **MovieBox:** remove `4.0.04.1127.03` app target ([8cacc8a](https://github.com/hxreborn/morphe-patches/commit/8cacc8a9e4bbb5d49b03abc21ec45d60342faa41))
* **Proton Authenticator - Patches menu:** use light cards in light mode ([29717d7](https://github.com/hxreborn/morphe-patches/commit/29717d70cf7f5620aa35feb3fea84085c7770da4))
* **Proton Mail - Hide upgrade promotions:** shorten the description ([b390bfb](https://github.com/hxreborn/morphe-patches/commit/b390bfb93c4b56a6d513664dd24920499b6154f0))
* **Proton Pass - AMOLED dark theme:** dim cards, bars and banners ([37a68cf](https://github.com/hxreborn/morphe-patches/commit/37a68cf6337a3947a29c0bd3e127a60fc9f795e5)), closes [#1291](https://github.com/hxreborn/morphe-patches/issues/1291)
* **Proton Pass - Floating navigation bar:** remove the tab animation ([b54d27c](https://github.com/hxreborn/morphe-patches/commit/b54d27c194a7295524b3b2a313222e10a3191a7b)), closes [#1293](https://github.com/hxreborn/morphe-patches/issues/1293)
* **Proton Pass - Floating navigation bar:** slide out for the add sheet ([0cf1e98](https://github.com/hxreborn/morphe-patches/commit/0cf1e98d4e04d6c1f259dbbb633cee03effc5a3e))
* **Shared - Floating navigation bar:** open the tab a drag ends over ([8ce3dd3](https://github.com/hxreborn/morphe-patches/commit/8ce3dd31581e5566508eb760df06ec7a3bd993d9)), closes [#1293](https://github.com/hxreborn/morphe-patches/issues/1293)
* **Shared - Floating navigation bar:** stop idle blur redraws ([c9dc98d](https://github.com/hxreborn/morphe-patches/commit/c9dc98dd8fe436c5800a7a259aeacc2a04ee0e6a))
* **Shared - Floating navigation bar:** switch tabs while dragging ([cff9a4e](https://github.com/hxreborn/morphe-patches/commit/cff9a4eea2e339a47fc81f71a8519220c0659072)), closes [#1293](https://github.com/hxreborn/morphe-patches/issues/1293)
* **Shared - Patches menu:** finish an update check after a bad value ([38fc1b5](https://github.com/hxreborn/morphe-patches/commit/38fc1b5acc9dabb0112067486429688c5dc81a79))
* **Shared - Patches menu:** keep the About card light for a grey accent ([d951746](https://github.com/hxreborn/morphe-patches/commit/d951746b46107692b96c27cb6821308624fac448))
* **Shared - Patches menu:** show every version a support line names ([2deb2ef](https://github.com/hxreborn/morphe-patches/commit/2deb2ef2378d2f64c4ab1c8b80bfa52b495dc040))
* **Shared - Patches menu:** tint the bug report button with the accent ([8b5a78d](https://github.com/hxreborn/morphe-patches/commit/8b5a78d692cfd060530abe52041663850bc073dc))

### New Features

* **AliExpress - Patches menu:** add About page and patch status ([81671ee](https://github.com/hxreborn/morphe-patches/commit/81671ee795dcc61a5eaa987447c729cd9cfeeb3d))
* **BeReal - Patches menu:** add About page and patch status ([022cb85](https://github.com/hxreborn/morphe-patches/commit/022cb8509e5559e2f3b3ec7212e12d9139e24d4f))
* **BeReal - Remove late flag:** choose on time or late for each late post ([1f5b6cd](https://github.com/hxreborn/morphe-patches/commit/1f5b6cd438fe09e417ea574d6612868ee4a43ac9))
* **BitTorrent - Patches menu:** add About page and patch status ([14691e3](https://github.com/hxreborn/morphe-patches/commit/14691e39b37e21ce240b7931e2fc1eec37d05434))
* **Duolingo - Patches menu:** add About page and patch status ([e951360](https://github.com/hxreborn/morphe-patches/commit/e951360359cef687b09c88f03f1c6d3089eab729))
* **Liftoff - Patches menu:** add About page and patch status ([62cdd44](https://github.com/hxreborn/morphe-patches/commit/62cdd445ceb22f805f6df525f1dd9b32f11a955b))
* **MovieBox - Reduce background activity:** stop idle wakeups ([965332a](https://github.com/hxreborn/morphe-patches/commit/965332a63a42208597ea6a5aa8e24178d168308a))
* **MovieBox - Save downloads to phone:** export downloads to Movies ([ab94345](https://github.com/hxreborn/morphe-patches/commit/ab9434550ea15308fce10d14c0844bb1608ec039)), closes [#1287](https://github.com/hxreborn/morphe-patches/issues/1287)
* **Network Analyzer - Patches menu:** add About page and patch status ([c637823](https://github.com/hxreborn/morphe-patches/commit/c6378231118a461fbeac9561ad6ed9aaf10bef61))
* **Notein - GmsCore support:** sync notes to Google Drive ([ee8ba52](https://github.com/hxreborn/morphe-patches/commit/ee8ba520edf138d4cf7b1b9073985869d1b99871)), closes [#951](https://github.com/hxreborn/morphe-patches/issues/951)
* **Outlook - Patches menu:** add About page and patch status ([41f7405](https://github.com/hxreborn/morphe-patches/commit/41f7405ca88fc4efbd8cf3f0e627e4192ff0a4f2))
* **Patreon - Patches menu:** add About page and patch status ([7adb79a](https://github.com/hxreborn/morphe-patches/commit/7adb79a8edfd11f2c890d6f037dead88f10f9ec4))
* **Pepper - Patches menu:** add About page and patch status ([69b9054](https://github.com/hxreborn/morphe-patches/commit/69b90546e8d7145f54c77d6b83cf813000c3092a))
* **Photo Editor Pro - Patches menu:** add About page and patch status ([3d09e38](https://github.com/hxreborn/morphe-patches/commit/3d09e38dbcd0b48e512792cf71e5eeb1b3a7b2ac))
* **Proton Authenticator - Patches menu:** add About and patch status ([238bc22](https://github.com/hxreborn/morphe-patches/commit/238bc22487b225e09321ac4628bfb794d0d46a32))
* **Proton Mail - Patches menu:** add About page and patch status ([ff15a9d](https://github.com/hxreborn/morphe-patches/commit/ff15a9d8533b2d87a8e39501d2e902f165cf4214))
* **Proton Mail - Patches menu:** use a large collapsing app bar ([8388703](https://github.com/hxreborn/morphe-patches/commit/83887039b1130ffb6d673caad879c362595f1b87))
* **Proton Pass - Patches menu:** add About page and patch status ([0127e23](https://github.com/hxreborn/morphe-patches/commit/0127e23bd282801c46e70b8a953d7650fcf95a2d))
* **Proton VPN - Patches menu:** add About page and patch status ([12e983a](https://github.com/hxreborn/morphe-patches/commit/12e983a57614126b7bbae6b6724fc083d3a05407))
* **ReadEra - Patches menu:** add About page and patch status ([b3ccfa3](https://github.com/hxreborn/morphe-patches/commit/b3ccfa3d7eb2f1247b9d2eb23b909f62f384b3ba))
* **RedReader - Patches menu:** add About page and patch status ([73024c5](https://github.com/hxreborn/morphe-patches/commit/73024c5fd9afde073cee0cbb9bec327ce2508bc1))
* **Shared - Patches menu:** animate page changes ([69b0b25](https://github.com/hxreborn/morphe-patches/commit/69b0b251d5c3ea68cd58d37fcec77b2faeb0ff32))
* **Showly - Patches menu:** add About page and patch status ([d853248](https://github.com/hxreborn/morphe-patches/commit/d85324814711ae19168dbd99f9ba7c66cb2ec02b))
* **TeraBox - Patches menu:** add About page and patch status ([b95a8a3](https://github.com/hxreborn/morphe-patches/commit/b95a8a30d55c313076fdc9b3a2551883d77331c9))
* **TradingView - Patches menu:** add About page and patch status ([6e89577](https://github.com/hxreborn/morphe-patches/commit/6e89577b423e2642b02ba1ba1a9d570b3ad47bed))
* **ULTIMEA - Patches menu:** add About page and patch status ([ade2215](https://github.com/hxreborn/morphe-patches/commit/ade2215c41e893f41b50818558bc21ad17b35a4b))
* **Viber - Patches menu:** add About page and patch status ([184512d](https://github.com/hxreborn/morphe-patches/commit/184512d8c86cdbff3918469ceef5b18b632eaa1c))
* **VPN Super - Patches menu:** add About page and patch status ([abd1158](https://github.com/hxreborn/morphe-patches/commit/abd115857ffe8cf8d55373ebc1e86fe5a9ccf117))
* **µTorrent - Patches menu:** add About page and patch status ([9f41270](https://github.com/hxreborn/morphe-patches/commit/9f41270930aaa5074cc18d47a85ecf72b9256b58))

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

CLI: MorpheApp/morphe-cli/morphe-desktop-2.6.3-all.jar  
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
