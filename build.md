Gboard: 18.8.3.1022711984-release-arm64-v8a  
PowerampEqualizer: build-1035-bundle-play  
ProtonVPN: 5.22.3.0  

Non-root APK requires [MicroG-RE 7.6.1](https://github.com/MorpheApp/MicroG-RE/releases/tag/7.6.1)  
MicroG-RE for arm64-v8a: [microg-7.6.1-icon-arm64-v8a.apk](https://github.com/MorpheApp/MicroG-RE/releases/download/7.6.1/microg-7.6.1-icon-arm64-v8a.apk)  
Use [zygisk-detach](https://github.com/j-hc/zygisk-detach) to detach the YouTube module from Play Store  

Patches: [dual-vot-patches](https://github.com/sashade8-ship-it/dual-vot-patches)  
Builder: [morphe-module](https://github.com/murikbmx/morphe-module), based on [revanced-magisk-module](https://github.com/j-hc/revanced-magisk-module)
  
Patches: hxreborn/morphe-patches/patches-1.104.0.mpp  
[Changelog](https://github.com/hxreborn/morphe-patches/releases/tag/v1.104.0)

<details><summary>Patches release notes (v1.104.0)</summary>

## [1.104.0](https://github.com/hxreborn/morphe-patches/compare/v1.103.0...v1.104.0) (2026-12-13)

### Bug Fixes

* **AliExpress - Fix dark mode:** show white status bar clock and icons ([4d62400](https://github.com/hxreborn/morphe-patches/commit/4d62400c9c443d5c1e09d4c8b1aaa16f78827ec9))
* **AliExpress - Floating navigation bar:** apply to APKMirror bundle ([1276ae6](https://github.com/hxreborn/morphe-patches/commit/1276ae6677f742b29095f5888b3651a3bd33d4db)), closes [#1302](https://github.com/hxreborn/morphe-patches/issues/1302) [#1429](https://github.com/hxreborn/morphe-patches/issues/1429)
* **AliExpress - Remove bundle deals:** hide Home tile in UK and US ([23eac55](https://github.com/hxreborn/morphe-patches/commit/23eac55fbe8db786c2701af90d7e7cd73fc238a5)), closes [#1388](https://github.com/hxreborn/morphe-patches/issues/1388)
* **Outlook - Summarize messages with AI BYOK:** connect to OpenCode Go ([fdd8488](https://github.com/hxreborn/morphe-patches/commit/fdd8488ef8005aa59c100eaa9224b9889f235a2d))
* **Proton VPN - Pause VPN:** show other times once per hold ([66741ca](https://github.com/hxreborn/morphe-patches/commit/66741cac2fef5df9a8df3690f23dc3407cfc8b72))
* **vpnify:** connect when servers send no domain ([117cb13](https://github.com/hxreborn/morphe-patches/commit/117cb135e9da3cd58040e793e14b09cfad98a852)), closes [#1422](https://github.com/hxreborn/morphe-patches/issues/1422)

### New Features

* **AliExpress - Claim GoGo Match check-in:** collect reward on launch ([9eff1cb](https://github.com/hxreborn/morphe-patches/commit/9eff1cb7658409e689ea44c4e1525ee67fb2626b)), closes [#1428](https://github.com/hxreborn/morphe-patches/issues/1428)
* **AliExpress - Remove bundle deals:** add switch to hide SuperDeals ([679e413](https://github.com/hxreborn/morphe-patches/commit/679e413a0e8ba1d45f0b890310e1907b08220ea2))
* **AliExpress - Remove bundle deals:** hide box on Home ([c9938cc](https://github.com/hxreborn/morphe-patches/commit/c9938cc79f11ae9ffac2d0768603dbaefb17fa23))
* **AliExpress - Remove bundle deals:** hide tile beside SuperDeals ([747bc51](https://github.com/hxreborn/morphe-patches/commit/747bc51f28bbbebb1fc3db3c26949c37249ed250)), closes [#1388](https://github.com/hxreborn/morphe-patches/issues/1388)
* **Chipolo - GmsCore support:** run on phones without Google services ([da3f112](https://github.com/hxreborn/morphe-patches/commit/da3f1127105df0495d84e6eb01f5fde06990317d))
* **MBC Shahid - Android TV support:** open home screen in phone layout ([bf3bac2](https://github.com/hxreborn/morphe-patches/commit/bf3bac291ad63e527c5f0dac26b562cd8235ad0f)), closes [#1425](https://github.com/hxreborn/morphe-patches/issues/1425)
* **Outlook - Summarize messages with AI BYOK:** add quick prompts ([9f3633e](https://github.com/hxreborn/morphe-patches/commit/9f3633ee7c63a183d4056a95d04e1c6ccbc70a39))
* **Outlook - Summarize messages with AI BYOK:** add thread summaries ([39bc7f0](https://github.com/hxreborn/morphe-patches/commit/39bc7f07f6dcbcbe276ccd631961891c69a67267))
* **Outlook - Summarize messages with AI BYOK:** ask follow-up questions ([b11f8c4](https://github.com/hxreborn/morphe-patches/commit/b11f8c4f993c060359fd5cecf3ec54a3c63a3369)), closes [#1407](https://github.com/hxreborn/morphe-patches/issues/1407)
* **Outlook - Summarize messages with AI BYOK:** edit system prompt ([2644543](https://github.com/hxreborn/morphe-patches/commit/2644543ed4bb299dc887d69a2872ba5bee967cdf))
* **Outlook - Summarize messages with AI BYOK:** remember summaries ([cfe3540](https://github.com/hxreborn/morphe-patches/commit/cfe3540710023cf1903e235734c2511ce59f91a2))
* **Outlook - Summarize messages with AI BYOK:** show token usage ([b7d949f](https://github.com/hxreborn/morphe-patches/commit/b7d949fd23cba778f387e8e53370c287412ee39f))
* **Outlook - Summarize messages with AI BYOK:** summarize from inbox ([265221c](https://github.com/hxreborn/morphe-patches/commit/265221cda839321983ef932e772fe045bf43bb46))
* **Outlook - Summarize messages with AI BYOK:** use answer as reply ([f81da54](https://github.com/hxreborn/morphe-patches/commit/f81da54817917a61951e7758e2e74b2d42050407))
* **Showly - Disable analytics:** stop crash reports and ad tracking ([e7702a9](https://github.com/hxreborn/morphe-patches/commit/e7702a93b870deae60958bb27a3c7aa950961aaa)), closes [#1432](https://github.com/hxreborn/morphe-patches/issues/1432)
* update to Patcher 2.9.0 ([29ee699](https://github.com/hxreborn/morphe-patches/commit/29ee6994bc365a728476a66a74818239e16f5689))

### Updated App Support

* **All-In-One Calculator:** add support for `3.4.4` ([cdab23c](https://github.com/hxreborn/morphe-patches/commit/cdab23c53c0c9c429ef5ba09a9e02143a6511012)), closes [#1370](https://github.com/hxreborn/morphe-patches/issues/1370)
* **blockit:** add support for `2.3.5` and `2.3.6` ([892e558](https://github.com/hxreborn/morphe-patches/commit/892e5580da60b12736ed273fe6352e531b80b639)), closes [#1418](https://github.com/hxreborn/morphe-patches/issues/1418)
* **Ground News:** add support for `5.3.0` ([d9ee9c5](https://github.com/hxreborn/morphe-patches/commit/d9ee9c5ec9ab42820e86e08b46cd718711e48051)), closes [#1413](https://github.com/hxreborn/morphe-patches/issues/1413)
* **LingoDeer:** add support for `2.99.428` ([5c9fee2](https://github.com/hxreborn/morphe-patches/commit/5c9fee2e3585a484eb387c6167ac7d6f0a116f77)), closes [#1353](https://github.com/hxreborn/morphe-patches/issues/1353)
* **Proton Authenticator:** add support for `1.4.0` ([9f0f18b](https://github.com/hxreborn/morphe-patches/commit/9f0f18b26bf657a0085b85cde27ece019b9ff70d)), closes [#1447](https://github.com/hxreborn/morphe-patches/issues/1447)
* **vpnify:** add support for `2.3.2` ([f2f328a](https://github.com/hxreborn/morphe-patches/commit/f2f328a85d4fbf3d36d16d16495bf7be434958a5)), closes [#1422](https://github.com/hxreborn/morphe-patches/issues/1422)

</details>

Patches: jasonwu1994/Gboard-patches/patches-5.1.0.mpp  
[Changelog](https://github.com/jasonwu1994/Gboard-patches/releases/tag/v5.1.0)

<details><summary>Patches release notes (v5.1.0)</summary>

### ✨ New Features

* **Gboard:** **Second Toolbar Row**: add **Auto-close after tap**. When it is on, tapping a button on the second toolbar row hides the row.
  * Add **Pin second toolbar** in **Edit toolbar buttons** to switch this right from the keyboard: a filled pin keeps the row open, an outlined pin hides it after a tap.
* **Gboard:** **Frosted Glass**: the emoji, GIF and sticker pages now get the Frosted Glass effect too.
  * The bottom toolbar follows **Background transparency**, like the keyboard background.
  * The tabs on the bottom toolbar and the search box and back button in the top-left corner follow **Key transparency**, like the keys. The selected tab keeps the theme's accent color.

### 🐛 Bug Fixes

* **Gboard:** **Clipboard**: fix a just-copied clip staying in "Recent" after you pin it, while the "Pinned" section stays empty.

### ✨ 新功能

* **Gboard:** **第二排工具列**：新增**點擊後自動收起**。開啟後，點擊第二排的按鈕會自動收起第二排。
  * 在**編輯第二排按鈕**加入**釘選第二排工具列**，即可直接在鍵盤上切換：實心圖釘表示保持開啟，空心圖釘表示點擊後收起。
* **Gboard:** **磨砂玻璃**：表情符號、GIF 和貼圖頁面也套用磨砂玻璃效果。
  * 底部工具列會跟鍵盤背景一樣，套用**背景透明度**。
  * 底部的分頁按鈕、左上角的搜尋框和返回按鈕，會跟按鍵一樣套用**按鍵透明度**；選中的分頁維持主題的強調色。

### 🐛 修復

* **Gboard:** **剪貼簿**：修復釘選剛複製的剪貼簿項目後，項目仍留在「最近」、「已固定」區卻是空的問題。

</details>

CLI: MorpheApp/morphe-cli/morphe-desktop-2.7.0-all.jar    

Skipped:  
GooglePhotos: RookieEnough/De-Vanced/patches-1.6.6.mpp
Twitch: jordanwoodson/lurk-morphe-patches/patches-1.25.1.mpp
YouTube: sashade8-ship-it/dual-vot-patches/patches-2.5.0-dualvot.8.6.0.mpp  
