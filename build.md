Gboard: 18.5.4.993608717-release-arm64-v8a  
GooglePhotos: 7.92.0.977185651  
⚠️ ProtonVPN не собран: не удалось скачать оригинал. Нужна версия **5.22.3.0** (all).  
Скачайте её, например, с https://www.apkmirror.com/apk/proton-technologies-ag/protonvpn-secure-and-free-vpn и загрузите в релиз 'stock-apks' с именем `ch.protonvpn.android-5.22.3.0-all.apk` (или `.apkm` для split-архива), затем запустите сборку снова.  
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

Patches: jasonwu1994/Gboard-patches/patches-4.6.0.mpp  
[Changelog](https://github.com/jasonwu1994/Gboard-patches/releases/tag/v4.6.0)

<details><summary>Patches release notes (v4.6.0)</summary>

### ✨ New Features

* **Gboard:** **Swipeable Custom Top Row** is renamed to `Snippets & Scripts`. The top-row left/right swipe is gone; instead, a new **Snippets & Scripts** button in the Gboard toolbar opens a more powerful floating panel that works on any keyboard.
* **Gboard:** **Snippets & Scripts**: organize your actions into groups. The settings page now includes a searchable reference for all 32 built-in Host APIs and 14 example scripts.
* **Gboard:** **Snippets & Scripts**: the QuickJS engine is upgraded to v0.18.0.
* **Gboard:** **Snippets & Scripts**: new **Script persistent storage** Host API that keeps values saved across script runs and is shared by all your scripts.
* **Gboard:** **Snippets & Scripts**: new **Auto-use all input when nothing is selected** option. JavaScript scripts can use the whole input field as input, so you no longer have to select text first.
* **Gboard:** new **Second Toolbar Row** patch: adds an always-visible second row of Gboard toolbar buttons. Pick its buttons from Gboard's own toolbar buttons and place the row above or below the main toolbar. You can also add a **Second toolbar** button to the main toolbar to show or hide the row instantly without closing the keyboard.
* **Gboard:** the language model page adds a searchable **About** list that explains what each of the 9 model families does. The dictionary language list and the backup and Flag diff views now support search, filters, and copying.
* **Gboard:** update morphe-patcher to **v2.6.0**.

### 🐛 Bug Fixes

* **Gboard:** **Advanced Voice Typing**: fix battery drain when **Rambler** is selected as the voice input.
* **Gboard:** **Advanced Voice Typing**: fix Rambler voice typing stopping when the screen is rotated.
* **Gboard:** **Advanced Voice Typing**: with **Standard** voice typing, Gboard now remembers the on-device recognizer check result instead of repeating it every time the keyboard opens, which reduces background work in **Speech Recognition & Synthesis**.

### ✨ 新功能

* **Gboard:** **Swipeable Custom Top Row** 更名為 `Snippets & Scripts`，並取消第一排左右滑動。現在改從 Gboard 工具列新增的「Snippets & Scripts」按鈕開啟功能更強大的懸浮面板，任何鍵盤都能使用。
* **Gboard:** **Snippets & Scripts**：動作可以分群組管理。設定頁新增可搜尋的 32 個內建 Host API 說明，另附 14 個腳本範例。
* **Gboard:** **Snippets & Scripts**：QuickJS 引擎升級到 v0.18.0。
* **Gboard:** **Snippets & Scripts**：新增「腳本持久化儲存」Host API，資料在每次執行之間都會保留，所有腳本也能共用。
* **Gboard:** **Snippets & Scripts**：新增「未選取文字時自動使用全部輸入內容」選項。執行 JavaScript 腳本時，不必先選取文字就能把整個輸入欄當作輸入，大幅提升效率。
* **Gboard:** 新增 **Second Toolbar Row** Patch：新增一排常駐的 Gboard 工具列按鈕。按鈕可以從 Gboard 自己的工具列按鈕中挑選，這一排可以放在主工具列上方或下方。也可以在主工具列加上「Second toolbar」按鈕，不必關閉鍵盤就能即時顯示或隱藏第二排。
* **Gboard:** 語言模型頁面新增可搜尋的「關於」清單，說明 9 種模型各自的用途；字典語言清單，以及備份與 Flag 的差異檢視，也都加上了搜尋、篩選與複製功能。
* **Gboard:** 將 morphe-patcher 更新至 **v2.6.0**。

### 🐛 修復

* **Gboard:** **進階語音輸入**：修復選擇 **Rambler** 語音輸入時的耗電問題。
* **Gboard:** **進階語音輸入**：修復旋轉螢幕時，Rambler 語音輸入會被中斷的問題。
* **Gboard:** **進階語音輸入**：使用**標準**語音輸入時，改為沿用裝置端辨識器的檢查結果，不再每次開啟鍵盤都重新檢查，減少「語音辨識與合成」的背景耗電。

</details>

CLI: MorpheApp/morphe-cli/morphe-desktop-2.5.0-all.jar  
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

Без изменений, перенесено из релиза 41:  
- proton-vpn-hxreborn-v5.21.9.0-arm64-v8a.apk  
