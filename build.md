Gboard: 18.5.4.993608717-release-arm64-v8a  
⚠️ **GboardLite не собран:** не удалось скачать патчи (kveld9/kveld-morphe-patches, latest) или Morphe CLI.  
GooglePhotos: 7.92.0.977185651  
ProtonVPN: 5.21.57.0  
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
  
Patches: hxreborn/morphe-patches/patches-1.91.0.mpp  
[Changelog](https://github.com/hxreborn/morphe-patches/releases/tag/v1.91.0)

<details><summary>Patches release notes (v1.91.0)</summary>

## [1.91.0](https://github.com/hxreborn/morphe-patches/compare/v1.90.0...v1.91.0) (2026-11-29)

### Bug Fixes

* **MovieBox - Unlock premium:** keep downloads working on new APIs ([262a0d1](https://github.com/hxreborn/morphe-patches/commit/262a0d13483dcc78242b581cce76d5ec40700d00))
* **Patches menu:** ask to restart after keyboard or TalkBack changes ([832d4ee](https://github.com/hxreborn/morphe-patches/commit/832d4ee880cbe6d1b14500c7123f3afc88041763))
* **Patches menu:** log why a restart failed ([40bdfc2](https://github.com/hxreborn/morphe-patches/commit/40bdfc2c004b9c2eb417ac3638f3b6cb47ff6995))
* **Patches menu:** track values restored by reset and undo ([0c278be](https://github.com/hxreborn/morphe-patches/commit/0c278bed8719fc58a43568407ab81cc6ca191ee7))
* **Proton Pass - Floating navigation bar:** stop covering home banners ([4375976](https://github.com/hxreborn/morphe-patches/commit/43759762bca055b86225948b3b1317ee2ff5c300))

### New Features

* **AliExpress:** declare live settings and exit handling ([03dda59](https://github.com/hxreborn/morphe-patches/commit/03dda590ab79872f3e7eb9c55336d4b65a755b02))
* **BeReal:** remind before leaving changed settings ([e59e342](https://github.com/hxreborn/morphe-patches/commit/e59e34263315f887f5d84410543b8235362ae620))
* **Duolingo:** remind before leaving changed settings ([8a55e80](https://github.com/hxreborn/morphe-patches/commit/8a55e80817cb699336a3196cd2d0516b52dfae82))
* **Liftoff:** remind before leaving changed settings ([2e3f018](https://github.com/hxreborn/morphe-patches/commit/2e3f0182865e8ca5193cd32c36108be686a4888c))
* **Outlook:** remind before leaving changed settings ([c7f8803](https://github.com/hxreborn/morphe-patches/commit/c7f88035e46843bea11b7c55b0c66380a4e1e47f))
* **Patches menu:** remind about pending restarts on exit ([79b2b1d](https://github.com/hxreborn/morphe-patches/commit/79b2b1d6b5742d5c096e08ad0008e4f5c1fa23b3))
* **Patreon:** remind before leaving changed settings ([237a34d](https://github.com/hxreborn/morphe-patches/commit/237a34d1054b55561fe105ce045399216f14a6a8))
* **Pepper - Compact deal cards:** fit more deals on screen ([cdf0328](https://github.com/hxreborn/morphe-patches/commit/cdf03280bfcc2765716ec0788594716fc95779d5))
* **Pepper - Disable tracking vendor startup:** stop vendor upload jobs ([ced6114](https://github.com/hxreborn/morphe-patches/commit/ced61145ea8d120c9eaa7e5f7b3512b705f18cdc))
* **Pepper - Enable debug menu:** show hidden developer menu ([4b8f4bf](https://github.com/hxreborn/morphe-patches/commit/4b8f4bf66b3920ebca8bf55970384875e5cf5d7b))
* **Pepper - Keep event icon:** keep chosen event icon after events end ([11876ea](https://github.com/hxreborn/morphe-patches/commit/11876ea2a36a91ddfe5f2545df44461cd244f360))
* **Pepper - Randomize hardware ID:** send a random ID for each install ([190783a](https://github.com/hxreborn/morphe-patches/commit/190783a4e0a499c229152b81324a505bdf71ae3f))
* **Pepper - Show event icons:** list event app icons outside events ([304b96c](https://github.com/hxreborn/morphe-patches/commit/304b96cbe426513e6914efe6986c066362f035ed))
* **Pepper - Skip consent screen:** skip the startup consent flow ([31df889](https://github.com/hxreborn/morphe-patches/commit/31df889a7b264ff531a952cd0afeaef9db110061)), closes [#1129](https://github.com/hxreborn/morphe-patches/issues/1129)
* **Pepper - Unlock tier icons:** unlock membership tier app icons ([168b8bd](https://github.com/hxreborn/morphe-patches/commit/168b8bd52e5c53c1ea132a253f1fafdc388479fb))
* **Pepper:** add support for 8 regional deal apps ([57b18bf](https://github.com/hxreborn/morphe-patches/commit/57b18bfa6579c820d5e3a5f56b6ad13f049ab800))
* **Proton:** remind before leaving changed settings ([59ba638](https://github.com/hxreborn/morphe-patches/commit/59ba638bba7a65eafaa03a84f9791c71f18ac047))
* **ReadEra:** remind before leaving changed settings ([534537c](https://github.com/hxreborn/morphe-patches/commit/534537c474bdcd9453f24642eb48db2f4fb64a29))
* **RedReader:** declare live filters and exit handling ([56f5c18](https://github.com/hxreborn/morphe-patches/commit/56f5c1835e01b85ab2c59fd23f684bbc4ca567f3))
* **TeraBox:** remind before leaving changed settings ([0ddb149](https://github.com/hxreborn/morphe-patches/commit/0ddb149d928d8c18af416e804736183ade5472c5))
* **Torrent menus:** remind before leaving changed settings ([042d897](https://github.com/hxreborn/morphe-patches/commit/042d897832b6c11c13ae7311ad92f477206bfd1f))
* **ULTIMEA:** remind before leaving changed settings ([4c8c5f6](https://github.com/hxreborn/morphe-patches/commit/4c8c5f6059fc6d5c4b11de46dd14a75b1c2acd5a))
* **ULTIMEA:** track pending theme changes in the menu ([4436620](https://github.com/hxreborn/morphe-patches/commit/4436620dbb938b0dd57f7a8908b684b29f70a315))
* **Viber:** remind before leaving changed settings ([edd4e8d](https://github.com/hxreborn/morphe-patches/commit/edd4e8dbeacf68f8fe078ce0a554ba836befab6c))
* **VPN Super:** declare live settings and exit handling ([be9e833](https://github.com/hxreborn/morphe-patches/commit/be9e83388fca0dd228aea4b60f6d3eec80659629))

### Updated App Support

* **3way:** add support for `3.1.1` ([450b8fb](https://github.com/hxreborn/morphe-patches/commit/450b8fbca4f1560553a3bf5035250213e1cf983d)), closes [#1138](https://github.com/hxreborn/morphe-patches/issues/1138)
* **Aloa:** add support for `1.3.6` ([fe9e727](https://github.com/hxreborn/morphe-patches/commit/fe9e727327a6b247840cba04dc2b17be34bcfe1b)), closes [#1139](https://github.com/hxreborn/morphe-patches/issues/1139)
* **AlpineQuest:** add support for `2.4.1b` ([a0547fa](https://github.com/hxreborn/morphe-patches/commit/a0547fa384f0128930a5bc3441948876227a1835)), closes [#1140](https://github.com/hxreborn/morphe-patches/issues/1140)
* **Arc Player:** add support for `1.5.1.147` ([eff40c3](https://github.com/hxreborn/morphe-patches/commit/eff40c39ec51037ba6abd48b69ef0ea249ac122b)), closes [#1141](https://github.com/hxreborn/morphe-patches/issues/1141)
* **ArduinoDroid:** add support for `9.8.0` ([ec9a309](https://github.com/hxreborn/morphe-patches/commit/ec9a30923fa9b3ab4e87d0e3fe0c8ab1dd5d3ccd)), closes [#1142](https://github.com/hxreborn/morphe-patches/issues/1142)
* **AtloMaps:** add support for `2.0.4` ([bc35351](https://github.com/hxreborn/morphe-patches/commit/bc35351270a3afa2b9dfad1e7050a5767af8dfdf)), closes [#1143](https://github.com/hxreborn/morphe-patches/issues/1143)
* **Biwenger:** add support for `4.0.7` ([2538eb1](https://github.com/hxreborn/morphe-patches/commit/2538eb1c978e3dd708f7fa7e9e3a08eabe82bb8f)), closes [#1145](https://github.com/hxreborn/morphe-patches/issues/1145)
* **botim:** add support for `4.22.1` ([8662046](https://github.com/hxreborn/morphe-patches/commit/86620467078efc2ed36312f8e043bc978b50edfe)), closes [#1147](https://github.com/hxreborn/morphe-patches/issues/1147)
* **CalcNote:** add support for `2.25.112` ([fb10501](https://github.com/hxreborn/morphe-patches/commit/fb105012c861dba1eb1620c52c25fb368b674cab)), closes [#1148](https://github.com/hxreborn/morphe-patches/issues/1148)
* **Clone App:** add support for `4.2.6` ([c233a6d](https://github.com/hxreborn/morphe-patches/commit/c233a6de8e0912b4961b666560a322b8d83b850f)), closes [#1155](https://github.com/hxreborn/morphe-patches/issues/1155)
* **Cx File Explorer:** add support for `2.8.3` ([1bfee8f](https://github.com/hxreborn/morphe-patches/commit/1bfee8fe007d41379f1359e237a93584938a2023)), closes [#1158](https://github.com/hxreborn/morphe-patches/issues/1158)
* **Cxxdroid:** add support for `6.1_arm64` ([e9adc8d](https://github.com/hxreborn/morphe-patches/commit/e9adc8de0b3c548e4875fed99d2c964e4c43ef89)), closes [#1159](https://github.com/hxreborn/morphe-patches/issues/1159)
* **Duolingo:** add support for `6.106.7` ([2f3d6bf](https://github.com/hxreborn/morphe-patches/commit/2f3d6bff59c98d526b4f4d8aece845afdd393e4b)), closes [#1162](https://github.com/hxreborn/morphe-patches/issues/1162)
* **Echo Equalizer:** add support for `10.2` ([69e655d](https://github.com/hxreborn/morphe-patches/commit/69e655d6da396e59f30e5a3e5eb68c4d6233b79b)), closes [#1163](https://github.com/hxreborn/morphe-patches/issues/1163)
* **Echogram:** add support for `1.1.5` ([23d3672](https://github.com/hxreborn/morphe-patches/commit/23d3672f42d3e3712d94aa646df34f46ca688ab1)), closes [#1164](https://github.com/hxreborn/morphe-patches/issues/1164)
* **Fddb:** add support for `v7.9.0-Build-1-gms-release` ([4c4e250](https://github.com/hxreborn/morphe-patches/commit/4c4e250057db3fe467412b8e42f2d1a919786640)), closes [#1166](https://github.com/hxreborn/morphe-patches/issues/1166)
* **Film(ish):** add support for `1.2` ([84f29d3](https://github.com/hxreborn/morphe-patches/commit/84f29d35eca42c09077d7d6ffdd489b6ef7f2758)), closes [#1167](https://github.com/hxreborn/morphe-patches/issues/1167)
* **FV File Explorer:** add support for `1.29.2` ([b22c449](https://github.com/hxreborn/morphe-patches/commit/b22c4498afd5fb95c1b31eb653e9dc03aa904a22)), closes [#1170](https://github.com/hxreborn/morphe-patches/issues/1170)
* **Ground News:** add support for `5.2.0` ([1479edd](https://github.com/hxreborn/morphe-patches/commit/1479edd6a7a30aa09a9b116e68448b33e4cecf74)), closes [#1171](https://github.com/hxreborn/morphe-patches/issues/1171)
* **Habitify:** add support for `53.4.0` ([2d2f983](https://github.com/hxreborn/morphe-patches/commit/2d2f983d7b41c907fa09de40cbff1a2c7c156ecb)), closes [#1172](https://github.com/hxreborn/morphe-patches/issues/1172)
* **Hypic:** add support for `10.3.0` ([fc3c4ae](https://github.com/hxreborn/morphe-patches/commit/fc3c4aec93e5a2b8e13450b4db679c5acc0f0a5b)), closes [#1173](https://github.com/hxreborn/morphe-patches/issues/1173)
* **iLovePDF:** add support for `4.3.0` ([621de15](https://github.com/hxreborn/morphe-patches/commit/621de15bf18bac67aec0ea3bd749a6f9e85126be)), closes [#1174](https://github.com/hxreborn/morphe-patches/issues/1174)
* **Klassik Radio+:** add support for `p5.12.3` ([4ae673b](https://github.com/hxreborn/morphe-patches/commit/4ae673bcf3301520e7818eabbe2d3863008724ae)), closes [#1178](https://github.com/hxreborn/morphe-patches/issues/1178)
* **Liftoff:** add support for `2.18.4` ([ae99445](https://github.com/hxreborn/morphe-patches/commit/ae994456c0750cee2b8dfc376bb4317e7ddcb191)), closes [#1179](https://github.com/hxreborn/morphe-patches/issues/1179)
* **MBC Shahid:** add support for `8.13.1` ([d659f81](https://github.com/hxreborn/morphe-patches/commit/d659f81d2e7fcef85af183c3f7c16e8b046ca58d)), closes [#1180](https://github.com/hxreborn/morphe-patches/issues/1180)
* **Monet Launcher:** add support for `1.1.2` ([be4a0d9](https://github.com/hxreborn/morphe-patches/commit/be4a0d9fc1f7789ad7a0a2384ac1cc59d8e1cb0c)), closes [#1181](https://github.com/hxreborn/morphe-patches/issues/1181)
* **Muviz Widgets:** add support for `1.1.7.0` ([3ec1862](https://github.com/hxreborn/morphe-patches/commit/3ec1862935156824595ebf5e099fcdcf93d6fd99)), closes [#1183](https://github.com/hxreborn/morphe-patches/issues/1183)
* **Notein:** add support for `v2.1.67.0` ([9ae7bc7](https://github.com/hxreborn/morphe-patches/commit/9ae7bc74cc62e57999748e42a510f3ca2cbfcbab)), closes [#1184](https://github.com/hxreborn/morphe-patches/issues/1184)
* **Notesnook:** add support for `3.4.17` ([a591805](https://github.com/hxreborn/morphe-patches/commit/a591805a288d1b58b7231ad73781368bed8c618b)), closes [#1185](https://github.com/hxreborn/morphe-patches/issues/1185)
* **one sec:** add support for `3.1.0` ([1fe9257](https://github.com/hxreborn/morphe-patches/commit/1fe92577c57e01c149394ba49833eba9f329c4dc)), closes [#1186](https://github.com/hxreborn/morphe-patches/issues/1186)
* **One4Home Launcher:** add support for `0.5.230` ([59f027f](https://github.com/hxreborn/morphe-patches/commit/59f027f12c7bff154c3568f490bbe56c7365e9a6)), closes [#1187](https://github.com/hxreborn/morphe-patches/issues/1187)
* **Opal:** add support for `4.21.1` ([74e736f](https://github.com/hxreborn/morphe-patches/commit/74e736fd9783b4757e3451aeb2685e9381e96d2d)), closes [#1188](https://github.com/hxreborn/morphe-patches/issues/1188)
* **Proton Mail:** add support for `7.12.4` and `7.12.11` ([d3dbca2](https://github.com/hxreborn/morphe-patches/commit/d3dbca2cba464c6d15b0ff75cc5cdc57eb307193)), closes [#1134](https://github.com/hxreborn/morphe-patches/issues/1134)
* **Proton Pass:** add support for `1.42.1` and `1.43.0` ([0271080](https://github.com/hxreborn/morphe-patches/commit/0271080186278be7582ccde709e5845ad2462fd4)), closes [#1133](https://github.com/hxreborn/morphe-patches/issues/1133)
* **Quick Cursor:** add support for `3.4.2` ([e8ff76d](https://github.com/hxreborn/morphe-patches/commit/e8ff76d17327b833b7b96f20bb10cae9bb2fdfcd)), closes [#1191](https://github.com/hxreborn/morphe-patches/issues/1191)
* **Trainline:** add support for `443.0.0.186294` ([2ed8e34](https://github.com/hxreborn/morphe-patches/commit/2ed8e342f766e8d36bff20980ad3e4ca993bbdb4)), closes [#1192](https://github.com/hxreborn/morphe-patches/issues/1192)

</details>

Patches: jasonwu1994/Gboard-patches/patches-4.5.0.mpp  
[Changelog](https://github.com/jasonwu1994/Gboard-patches/releases/tag/v4.5.0)

<details><summary>Patches release notes (v4.5.0)</summary>

### ✨ New Features

* **Gboard:** **Web Clipboard**: add bidirectional image and screenshot sync. Copy an image or take a screenshot on your phone to see it in the web portal right away, or upload, paste, or drag-and-drop one or multiple images from your browser directly into your phone's clipboard and Gboard clipboard history.
* **Gboard:** **Web Clipboard**: upgrade the image viewer and workspace UI with a fullscreen lightbox featuring fixed full-height left/right navigation edges, a bottom thumbnail filmstrip for quick switching, top-right copy/download/close actions, compact upload previews, a checkerboard backdrop for transparent images, and refined empty states and same-day timestamps.
* **Gboard:** add 11 more languages to the `Patches` settings page: Simplified Chinese, Japanese, Korean, Spanish, Brazilian Portuguese, Russian, German, French, Vietnamese, Indonesian, and Turkish. When **Language** is set to **System default**, the settings page follows your system language if it is supported; you can also pick any of the 13 bundled languages manually. Any text that is not translated yet is shown in English.
* **Gboard:** add 9 more buttons to the `Toolbar Editing Buttons` patch: Forward Delete, Paste as plain text, Home, End, Tab, and the Left, Right, Up, and Down arrow keys.
* **Gboard:** toolbar button labels for `Toolbar Editing Buttons`, `Floating Web Search`, and `Incognito Mode Toggle` now follow the **Language** setting on the `Patches` settings page instead of always showing English.
* **Gboard:** **Clipboard Enhancements** adds an optional **Select All** button at the far left of the clipboard edit toolbar. Enable it under **Patches → Clipboard → General**, where the setting includes a description and preview. **Select All** includes pinned clips by default. Turn on **Exclude pinned clips** to select only unpinned clips, then use Gboard’s built-in **Delete** button to remove the selection.
* **Gboard:** **Backup & Restore** can now export Gboard's own personal data to a ZIP file. You choose what to include: learned words, personal dictionary, blocked suggestions, emoji and GIF history, custom themes, pinned clipboard items, and Gboard settings.
* **Gboard:** **Import Gboard data** restores the items you choose. Before importing, it lists everything that will be replaced. Afterwards, it shows the result for each item and offers **Restart Gboard**. Backups from a newer Gboard are rejected. Only pinned clipboard items are included, and Gboard may ask for contacts access after you restore settings.

### 🐛 Bug Fixes

* **Gboard:** **Web Clipboard**: fix cleared messages reappearing after reloading the page by clearing the phone-hosted latest clipboard snapshot along with the browser thread.
* **Gboard:** **Web Clipboard**: fix message ordering when phone and computer clocks differ by ordering thread items using the browser's local receive time.
* **Gboard:** **Web Clipboard**: fix top action button clipping in the image lightbox, corner border clipping on the drag-and-drop overlay, and potential history entry collisions when uploading multiple images at once.
* **Gboard:** **Toolbar Editing Buttons**: redraw the Select All icon so it no longer looks identical to Gboard's built-in Resize button.
* **Gboard:** **Frosted Glass**: fix an issue where invoking the keyboard could leave the background transparent without blur until you tap a key, by scheduling a single next-frame redraw after a new blur surface is created.

### ✨ 新功能

* **Gboard:** **Web Clipboard**：新增雙向圖片與截圖同步。在手機複製圖片或截圖後會即時顯示在網頁端；在電腦網頁點選、貼上或拖曳單張／多張圖片，也會直接同步到手機系統剪貼簿與 Gboard 剪貼簿歷史中。
* **Gboard:** **Web Clipboard**：優化圖片檢視與介面體驗，包含全新全螢幕圖片預覽燈箱（固定左右全高切換區域、底部所有圖片縮圖預覽列、右上角複製／下載／關閉按鈕）、精簡的待傳圖片列、透明圖片棋盤格底紋，以及更俐落的空狀態與同日時間戳顯示。
* **Gboard:** `Patches` 設定頁新增 11 種語言：簡體中文、日文、韓文、西班牙文、巴西葡萄牙文、俄文、德文、法文、越南文、印尼文與土耳其文。「語言」設為「跟隨系統」時，若系統語言在支援範圍內，設定頁會自動切換；也可以手動選擇任一種內建語言（共 13 種）。尚未翻譯的文字會以英文顯示。
* **Gboard:** `Toolbar Editing Buttons` Patch 新增 9 個按鈕：向前刪除、純文字貼上、行首、行尾、Tab，以及上、下、左、右方向鍵。
* **Gboard:** `Toolbar Editing Buttons`、`Floating Web Search` 與 `Incognito Mode Toggle` 的工具列按鈕文字改為跟隨 `Patches` 設定頁的「語言」設定，不再固定顯示英文。
* **Gboard:** **剪貼簿增強**新增「編輯時新增全選按鈕」，預設關閉。可在 **Patches → 剪貼簿 → 一般**查看說明、預覽並開啟。啟用後，「全選」會出現在編輯工具列最左側，預設包含釘選項目。開啟「排除釘選」後，全選只勾選未釘選項目，再按 Gboard 原生刪除鍵即可批次刪除。
* **Gboard:** **備份與還原**新增 Gboard 個人化資料匯出，可以自選要存進 ZIP 檔的項目：記憶字詞、個人字典、封鎖的建議字詞、表情符號與 GIF 紀錄、自訂主題、已固定的剪貼簿項目和 Gboard 設定。
* **Gboard:** 「匯入 Gboard 資料」可以自選要還原的項目。匯入前會列出所有會被覆蓋的內容，完成後逐項顯示結果，並提供「重新啟動 Gboard」。較新版本 Gboard 的備份無法匯入。剪貼簿只包含已固定的項目；還原 Gboard 設定後，Gboard 可能會要求聯絡人權限。

### 🐛 修復

* **Gboard:** **Web Clipboard**：修復清空對話後重新整理網頁時舊訊息會再次出現的問題，現在清空時會一併重置手機端快取的最新剪貼簿狀態。
* **Gboard:** **Web Clipboard**：修復手機與電腦系統時間存在誤差時訊息排序錯亂的問題，改以電腦端實際收到訊息的時間排序。
* **Gboard:** **Web Clipboard**：修復圖片預覽燈箱頂部按鈕裁切、拖曳上傳外框四角邊線被遮擋，以及連續上傳多張圖片時 Gboard 剪貼簿歷史項目可能互相覆蓋的問題。
* **Gboard:** **Toolbar Editing Buttons**：重新繪製「全選」圖示，不再與 Gboard 內建的「調整大小」按鈕完全相同。
* **Gboard:** **磨砂玻璃**：修復開啟鍵盤時背景可能只剩透明、沒有顯示模糊效果，必須按下任意按鍵後才恢復的問題；現在建立新的模糊表面後會自動補排一次下一幀重繪。

</details>

CLI: MorpheApp/morphe-cli/morphe-desktop-2.4.0-all.jar  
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

Без изменений, перенесено из релиза 31:  
- gboard-lite-kveld-v18.6.3.1002251336-lite_release-arm64-v8a.apk  
