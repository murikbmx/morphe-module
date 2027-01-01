Gboard: 18.8.3.1022711984-release-arm64-v8a  
GooglePhotos: 8.2.1.1030128190  
PowerampEqualizer: build-1035-bundle-play  
ProtonVPN: 5.22.38.0  
Twitch: 32.5.0  
YouTube: 21.35.448  
Default Morphe settings for YouTube:  
- morphe_header_logo = PREMIUM
- morphe_hide_end_screen_cards = true
- morphe_hide_end_screen_suggested_video = true
- morphe_shorts_autoplay = true
- morphe_shorts_quality_default_wifi = 1080
- morphe_video_quality_default_wifi = 1080  

Non-root APK requires [MicroG-RE 8.0.2](https://github.com/MorpheApp/morphe-microg/releases/tag/8.0.2)  
MicroG-RE for arm64-v8a: [microg-8.0.2-icon-arm64-v8a.apk](https://github.com/MorpheApp/morphe-microg/releases/download/8.0.2/microg-8.0.2-icon-arm64-v8a.apk)  
Root APK (*-root.apk): original package name, no MicroG (YouTube: no stream spoofing). Full apk with native libs, install it in place of the original app with root  
Use [zygisk-detach](https://github.com/j-hc/zygisk-detach) to detach the YouTube module from Play Store  

Patches: [dual-vot-patches](https://github.com/sashade8-ship-it/dual-vot-patches)  
Builder: [morphe-module](https://github.com/murikbmx/morphe-module), based on [revanced-magisk-module](https://github.com/j-hc/revanced-magisk-module)
  
Patches: hxreborn/morphe-patches/patches-1.118.1.mpp  
[Changelog](https://github.com/hxreborn/morphe-patches/releases/tag/v1.118.1)

<details><summary>Patches release notes (v1.118.1)</summary>

## [1.118.1](https://github.com/hxreborn/morphe-patches/compare/v1.118.0...v1.118.1) (2026-12-31)

### Bug Fixes

* **DeepSeek, DSeek:** remove Expert and Vision choices and model name label ([92e0471](https://github.com/hxreborn/morphe-patches/commit/92e0471308e37f7c8a9bac0c4a1ed2d89ecc3c61))
* **Hypic - Hide upgrade promotions:** hide new Pro card on Me tab ([3e6846a](https://github.com/hxreborn/morphe-patches/commit/3e6846ae1e342e0ea0517fe7daf33ad8de1d3872))
* **Hypic - Unlock premium:** show filters in countries without Pro ([b6191a1](https://github.com/hxreborn/morphe-patches/commit/b6191a137200ccd1a1d5706d567fc57d88e2a04f)), closes [#1781](https://github.com/hxreborn/morphe-patches/issues/1781)
* **Shared - Patches menu:** show changelog entries as plain text ([4fc0663](https://github.com/hxreborn/morphe-patches/commit/4fc06637b2f37c83848d2962129aaae8055d71a2))
* **Shared - Patches menu:** write out supported versions in changelog ([9bcfce6](https://github.com/hxreborn/morphe-patches/commit/9bcfce66d3a723e3a4dbbdee8487ab3725c2b7b2))
* **TradingView - Unlock chart features:** show more indicators on 2m ([e126514](https://github.com/hxreborn/morphe-patches/commit/e126514e80ab5620f0ed0c6cd508e225786133d7))
* **Viber - Hide Viber Out and channel promotions:** keep contact filters ([a345f9e](https://github.com/hxreborn/morphe-patches/commit/a345f9ee046fe107885503fd9c7151863bf46b02)), closes [#1784](https://github.com/hxreborn/morphe-patches/issues/1784)

### Updated App Support

* **MovieBox TV:** add support for `1.2.5.1228.03` ([09c0314](https://github.com/hxreborn/morphe-patches/commit/09c03146ceb043ebbe82f31834262e98df2f7551))

</details>

Patches: jasonwu1994/Gboard-patches/patches-5.4.0.mpp  
[Changelog](https://github.com/jasonwu1994/Gboard-patches/releases/tag/v5.4.0)

<details><summary>Patches release notes (v5.4.0)</summary>

### ✨ New Features

* **Gboard:** completely redesign **Custom Symbols** with a dedicated toolbar panel, customizable symbol groups, favorites, and drag-and-drop sorting. ([#323](https://github.com/jasonwu1994/Gboard-patches/issues/323))
  * Access **Custom Symbols** directly from the Gboard toolbar across all keyboard languages. The previous long-press comma shortcut (`♥`) and emoji keyboard tab have been removed.
  * Support both the primary toolbar and **Second Toolbar Row**.
  * Preserve all 11 built-in symbol categories and existing recently used symbols when upgrading.
  * Create, edit, delete, and reorder up to 32 custom groups, with up to 256 entries per group. Each entry supports multiple characters, such as `()`, `[]`, `「」`, and `≧`.
  * Add a **Favorites** category supporting up to 512 symbols. Tap **☆** to enter editing mode, then tap symbols to add or remove them from favorites.
  * Long-press and drag symbols directly within custom groups and favorites to rearrange them. Built-in categories retain their original order.
  * Swipe left or right to switch categories. The category bar automatically hides when scrolling down and reappears when scrolling up, providing more space for symbols.
  * Customize the number of symbols per row from 4 to 10 (default: 8). Symbol sizes automatically adjust to fit the available space.
  * Pin the panel to continuously insert symbols, or unpin it to automatically close after inserting a symbol.
  * Remember the last selected category and up to 48 recently used symbols.
  * Support importing and exporting custom groups and layout settings as JSON files.
  * Integrate custom groups, favorites, recent history, and pin preferences with **Export/Import Patches settings**.
  * Add a dedicated settings page under **Patches → Keys, Layout & Symbols → Custom Symbols**, accessible directly from the panel.
* **Gboard:** expand **Snippets & Scripts** with per-group layouts, multiple global scripts, interactive JavaScript actions, and improved debugging. ([#326](https://github.com/jasonwu1994/Gboard-patches/issues/326))
  * Set each group to display 1 to 10 items per row or keep the global setting.
  * Manage multiple scripts on the new **Global JavaScript** page. Search, filter, duplicate, reorder, and enable or disable scripts individually. Enabled scripts load in order, and changes take effect on the next run without restarting Gboard.
  * Lock or unlock code in the global script editor just like in the action editor. Test a draft with other enabled scripts before saving it.
  * Automatically migrate existing global code to an enabled **Default** script. Both Snippets & Scripts and Patches backups preserve script names, code, order, and enabled states.
  * Enable **Show JavaScript errors** to display errors on the keyboard for up to 6 seconds. **JavaScript error history** keeps up to 100 errors from keyboard actions and editor tests over the last 24 hours. View source locations, jump to the affected global script, or copy one or all entries.
  * Upgrade **QuickJS-NG** from v0.18.0 to v0.19.0 and introduce **Host API v2** with 18 new methods.
  * Use `await requestChoice(items)` and `await requestConfirmation(message)` to ask for a choice or confirmation while a script is running. Each prompt can wait up to 60 seconds without using the script’s execution time.
  * Display results directly on the keyboard for copying or insertion with `showResult()`, compare edits before applying them with `previewChanges()`, or let users pick a final result with `showResultPicker()`.
  * Read and adjust the selection with `getSelection()` and `setSelection()`, highlight a placeholder with `insertTextAndSelect()`, and use `replaceInputIfUnchanged()` to avoid overwriting text edited while waiting for a response.
  * Inspect the input source, runtime capabilities, and remaining execution time with `getInputInfo()`, `getRuntimeInfo()`, and `getRemainingTimeMs()`.
  * Add `console.log()`, `console.info()`, `console.warn()`, `console.error()`, `console.time()`, and `console.timeEnd()`. Test reports now show output, simulated edits, elapsed time, and separately copyable Console logs and HTTP request details.
  * Set per-request limits in `httpFetch()` and `httpRequest()` with `timeoutMs`, `connectTimeoutMs`, `readTimeoutMs`, and `responseBodyLimitBytes`. Scripts can catch a request timeout and try a fallback service within the remaining execution time.
  * Pass query parameters and JSON payloads with `params` and `json`. Use structured HTTP error codes, `durationMs`, and `retryAfterMs` to handle failures and rate limits.
  * Expand **Script templates** from 14 to 26, including smart replies, text formatting, and HTTP fallback requests. Try a template with sample input or add it as a new action in a group of your choice.
  * Organize the 50 entries in the **Host API reference** into 10 categories. Both pages support search, show category counts, and link each API to related templates and back.

### 🐛 Bug Fixes

* **Gboard:** fix a gap below **Custom Symbols**, **Snippets & Scripts**, and JavaScript panels that could expose the bottom row of keys on devices such as the Galaxy S25 Ultra.
  * Docked panels now follow the visible keyboard bounds as the keyboard or navigation bar changes size. System navigation controls remain accessible.
  * Prevent hidden or detached keyboards from causing panels to cover the entire input area or intercept taps.
* **Gboard:** prevent delayed script results from replacing newer panels or overwriting newer changes to script storage after a choice or confirmation.
* **Gboard:** fix incorrectly appended query parameters when a URL ends in a literal `?`. `PATCH` requests now read the final response even if the server sends an interim response first.
* **Gboard:** fix compatibility issues with Gboard's **Floating Keyboard** mode. ([#327](https://github.com/jasonwu1994/Gboard-patches/issues/327))
  * **Snippets & Scripts** and **Custom Symbols** panels now open directly within the floating keyboard instead of appearing at the top of the screen.
  * Both panels automatically follow the keyboard when moved or resized, while keeping the bottom drag handle accessible.
  * Fix an issue where tapping panel items could fail to insert text, trigger the underlying application, or unexpectedly close a pinned panel.
  * **Simple Calculator** suggestions now follow the floating keyboard's suggestion bar and automatically adjust to the available width. Suggestions temporarily hide when there is insufficient space to display the complete result.
  * Prevent underlying toolbar icons from showing through the calculator suggestion bar or receiving unintended taps.
  * **Second Toolbar Row** now automatically repositions itself when switching between floating and docked keyboard modes, preserving the configured toolbar position.
  * Improve panel cleanup and prevent outdated overlays from remaining visible or intercepting touches when switching keyboard modes.
* **Gboard:** fix an issue where **AI Writing Tools** would immediately display "Can't use this tool right now. Try again later." when using the Gboard server backend. ([#336](https://github.com/jasonwu1994/Gboard-patches/issues/336))

### ✨ 新功能

* **Gboard:** 全面重構**自訂符號**，新增獨立的工具列面板、自訂符號群組、收藏及拖曳排序功能。([#323](https://github.com/jasonwu1994/Gboard-patches/issues/323))
  * 現在可直接從 Gboard 工具列開啟**自訂符號**，適用於所有語言鍵盤。移除原本長按逗號的愛心（`♥`）快捷入口及表情符號鍵盤底部分頁。
  * 支援將自訂符號加入第一排工具列及**第二排工具列**。
  * 升級時保留原有的 11 種內建符號分類及最近使用紀錄。
  * 支援新增、編輯、刪除及拖曳排序自訂群組，最多可建立 32 個群組，每組最多 256 個項目。每個項目皆支援多字元組合，例如 `()`、`[]`、`「」`、`≧`。
  * 新增**收藏**分類，最多可收藏 512 個符號。點擊 **☆** 進入編輯模式後，即可點選符號加入或移除收藏。
  * 可直接在自訂群組及收藏面板中長按並拖曳符號調整順序，內建分類維持原始排序。
  * 支援左右滑動切換分類。向下捲動時自動隱藏分類列，向上捲動時重新顯示，提供更多符號顯示空間。
  * 支援自訂每列顯示 4 至 10 個符號（預設 8 個），符號大小會依照可用空間自動調整。
  * 支援釘選面板以連續輸入符號，取消釘選後則會在輸入符號後自動關閉面板。
  * 自動記住上次選擇的分類及最多 48 筆最近使用的符號。
  * 支援透過 JSON 檔案匯出及匯入自訂群組與版面設定。
  * 自訂群組、收藏、最近使用紀錄及釘選狀態皆整合至**匯出／匯入 Patches 設定**功能。
  * 在 **Patches → 按鍵、版面與符號 → 自訂符號** 新增獨立設定頁面，也可直接從面板開啟設定。
* **Gboard:** 擴充**常用片段與腳本**，支援各群組獨立欄數、多個全域腳本、互動式 JavaScript 動作，並強化除錯功能。([#326](https://github.com/jasonwu1994/Gboard-patches/issues/326))
  * 各群組可獨立設定每列顯示 1 至 10 個項目，或沿用全域欄數。
  * 新增獨立的**全域 JavaScript** 管理頁面，支援搜尋、篩選、建立副本、拖曳排序，以及個別啟用或停用腳本。已啟用的腳本會依序載入，變更於下次執行時生效，無須重新啟動 Gboard。
  * 全域腳本編輯器沿用一般動作編輯器的「🔒 已鎖定」與「🔓 已解鎖」切換功能。儲存前可將草稿與其他已啟用的腳本一起測試。
  * 升級時，原有的全域程式碼會自動轉為已啟用的「預設」腳本。透過「常用片段與腳本」或 Patches 匯出／匯入設定時，皆會保留腳本名稱、程式碼、順序及啟用狀態。
  * 開啟**顯示 JavaScript 錯誤詳情**後，鍵盤會顯示錯誤訊息最多 6 秒。**JavaScript 錯誤紀錄**會保留最近 24 小時內的鍵盤動作及編輯器測試錯誤，最多 100 筆。可查看錯誤位置、跳轉至相關全域腳本，或複製單筆及全部紀錄。
  * 將 **QuickJS-NG** 從 v0.18.0 升級至 v0.19.0，推出 **Host API v2**，新增 18 個方法。
  * 支援透過 `await requestChoice(items)` 和 `await requestConfirmation(message)` 在腳本執行途中讓使用者選擇或確認，再依回答繼續執行。每次互動最多可等待 60 秒，等待時間不計入腳本執行時限。
  * 支援透過 `showResult()` 在鍵盤上顯示可複製或插入的結果、使用 `previewChanges()` 比較修改前後的文字，或透過 `showResultPicker()` 從多個候選結果中選擇要套用的內容。
  * 可透過 `getSelection()` 和 `setSelection()` 讀取及調整選取範圍、使用 `insertTextAndSelect()` 插入範本並反白待填文字，以及透過 `replaceInputIfUnchanged()` 避免覆蓋等待回應期間修改的文字。
  * 新增 `getInputInfo()`、`getRuntimeInfo()` 和 `getRemainingTimeMs()`，可查詢輸入來源、執行環境支援的功能及剩餘執行時間。
  * 新增 `console.log()`、`console.info()`、`console.warn()`、`console.error()`、`console.time()` 和 `console.timeEnd()`。測試報告會顯示輸出結果、模擬輸入框的變化及執行耗時，並可分別複製 Console 紀錄與 HTTP 請求明細。
  * `httpFetch()` 和 `httpRequest()` 支援透過 `timeoutMs`、`connectTimeoutMs`、`readTimeoutMs` 和 `responseBodyLimitBytes` 個別設定請求總逾時、連線逾時、讀取逾時及回應大小上限。腳本可捕捉單次請求逾時，在剩餘執行時間內改用備援服務。
  * 支援透過 `params` 和 `json` 傳送查詢參數與 JSON 內容。腳本可根據 HTTP 錯誤代碼、請求耗時 `durationMs` 及建議重試等待時間 `retryAfterMs` 處理請求失敗與流量限制。
  * **腳本範本**從 14 個增加至 26 個，包含「智慧回覆」、「文字格式轉換」及「HTTP 逾時與備援請求」。可直接使用範例輸入試跑，或選擇群組後新增為獨立動作。
  * **Host API 參考**將 50 個項目整理為 10 大分類。兩個頁面皆支援搜尋、顯示各分類的項目數量，並可在 API 用法與相關範本之間雙向跳轉。

### 🐛 修復

* **Gboard:** 修復在 Galaxy S25 Ultra 等裝置上開啟**自訂符號**、**常用片段與腳本**或 JavaScript 面板時，底部可能露出原生鍵盤最後一排按鍵的問題。
  * 停靠面板會隨鍵盤及導覽列的高度變化調整上下緣，完整覆蓋鍵盤本體，並保留系統導覽按鈕的操作空間。
  * 修復鍵盤隱藏或移除時，面板可能擴張至整個輸入區或攔截觸控的問題。
* **Gboard:** 修復腳本等待使用者選擇或確認後，延遲回傳的結果可能取代新面板，或覆蓋較新的腳本儲存資料的問題。
* **Gboard:** 修復查詢參數值以 `?` 結尾時，新增參數可能與原值連在一起的問題。`PATCH` 請求在伺服器先送出暫時回應時，也能正確讀取最終回應。
* **Gboard:** 修復 Gboard **懸浮鍵盤**模式下的相容性問題。([#327](https://github.com/jasonwu1994/Gboard-patches/issues/327))
  * **常用片段與腳本**及**自訂符號**面板現在會直接顯示在懸浮鍵盤內，修復面板出現在螢幕頂端的問題。
  * 兩個面板皆會隨著懸浮鍵盤移動及調整大小，並保留下方拖曳握把的操作空間。
  * 修復點擊面板項目時可能無法輸入文字、觸控穿透至下方應用程式，或已釘選的面板意外關閉的問題。
  * **簡易計算機**現在會跟隨懸浮鍵盤的推薦列，並依照可用寬度自動調整版面。當空間不足以完整顯示計算結果時，會暫時隱藏推薦列。
  * 修復計算機推薦列的按鈕間隙透出下方工具列圖示，以及誤觸下方按鈕的問題。
  * **第二排工具列**現在會在懸浮與停靠鍵盤模式之間切換時自動重新定位，並保留原先設定的工具列位置。
  * 改善面板清理機制，避免切換鍵盤模式時殘留舊面板或攔截觸控操作。
* **Gboard:** 修復使用 Gboard 伺服器後端時，開啟 **AI 撰寫工具**便立即顯示「目前無法使用這個工具，請稍後再試」的問題。([#336](https://github.com/jasonwu1994/Gboard-patches/issues/336))

</details>

CLI: MorpheApp/morphe-cli/morphe-desktop-2.9.0-all.jar  
Patches: jordanwoodson/lurk-morphe-patches/patches-1.31.1.mpp  
[Changelog](https://github.com/jordanwoodson/lurk-morphe-patches/releases/tag/v1.31.1)

<details><summary>Patches release notes (v1.31.1)</summary>

## [1.31.1](https://github.com/jordanwoodson/lurk-morphe-patches/compare/v1.31.0...v1.31.1) (2026-12-23)

### Kick

#### 🐛 Bug Fixes

* open links to channels whose name repeats a character ([9a4c90a](https://github.com/jordanwoodson/lurk-morphe-patches/commit/9a4c90a07d2da678914eabf92ea82cb8c49337ba))

</details>

Patches: MorpheApp/morphe-patches/patches-2.8.0.mpp  
[Changelog](https://github.com/MorpheApp/morphe-patches/releases/tag/v2.8.0)

<details><summary>Patches release notes (v2.8.0)</summary>

## [2.8.0](https://github.com/MorpheApp/morphe-patches/compare/v2.7.0...v2.8.0) (2026-12-25)

### ✨ New Features

* **GmsCore support:** Use Morphe MicroG 8.0 with package name `app.morphe.android.gms` ([#6876](https://github.com/MorpheApp/morphe-patches/issues/6876)) ([47f83cc](https://github.com/MorpheApp/morphe-patches/commit/47f83cc11a2c705e865eeef4ee561a03b3c2a1e1))
* **Reddit - Customize post layout:** Add option to hide the menu button of posts in the feeds ([#6900](https://github.com/MorpheApp/morphe-patches/issues/6900)) ([9a6a3dd](https://github.com/MorpheApp/morphe-patches/commit/9a6a3dd65e47f651273faa0d5397c33f3ad0e8a7))
* **Reddit - Download location:** Add a {title} token for the title of the post ([#6942](https://github.com/MorpheApp/morphe-patches/issues/6942)) ([19dc73e](https://github.com/MorpheApp/morphe-patches/commit/19dc73e4c884110db58c7e9665c5352f0939567f))
* **Reddit:** Add `Hide pinned posts` patch ([#6804](https://github.com/MorpheApp/morphe-patches/issues/6804)) ([3c6979d](https://github.com/MorpheApp/morphe-patches/commit/3c6979d7643a71952322fc0b0c2d8c2f27ee1155))
* **Reddit:** Add `Hide search bar logo` patch ([#6935](https://github.com/MorpheApp/morphe-patches/issues/6935)) ([28d71b1](https://github.com/MorpheApp/morphe-patches/commit/28d71b1e60618c31df500bcf5a1d8b792e39d772))
* **Reddit:** Add `Recently visited community limit` patch ([#6808](https://github.com/MorpheApp/morphe-patches/issues/6808)) ([079d94b](https://github.com/MorpheApp/morphe-patches/commit/079d94b7f294e387a347dd67f0241d8c8f5d5528))
* **YouTube - Ambient mode:** Add Watch page ambient colors ([#6834](https://github.com/MorpheApp/morphe-patches/issues/6834)) ([9ad976e](https://github.com/MorpheApp/morphe-patches/commit/9ad976e05f842c42dd79ee2422ddac7fea6085d5))
* **YouTube - Captions:** Hide captions while dragging down in fullscreen ([#6901](https://github.com/MorpheApp/morphe-patches/issues/6901)) ([67d9495](https://github.com/MorpheApp/morphe-patches/commit/67d94955a2603814ec1301fcb74df605ac2ce948))
* **YouTube - Disable double tap actions:** Add option to disable the double-tap seek pill ([203aaa6](https://github.com/MorpheApp/morphe-patches/commit/203aaa6880855111fa174d533d6cbe7dca014289))
* **YouTube - Force animations:** Move the seekbar progress of the Shorts player continuously ([206bdae](https://github.com/MorpheApp/morphe-patches/commit/206bdae575959d4640a3463b8966adc37fd641db))
* **YouTube - Glass player control buttons:** Add an option to hide the light edge ([#6952](https://github.com/MorpheApp/morphe-patches/issues/6952)) ([2b0f63e](https://github.com/MorpheApp/morphe-patches/commit/2b0f63e6c593db449445f87df214c9876e537e81))
* **YouTube - Hide layout components:** Show full video titles in feeds ([#6807](https://github.com/MorpheApp/morphe-patches/issues/6807)) ([2b6bb13](https://github.com/MorpheApp/morphe-patches/commit/2b6bb13585c6e7a9ae9b91e6b87ebc093388cc7a))
* **YouTube - Hide video action buttons:** Add an option to hide the like count ([#6955](https://github.com/MorpheApp/morphe-patches/issues/6955)) ([6583b1b](https://github.com/MorpheApp/morphe-patches/commit/6583b1b8da3ce541a9c7ead812cb1053a6de0358))
* **YouTube - Liquid glass:** Add an option to draw the player and miniplayer buttons as liquid glass in place of the blur ([3747ba0](https://github.com/MorpheApp/morphe-patches/commit/3747ba0de56d0167b7451e8d890c3352f1a3ed8f))
* **YouTube - Navigation bar:** Add an option to move You to the toolbar ([#6906](https://github.com/MorpheApp/morphe-patches/issues/6906)) ([86a470b](https://github.com/MorpheApp/morphe-patches/commit/86a470b8bec2d4e225cd1bd0a94fbd89f7774ef9))
* **YouTube - Playlist improvements:** Add option to keep the position of the playlist panel when a video is tapped ([#6822](https://github.com/MorpheApp/morphe-patches/issues/6822)) ([868dc71](https://github.com/MorpheApp/morphe-patches/commit/868dc71ddb52f64f102be0087cbe734436272d25))
* **YouTube - Video bookmarks:** Delete all bookmarks of a video with a tap and hold ([#6941](https://github.com/MorpheApp/morphe-patches/issues/6941)) ([b797e5c](https://github.com/MorpheApp/morphe-patches/commit/b797e5ce3eec6c5ae142f08b84c7a6ad8bec6822))
* **YouTube / YouTube Music - Spoof video streams:** Add "Morphe MicroG stream spoofing" ([#7017](https://github.com/MorpheApp/morphe-patches/issues/7017)) ([b897132](https://github.com/MorpheApp/morphe-patches/commit/b897132f7299056e562aa581f3b7486edf534f3d))
* **YouTube / YT Music - Discord Rich Presence:** Show animated discord presence status images ([#7060](https://github.com/MorpheApp/morphe-patches/issues/7060)) ([2df93d1](https://github.com/MorpheApp/morphe-patches/commit/2df93d102ea7df55bd20cdfeedf62df41f4477f0))
* **YouTube Music - Ask Music:** Add SoundFxEngine, Beat Blast, independent 8D spatial layer & AskMusic integration ([#6697](https://github.com/MorpheApp/morphe-patches/issues/6697)) ([b2e8b4f](https://github.com/MorpheApp/morphe-patches/commit/b2e8b4f52a980b8a1df97b1e1bb49202eda6e53d))
* **YouTube Music - SponsorBlock:** Tap the skip notification to undo the skip ([#6991](https://github.com/MorpheApp/morphe-patches/issues/6991)) ([739d663](https://github.com/MorpheApp/morphe-patches/commit/739d663d4b28c77b3efecfe29a804fa3abb1518f))
* **YouTube:** Add `Restore old YouTube font` patch ([#6855](https://github.com/MorpheApp/morphe-patches/issues/6855)) ([a51a655](https://github.com/MorpheApp/morphe-patches/commit/a51a655cefee2c051b8825bbbee87fd28f0a3e12))
* **YouTube:** Add Liquid glass navigation bar, Shorts seekbar position, and Shorts custom liked heart ([#6768](https://github.com/MorpheApp/morphe-patches/issues/6768)) ([3b1fc40](https://github.com/MorpheApp/morphe-patches/commit/3b1fc40f1385ec413aad73e05fca32871f027e19))

### 🐛 Bug Fixes

* Do not crash on Android 10 if a screen reader reads a sortable list ([72cb536](https://github.com/MorpheApp/morphe-patches/commit/72cb5366643b6086ab16da36c1d02af0c2020bf8))
* Do not show binary PetitLyrics line timings as lyrics text ([256b3bc](https://github.com/MorpheApp/morphe-patches/commit/256b3bcffd14f28b116e52d3a66f15bae5de51a0))
* **GmsCore support:** No notifications after MicroG is reinstalled ([#7036](https://github.com/MorpheApp/morphe-patches/issues/7036)) ([6fd4abb](https://github.com/MorpheApp/morphe-patches/commit/6fd4abbc831c3996e9886b6f9cd7b8ba81e2c7cb))
* Hide both filter bars of the related videos ([51d2534](https://github.com/MorpheApp/morphe-patches/commit/51d2534ef921f74349844d499a7add3f579365fe))
* Keep the romanization of a TTML song after a line without one ([a475532](https://github.com/MorpheApp/morphe-patches/commit/a4755323ebf1e9129b9e04d18c40e3abdde470f6))
* **MicroG support:** Rename "GmsCore support" patch to "MicroG support" ([4a2f95e](https://github.com/MorpheApp/morphe-patches/commit/4a2f95e7a5f78b28618a4bfe48d19ead4f34ee63))
* Remove all formatting of bold and italic post text in the Reddit feed ([d8dae8d](https://github.com/MorpheApp/morphe-patches/commit/d8dae8d2f6fc533820fc8fc4cac718ec7ddd5e42))
* Show Jam failures that have no message ([d79404c](https://github.com/MorpheApp/morphe-patches/commit/d79404c3a1cd2e3cf2d2252bb2b5c5d8b80dbbc0))
* **Spoof video streams:** Videos take 12 seconds to load with the web clients when Google blocks the page for unusual traffic ([0009d17](https://github.com/MorpheApp/morphe-patches/commit/0009d17c30ddf342478fda47465e891c36b374ea))
* **Theme:** Some icons, tabs and texts keep the color of the app with a custom text color ([d7f9032](https://github.com/MorpheApp/morphe-patches/commit/d7f90320991e60640159b94dadb05ec3cc555b41))
* **YouTube - AI channel filter:** Channel cannot be submitted if YouTube sends no details of the video ([#6177](https://github.com/MorpheApp/morphe-patches/issues/6177)) ([6e89bc0](https://github.com/MorpheApp/morphe-patches/commit/6e89bc0ea27c548a04cad0b958afe5953a9ca9c4))
* **YouTube - Ambient mode:** "Shorts ambient mode" does not work with videos that are not as high as the screen ([#6930](https://github.com/MorpheApp/morphe-patches/issues/6930)) ([09a45e8](https://github.com/MorpheApp/morphe-patches/commit/09a45e8b83c8fc98d7ff3c5427108b6da06e9872))
* **YouTube - Ambient mode:** Comment box does not follow the light after the comments of a feed card are opened ([5546a2b](https://github.com/MorpheApp/morphe-patches/commit/5546a2b9eaaf18292721d8a0b44ee3b87456faaf))
* **YouTube - Captions:** Captions turn on for every video after updating ([#6913](https://github.com/MorpheApp/morphe-patches/issues/6913)) ([b7275c0](https://github.com/MorpheApp/morphe-patches/commit/b7275c0c822e700ec2d1b3a9557685a376a1a201))
* **YouTube - Captions:** Prefer uploaded regional captions over auto-generated captions ([#7064](https://github.com/MorpheApp/morphe-patches/issues/7064)) ([8e2f73a](https://github.com/MorpheApp/morphe-patches/commit/8e2f73aa4b49d54a58785a8e906fc1045161c2f9))
* **YouTube - Change start page:** The navigation button of the start page does nothing while Home is open, the first time the app is opened ([518efb7](https://github.com/MorpheApp/morphe-patches/commit/518efb79d45ef6445f85a9b77e4eb7882c5cadec))
* **YouTube - Copy text:** Auto-translated video titles and Shorts titles are not copied with RenderNext ([e51c12e](https://github.com/MorpheApp/morphe-patches/commit/e51c12e7a62c773fed7625c78125d39d69d75601))
* **YouTube - Copy text:** Tapping a Short drawn with RenderNext opens the "Select text" dialog or copies a comment ([#6880](https://github.com/MorpheApp/morphe-patches/issues/6880)) ([7dfb251](https://github.com/MorpheApp/morphe-patches/commit/7dfb25164e4848b52268ec2f6d9586f243127caf))
* **YouTube - Custom filter:** Components inside elements drawn with RenderNext are not hidden ([#4367](https://github.com/MorpheApp/morphe-patches/issues/4367)) ([1a39283](https://github.com/MorpheApp/morphe-patches/commit/1a39283c014f708050c120d7abc0cef79cfcd323))
* **YouTube - DeArrow:** Localized thumbnails are not replaced ([fdc4fee](https://github.com/MorpheApp/morphe-patches/commit/fdc4fee7a3c822eec361c321151f14bb2acb8809))
* **YouTube - Disable auto feed refresh:** Comments of posts do not open after going back to Home ([#6713](https://github.com/MorpheApp/morphe-patches/issues/6713)) ([460d57e](https://github.com/MorpheApp/morphe-patches/commit/460d57ea2813055320e0cedea47e543a547be432))
* **YouTube - Disable auto feed refresh:** Feed autoplay starts above the Shorts player when returning to the app ([92d0ee1](https://github.com/MorpheApp/morphe-patches/commit/92d0ee148eac7cb8ef52decf2639d429869acf16))
* **YouTube - Disable auto feed refresh:** The subscribed channels stay in the toolbar of the other tabs ([#6424](https://github.com/MorpheApp/morphe-patches/issues/6424)) ([6479932](https://github.com/MorpheApp/morphe-patches/commit/6479932f8405d833baf1e77fe1158ff25da2cce0))
* **YouTube - Downloads:** Download button of a video offers only up to 1080p, also with "Force 4K download availability" ([#6966](https://github.com/MorpheApp/morphe-patches/issues/6966)) ([cef3381](https://github.com/MorpheApp/morphe-patches/commit/cef3381c9c12d29636528775264f7c694a49f661))
* **YouTube - Downloads:** Playlist download shows the Premium upsell or only some qualities ([#6563](https://github.com/MorpheApp/morphe-patches/issues/6563)) ([02a50c8](https://github.com/MorpheApp/morphe-patches/commit/02a50c8a9a793f5503e2f9e48d7204b7369bf92a))
* **YouTube - Downloads:** Videos added to a downloaded playlist are never downloaded and stay on "Waiting to download" ([#6923](https://github.com/MorpheApp/morphe-patches/issues/6923)) ([7f6ef12](https://github.com/MorpheApp/morphe-patches/commit/7f6ef12acb6b582a5b8c5ea92c60154d62d1a947))
* **YouTube - Downloads:** Videos added to a saved playlist are not downloaded when the playlist is downloaded again ([#6563](https://github.com/MorpheApp/morphe-patches/issues/6563)) ([9aa7d22](https://github.com/MorpheApp/morphe-patches/commit/9aa7d22ee59a34a0396166b94d3eeb6a18448f29))
* **YouTube - Downloads:** Videos added to a saved playlist outside the app are not downloaded ([#6923](https://github.com/MorpheApp/morphe-patches/issues/6923)) ([390de2d](https://github.com/MorpheApp/morphe-patches/commit/390de2d82d19b76d176a37c2a6869fb8248383f8))
* **YouTube - Feed card layout:** Avatar glow of the cards looks like a stretched avatar ([#6886](https://github.com/MorpheApp/morphe-patches/issues/6886)) ([041a29c](https://github.com/MorpheApp/morphe-patches/commit/041a29ca2bdced84057c621573a78eae4fad94c7))
* **YouTube - Feed card layout:** Shapes of the avatar can be seen in the avatar glow of the cards ([#6886](https://github.com/MorpheApp/morphe-patches/issues/6886)) ([3003d6c](https://github.com/MorpheApp/morphe-patches/commit/3003d6ceb4f56281bad9a821c3446b3ad1cf70e5))
* **YouTube - Feed view count, Return YouTube Dislike:** Shorts of channels do not show the badges with RenderNext ([66dc588](https://github.com/MorpheApp/morphe-patches/commit/66dc5880f8437b8ba05ebd265060865e48498fb1))
* **YouTube - Feed view count:** Shorts of the Subscriptions tab and of channels do not show their view count ([82d826e](https://github.com/MorpheApp/morphe-patches/commit/82d826e84a71987633318cb330df7e097055d7b9))
* **YouTube - Feed view count:** View count is not shown in landscape if the screen has insets at its sides ([#6820](https://github.com/MorpheApp/morphe-patches/issues/6820)) ([7a7ad75](https://github.com/MorpheApp/morphe-patches/commit/7a7ad753b9d3d19fb233c1ce9a84af2cad03246d))
* **YouTube - Feed:** Video menus and badges use the wrong video or none for videos with a localized thumbnail ([a6970bd](https://github.com/MorpheApp/morphe-patches/commit/a6970bdb47bdcd1bb596c3f2aaf591a7a4685085))
* **YouTube - Force RenderNext:** Ask panel suggestions are sent when tapped ([#6889](https://github.com/MorpheApp/morphe-patches/issues/6889)) ([437bed6](https://github.com/MorpheApp/morphe-patches/commit/437bed65aeaf7ef91bd5d9466f646ed1d4465b30))
* **YouTube - Force RenderNext:** Channel header is missing if a channel link opens the app ([#6999](https://github.com/MorpheApp/morphe-patches/issues/6999)) ([0fd6488](https://github.com/MorpheApp/morphe-patches/commit/0fd64883df85c8b62e81611fde1262f5139cd060))
* **YouTube - Glass player controls:** Buttons have no glass or only a part of it in fullscreen if the video is zoomed ([#6968](https://github.com/MorpheApp/morphe-patches/issues/6968)) ([a0ce48d](https://github.com/MorpheApp/morphe-patches/commit/a0ce48dd049fef1522d7435f902616ddf858631c))
* **YouTube - Glass player controls:** Glass looks different each time the controls show on HyperOS ([#6850](https://github.com/MorpheApp/morphe-patches/issues/6850)) ([b36e436](https://github.com/MorpheApp/morphe-patches/commit/b36e43656377e8c9c33f97e466c38ac5e601ec7a))
* **YouTube - Glass player controls:** Mute button of YouTube has no glass and ignores the background settings ([#6882](https://github.com/MorpheApp/morphe-patches/issues/6882)) ([9092304](https://github.com/MorpheApp/morphe-patches/commit/90923045fb0cb16f81c3a1bd973591112c347bdd))
* **YouTube - Glass player controls:** Swipe controls overlay has no glass ([#7014](https://github.com/MorpheApp/morphe-patches/issues/7014)) ([bd60de1](https://github.com/MorpheApp/morphe-patches/commit/bd60de1694a4ac0ee7410b0a8c682e6884bd0b48))
* **YouTube - Glass thumbnail badges:** Badges are black over a video that plays in the feed if the video of the card is not known ([#7026](https://github.com/MorpheApp/morphe-patches/issues/7026)) ([a88e087](https://github.com/MorpheApp/morphe-patches/commit/a88e0878e5795b50b6203d8a41c24b536b5ec6f9))
* **YouTube - Glass thumbnail badges:** Badges are black over a video that plays in the feed if the window blur is turned off ([#7026](https://github.com/MorpheApp/morphe-patches/issues/7026)) ([2d3fbda](https://github.com/MorpheApp/morphe-patches/commit/2d3fbda5ab80da4289985b2bcc634120b0c35027))
* **YouTube - Glass thumbnail badges:** Badges of Shorts are black if the gradient over the thumbnail is found first ([#7003](https://github.com/MorpheApp/morphe-patches/issues/7003)) ([27ee40c](https://github.com/MorpheApp/morphe-patches/commit/27ee40c599ee4b776d3721e15346f0a7a9a86f6b))
* **YouTube - Glass thumbnail badges:** Badges of Shorts are black while the Short does not play ([#7003](https://github.com/MorpheApp/morphe-patches/issues/7003)) ([4b0f58e](https://github.com/MorpheApp/morphe-patches/commit/4b0f58e751e284a8f309c87767479a442f8d63e2))
* **YouTube - Glass thumbnail badges:** Badges of the Shorts in the search results are black ([#7003](https://github.com/MorpheApp/morphe-patches/issues/7003)) ([609337b](https://github.com/MorpheApp/morphe-patches/commit/609337ba54f7391e5d6872a108c21b825021a73f))
* **YouTube - Glass thumbnail badges:** Corners of joined badges are wrong over videos and with liquid glass ([b605a58](https://github.com/MorpheApp/morphe-patches/commit/b605a589f26f71b7520b4db80e9a4ff944319212))
* **YouTube - Glass thumbnail badges:** Duration badges are not glass in horizontal lists until the list is scrolled back ([#7003](https://github.com/MorpheApp/morphe-patches/issues/7003)) ([70d5233](https://github.com/MorpheApp/morphe-patches/commit/70d523350fe74e043c9c36178fcbf5fb8abd9b01))
* **YouTube - Glass thumbnail badges:** Glass does not cover the badge of music videos with a short duration ([#6603](https://github.com/MorpheApp/morphe-patches/issues/6603)) ([0767589](https://github.com/MorpheApp/morphe-patches/commit/0767589eec6063bc27b44f5b3c57b70fe05cda30))
* **YouTube - Glass thumbnail badges:** Liquid glass cannot be seen as it is drawn together with the blur ([58449e0](https://github.com/MorpheApp/morphe-patches/commit/58449e005d5fbfbe999d2e6bb900cabf5eef38b6))
* **YouTube - Glass thumbnail badges:** Music note or glass of the duration badge is lost in horizontal lists ([#7003](https://github.com/MorpheApp/morphe-patches/issues/7003)) ([991c440](https://github.com/MorpheApp/morphe-patches/commit/991c440f43fc7cc5dc3b5a8a29a44dc40dc9bca1))
* **YouTube - Glass thumbnail badges:** Time left of music videos is cut off ([#7003](https://github.com/MorpheApp/morphe-patches/issues/7003)) ([77f0a93](https://github.com/MorpheApp/morphe-patches/commit/77f0a9331bb20cc4f65652e54665529ae03310f2))
* **YouTube - Glass thumbnail badges:** Time of the duration badge does not change and badges are empty while a video plays in the feed ([#6994](https://github.com/MorpheApp/morphe-patches/issues/6994)) ([577f2c9](https://github.com/MorpheApp/morphe-patches/commit/577f2c9ca34c5b8203367d901ae77ab767774937))
* **YouTube - Glass thumbnail badges:** Use the same detection for the blur and the liquid glass, and log why a badge is not glass ([#7003](https://github.com/MorpheApp/morphe-patches/issues/7003)) ([#7026](https://github.com/MorpheApp/morphe-patches/issues/7026)) ([de36b15](https://github.com/MorpheApp/morphe-patches/commit/de36b15f30d2a2bf32a2ffedec8c11b23bd41ef5))
* **YouTube - Hide layout components:** "Hide community posts" of the home feed also hides the posts of other pages, and the setting of channels hides the Posts tab ([#7053](https://github.com/MorpheApp/morphe-patches/issues/7053)) ([c4928a8](https://github.com/MorpheApp/morphe-patches/commit/c4928a87c7e2cb3b1de9cf446aa46dfd9b13c660))
* **YouTube - Hide layout components:** "Hide links preview" does not hide the links of a channel with RenderNext ([#7001](https://github.com/MorpheApp/morphe-patches/issues/7001)) ([1da4fb3](https://github.com/MorpheApp/morphe-patches/commit/1da4fb3a5fd00a5d0456dcd949f439e45fcf3233))
* **YouTube - Hide layout components:** "Hide Posts menu" does not hide the Posts item in the More tab of Home ([58212c7](https://github.com/MorpheApp/morphe-patches/commit/58212c781096d01a04d0464c6f7a33fbe2d71402))
* **YouTube - Hide layout components:** "Hide preview comment" does not hide the preview comment for some accounts ([#6911](https://github.com/MorpheApp/morphe-patches/issues/6911)) ([b441993](https://github.com/MorpheApp/morphe-patches/commit/b441993c9027e194335c92b5a210b311dedf3d45))
* **YouTube - Hide layout components:** "Hide video labels" does not hide the "Earns commission" label below the videos ([#6933](https://github.com/MorpheApp/morphe-patches/issues/6933)) ([ce08380](https://github.com/MorpheApp/morphe-patches/commit/ce0838023cfc1bb03fe784a5fd3511b45c5cedfb))
* **YouTube - Hide layout components:** "Hide video labels" does not hide the "Hyped" label in playlists, channels and the watch history ([#6792](https://github.com/MorpheApp/morphe-patches/issues/6792)) ([0ff7c5d](https://github.com/MorpheApp/morphe-patches/commit/0ff7c5d45d5f2d3467f08d8f30f2587b8d7d6590))
* **YouTube - Hide layout components:** "Hide view count" does not hide the view count below the video title and in the description ([#6833](https://github.com/MorpheApp/morphe-patches/issues/6833)) ([65896ce](https://github.com/MorpheApp/morphe-patches/commit/65896ce0d4261a1b496b14febd8dfc3e092e9ac9))
* **YouTube - Hide layout components:** Feed flyout menu filter also hides the buttons of the toolbar, such as "Settings" and "Search" ([#6965](https://github.com/MorpheApp/morphe-patches/issues/6965)) ([ff402fb](https://github.com/MorpheApp/morphe-patches/commit/ff402fb774c2ad11f5de132100c72fd5d94b136a))
* **YouTube - Hide layout components:** Feed flyout menu filter does not hide the shuffle and report items of the playlist menu ([#6802](https://github.com/MorpheApp/morphe-patches/issues/6802)) ([befed48](https://github.com/MorpheApp/morphe-patches/commit/befed48f9f7031598904a5d20ebceb6878ca48fe))
* **YouTube - Hide Shorts components:** "Hide header" does not hide the toolbar shown over the Shorts player ([#6767](https://github.com/MorpheApp/morphe-patches/issues/6767)) ([4d0f0b3](https://github.com/MorpheApp/morphe-patches/commit/4d0f0b37ae54679701ef8f788bbab95b6149f8a4))
* **YouTube - Hide Shorts components:** Buttons and labels are not hidden if the account draws the Shorts overlay with RenderNext ([8262470](https://github.com/MorpheApp/morphe-patches/commit/826247027b38555081362f482c1c3f3109747024))
* **YouTube - Hide Shorts components:** Double tap on the sound of a Short opens the page of the sound instead of liking ([#5641](https://github.com/MorpheApp/morphe-patches/issues/5641)) ([8b69b98](https://github.com/MorpheApp/morphe-patches/commit/8b69b98024ebec99b841394e5dc9918dfde0e349))
* **YouTube - Hide Shorts components:** Hide the components of the Shorts overlay drawn with RenderNext instead of turning RenderNext off ([6f31a16](https://github.com/MorpheApp/morphe-patches/commit/6f31a167fd3a9c0e4a9d129f41c91f2621810aed))
* **YouTube - Hide Shorts components:** Join button, product stickers, info panels and paid promotion labels are not hidden with RenderNext ([#6936](https://github.com/MorpheApp/morphe-patches/issues/6936)) ([fb15197](https://github.com/MorpheApp/morphe-patches/commit/fb151977e4544eb14f82e73e9070056cca04734a))
* **YouTube - Hide Shorts components:** Sound label of trending sounds is not hidden ([b094f31](https://github.com/MorpheApp/morphe-patches/commit/b094f31225917b9aebb3b32208efe510b068bb35))
* **YouTube - Hide status bar:** Empty band above the navigation bar in Shorts and the feed for some accounts ([#6712](https://github.com/MorpheApp/morphe-patches/issues/6712)) ([bfe4866](https://github.com/MorpheApp/morphe-patches/commit/bfe4866de126a2686514cd39f6c303040861b4ba))
* **YouTube - Hide status bar:** Page headers show above the top bar on devices with a display cutout ([#6766](https://github.com/MorpheApp/morphe-patches/issues/6766)) ([aa38490](https://github.com/MorpheApp/morphe-patches/commit/aa38490d600d02aacfa7a62db7874ccf23551d2a))
* **YouTube - Interface ambient colors:** Color change of one bar also changes the other bars ([7801832](https://github.com/MorpheApp/morphe-patches/commit/7801832eb21df7b0db11d40ee601a2eab4bcc4a9))
* **YouTube - Interface ambient colors:** Error toast is shown if the page is sampled while the app opens or closes ([f988d08](https://github.com/MorpheApp/morphe-patches/commit/f988d08fc7a7435bf62d0610427d5a3b6c98462f))
* **YouTube - Interface ambient colors:** Feed cards with the avatar glow do not stand out from the page with the light theme ([#6886](https://github.com/MorpheApp/morphe-patches/issues/6886)) ([52dd236](https://github.com/MorpheApp/morphe-patches/commit/52dd236b59c13f34c92a50990d7846a817021815))
* **YouTube - Interface ambient colors:** Feed cards without the avatar glow do not stand out from the page with the light theme ([#6886](https://github.com/MorpheApp/morphe-patches/issues/6886)) ([d1a6577](https://github.com/MorpheApp/morphe-patches/commit/d1a6577e94f9d8426216c1de9d5801b79c7538fe))
* **YouTube - Interface ambient colors:** Filter bar is not lit if its color is not the color of the page ([#6886](https://github.com/MorpheApp/morphe-patches/issues/6886)) ([3b3e216](https://github.com/MorpheApp/morphe-patches/commit/3b3e2163a066e45ec24fcdeeeceaf7c51fc83394))
* **YouTube - Interface ambient colors:** Gray text is hard to read over a bright light on a dark page ([aad885d](https://github.com/MorpheApp/morphe-patches/commit/aad885dc6d328dcb4b15963e5aaa228ad45d781e))
* **YouTube - Interface ambient colors:** Keep feed bars tinted on light gray pages ([#6680](https://github.com/MorpheApp/morphe-patches/issues/6680)) ([39c55da](https://github.com/MorpheApp/morphe-patches/commit/39c55daab46bff5d8e6b9f88d34c221c93c0e188))
* **YouTube - Interface ambient colors:** Pages opened with the Watch later, Downloads and History navigation buttons do not have the colors ([#6953](https://github.com/MorpheApp/morphe-patches/issues/6953)) ([0e0c785](https://github.com/MorpheApp/morphe-patches/commit/0e0c78501a35e645714203de91476fdc0bcce4e7))
* **YouTube - Interface ambient colors:** Playlist header is hidden, so its white text and buttons are not readable with the light theme ([#6824](https://github.com/MorpheApp/morphe-patches/issues/6824)) ([3bc7e2e](https://github.com/MorpheApp/morphe-patches/commit/3bc7e2edcd12cd6fe6649a3a359daee1add49d46))
* **YouTube - Interface ambient colors:** Top bar and status bar icons of some channels are white over the light glow ([0d9ec9c](https://github.com/MorpheApp/morphe-patches/commit/0d9ec9c7f641d92a2ea2b748acdf863f3ffb317c))
* **YouTube - Keyword content filter:** Hidden Shorts leave empty cells in the grids of the Home and Subscriptions tabs with RenderNext ([13b475c](https://github.com/MorpheApp/morphe-patches/commit/13b475c3cc9112009335a1fc3fb89907c9728761))
* **YouTube - Keyword content filter:** Hidden videos with a localized or webp thumbnail are not counted in the statistics ([d6a2f64](https://github.com/MorpheApp/morphe-patches/commit/d6a2f64f8cf10574de38cbf4647bbffb476f21b3))
* **YouTube - Liquid glass:** App crashes when a player or miniplayer button is pressed ([d0756fc](https://github.com/MorpheApp/morphe-patches/commit/d0756fcd993989c9a6850396e26067d8b87b2399))
* **YouTube - Liquid glass:** Badges of the Shorts of channels are black ([53cbcf3](https://github.com/MorpheApp/morphe-patches/commit/53cbcf3ef38dce4e0ec187e1319dc4d415c69149))
* **YouTube - Liquid glass:** Badges over a video that plays in the feed are only blurred ([#7003](https://github.com/MorpheApp/morphe-patches/issues/7003)) ([c5b1e20](https://github.com/MorpheApp/morphe-patches/commit/c5b1e20bae9d2ed81ff21c6ec55ae7e5332475df))
* **YouTube - Liquid glass:** Dark circles of the miniplayer buttons hide the glass ([83fb978](https://github.com/MorpheApp/morphe-patches/commit/83fb978ac177457afe7117cbb0800e5adab876f4))
* **YouTube - Liquid glass:** Fullscreen player buttons over the edge of the video are partly black ([47e0452](https://github.com/MorpheApp/morphe-patches/commit/47e0452e5ccd08c7fb68cae15024053c3193f3e6))
* **YouTube - Liquid glass:** Miniplayer buttons are drawn as glass if the glass player controls are turned off ([#7026](https://github.com/MorpheApp/morphe-patches/issues/7026)) ([9ad1c90](https://github.com/MorpheApp/morphe-patches/commit/9ad1c903b734c605af6fcd639de8e51c32b76a0f))
* **YouTube - Liquid glass:** Play and pause button of the minimal miniplayer is too large ([#7027](https://github.com/MorpheApp/morphe-patches/issues/7027)) ([e954a35](https://github.com/MorpheApp/morphe-patches/commit/e954a353868b17e27a0254e5499f1951ecca8581))
* **YouTube - Liquid glass:** Player buttons are drawn as glass if the glass player controls are turned off ([#7026](https://github.com/MorpheApp/morphe-patches/issues/7026)) ([188aff0](https://github.com/MorpheApp/morphe-patches/commit/188aff055fa562119a515d493857c19cc365083d))
* **YouTube - Liquid glass:** Text of the badges, the miniplayer and the navigation bar is hard to read over some contents ([b15c5fc](https://github.com/MorpheApp/morphe-patches/commit/b15c5fc3185e6a09b7db7f98de3e008c778a6cd2))
* **YouTube - Liquid glass:** Touching the navigation bar with a second finger presses another button while the lens is dragged ([2618182](https://github.com/MorpheApp/morphe-patches/commit/2618182acd11aa1f8cb506209633f7705124066d))
* **YouTube - Miniplayer:** Default miniplayer pauses when it is dragged off screen with "Pause playback with horizontal drag" turned off ([#6995](https://github.com/MorpheApp/morphe-patches/issues/6995)) ([fc549a7](https://github.com/MorpheApp/morphe-patches/commit/fc549a772fa1204b3633db618c9ccd422de7b096))
* **YouTube - Miniplayer:** Minimal types have no title and buttons if the account uses the second miniplayer controller ([#6873](https://github.com/MorpheApp/morphe-patches/issues/6873)) ([ea42492](https://github.com/MorpheApp/morphe-patches/commit/ea42492f1415a54887cf85d26b966d473e212a88))
* **YouTube - Morphe snackbar:** Snackbar stays at the height of the keyboard of a closed dialog ([fd1bf43](https://github.com/MorpheApp/morphe-patches/commit/fd1bf433b7bff568628701985e0478b543fbce1e))
* **YouTube - Navigation bar:** "Clear search when opened" does not clear the search opened from the search results ([#6777](https://github.com/MorpheApp/morphe-patches/issues/6777)) ([95b0f7a](https://github.com/MorpheApp/morphe-patches/commit/95b0f7abb1507aa67a246deca058ad884aae68cc))
* **YouTube - Navigation bar:** "Hide Chat button" does not hide the button in the Shorts player ([#6936](https://github.com/MorpheApp/morphe-patches/issues/6936)) ([a68a508](https://github.com/MorpheApp/morphe-patches/commit/a68a508c8d39d9380bbc32939fd096a8447b1dac))
* **YouTube - Navigation bar:** "Hide Settings button on account page" does not hide the button ([#6965](https://github.com/MorpheApp/morphe-patches/issues/6965)) ([7abcf9d](https://github.com/MorpheApp/morphe-patches/commit/7abcf9dd55ee9233b81a4c0d12d0d5b1de5ec2de))
* **YouTube - Navigation bar:** Empty band between the Shorts player and the navigation bar if the room for the system navigation buttons is added twice ([#6712](https://github.com/MorpheApp/morphe-patches/issues/6712)) ([bd4a330](https://github.com/MorpheApp/morphe-patches/commit/bd4a330947731f1e019a9eef3272150a53796f8b))
* **YouTube - Navigation bar:** Last video of a playlist is under the glass navigation bar ([#6766](https://github.com/MorpheApp/morphe-patches/issues/6766)) ([d986b52](https://github.com/MorpheApp/morphe-patches/commit/d986b527b495c1e94999ff83334b25df98ec988b))
* **YouTube - Navigation bar:** Navigation bar hidden by scrolling stays hidden after opening or closing a page ([#7037](https://github.com/MorpheApp/morphe-patches/issues/7037)) ([f557323](https://github.com/MorpheApp/morphe-patches/commit/f557323ec6128534eb678c748e1c90a3f09b5fd9))
* **YouTube - Navigation bar:** Navigation bar stays hidden in all pages if the AI search results are closed while they hide it ([#7037](https://github.com/MorpheApp/morphe-patches/issues/7037)) ([c2eaa28](https://github.com/MorpheApp/morphe-patches/commit/c2eaa28afe90f0c8e7edb88c2c9946036d870076))
* **YouTube - Navigation bar:** Navigation bar stays out of the screen after dragging the miniplayer to dismiss it ([#7037](https://github.com/MorpheApp/morphe-patches/issues/7037)) ([566e3a3](https://github.com/MorpheApp/morphe-patches/commit/566e3a3d4351d425f9ae24416680b46708eda1ce))
* **YouTube - Open Shorts in regular player:** Comments are sent with a time of the video, unlike in the Shorts player ([6735f15](https://github.com/MorpheApp/morphe-patches/commit/6735f15b2c7df781a6268522d50f8d25acf775c2))
* **YouTube - Open videos fullscreen:** Shorts and videos that play in the feed also open the fullscreen player ([#6136](https://github.com/MorpheApp/morphe-patches/issues/6136)) ([db17626](https://github.com/MorpheApp/morphe-patches/commit/db17626154b3093f2a11af7684d4b435bb2fe3d0))
* **YouTube - Picture-in-picture button:** Playback controls are not shown if picture-in-picture is turned off in the YouTube settings ([#6934](https://github.com/MorpheApp/morphe-patches/issues/6934)) ([39b2ba1](https://github.com/MorpheApp/morphe-patches/commit/39b2ba110edf0061e28a97469a63e9d2a7f69a2e))
* **YouTube - Playback speed:** Video resumed after closing Shorts plays at the default Shorts speed, and a video opened from a Short at the speed of the previous video ([#7005](https://github.com/MorpheApp/morphe-patches/issues/7005)) ([3eda888](https://github.com/MorpheApp/morphe-patches/commit/3eda888259efcb86a8b034784c108d760b2770d4))
* **YouTube - Player overlay buttons:** Chapter title is hidden or too short if YouTube shows its own mute button ([#6869](https://github.com/MorpheApp/morphe-patches/issues/6869)) ([0d7809c](https://github.com/MorpheApp/morphe-patches/commit/0d7809cc14dc45d75fda987b9961ba8245863536))
* **YouTube - Restore old video action bar:** Title of the description uses the old font with the classic layouts ([#6979](https://github.com/MorpheApp/morphe-patches/issues/6979)) ([23c2e71](https://github.com/MorpheApp/morphe-patches/commit/23c2e71f04b26ae8be32478caac46b6bb5d0c5c7))
* **YouTube - Restore old video action bar:** Title of the player in fullscreen uses the old font with the classic layouts ([#7034](https://github.com/MorpheApp/morphe-patches/issues/7034)) ([8911754](https://github.com/MorpheApp/morphe-patches/commit/891175445a640f4aa37ec31f49353bfed9321847))
* **YouTube - Restore old video action bar:** Video title uses the old font with the classic layouts ([#6979](https://github.com/MorpheApp/morphe-patches/issues/6979)) ([f0c432f](https://github.com/MorpheApp/morphe-patches/commit/f0c432f5cbba62f636122f66fb60e36a0efed0b3))
* **YouTube - Restore original titles:** Downloads in the You tab shows the title of the last downloaded video ([#6923](https://github.com/MorpheApp/morphe-patches/issues/6923)) ([3f2188b](https://github.com/MorpheApp/morphe-patches/commit/3f2188b3c8fd1e509df381f612bdc0bd1604aee5))
* **YouTube - Restore original titles:** Feed cards show the translated title instead of the loading title, and it is not replaced if no request returns the same translation ([#6950](https://github.com/MorpheApp/morphe-patches/issues/6950)) ([7754e68](https://github.com/MorpheApp/morphe-patches/commit/7754e68731717968da798e0423d41190dbee9cd1))
* **YouTube - Restore original titles:** Large empty space below the Shorts if the list creates their cells again ([#6878](https://github.com/MorpheApp/morphe-patches/issues/6878)) ([9a753da](https://github.com/MorpheApp/morphe-patches/commit/9a753daa37326c2d701955200301b22c61cef991))
* **YouTube - Restore original titles:** Large empty space below the Shorts of the Subscriptions tab with RenderNext ([#6878](https://github.com/MorpheApp/morphe-patches/issues/6878)) ([6cb809c](https://github.com/MorpheApp/morphe-patches/commit/6cb809c4bbcf33935723e1e200ce90cc99905d39))
* **YouTube - Restore original titles:** Title of a Short that links to another video stays translated in the Shorts player ([#6950](https://github.com/MorpheApp/morphe-patches/issues/6950)) ([c601cf0](https://github.com/MorpheApp/morphe-patches/commit/c601cf0dfbf85c4b6a98c2d196be133dbcc63bc2))
* **YouTube - Restore original titles:** Titles of some shelves, of localized thumbnails, and of videos that failed to fetch stay translated ([#6950](https://github.com/MorpheApp/morphe-patches/issues/6950)) ([ba443e5](https://github.com/MorpheApp/morphe-patches/commit/ba443e59e5921afc1117e0d95d94fbef88d27a07))
* **YouTube - Restore original titles:** Titles stay translated in the RenderNext elements of a newer A/B test, and in Shorts that only the search finds ([#6950](https://github.com/MorpheApp/morphe-patches/issues/6950)) ([e967161](https://github.com/MorpheApp/morphe-patches/commit/e9671614ab83464a1013b964bf8772d1c1f1e68f))
* **YouTube - Return YouTube Dislike:** Dislikes are not shown with RenderNext if "Hide like count" is on ([#7007](https://github.com/MorpheApp/morphe-patches/issues/7007)) ([6e14c23](https://github.com/MorpheApp/morphe-patches/commit/6e14c2343c7174b124ca4180184248151440aa84))
* **YouTube - Return YouTube Dislike:** Like count is shown twice with RenderNext and the classic player layout ([343208f](https://github.com/MorpheApp/morphe-patches/commit/343208faa5d95d4b89f9dbd94285bf42f27926e3))
* **YouTube - Settings:** Long pressing a search result does not jump to the setting if the keyboard is open ([#6957](https://github.com/MorpheApp/morphe-patches/issues/6957)) ([69ef630](https://github.com/MorpheApp/morphe-patches/commit/69ef6302f548a8e9ba1f7b7c28d79f12fafc3928))
* **YouTube - Shorts action buttons:** Action buttons overlap the like and comment counts if the labels are hidden ([#6620](https://github.com/MorpheApp/morphe-patches/issues/6620)) ([87d79e4](https://github.com/MorpheApp/morphe-patches/commit/87d79e40432727e8480856eb54b74e1b700f781b))
* **YouTube - Shorts action buttons:** Buttons grow after liking a Short ([#6909](https://github.com/MorpheApp/morphe-patches/issues/6909)) ([6f07f12](https://github.com/MorpheApp/morphe-patches/commit/6f07f1245d90894343a3783f11351195540c94c0))
* **YouTube - Shorts action buttons:** Download and clear screen buttons are missing if the action buttons are drawn with RenderNext ([#6870](https://github.com/MorpheApp/morphe-patches/issues/6870)) ([5683316](https://github.com/MorpheApp/morphe-patches/commit/568331676f84c702954a4821b0673b0cee0f3fff))
* **YouTube - Shorts action buttons:** Download and clear screen buttons are missing in some Shorts, such as after swiping back to a Short ([#6870](https://github.com/MorpheApp/morphe-patches/issues/6870)) ([b225eda](https://github.com/MorpheApp/morphe-patches/commit/b225eda3a38326bfa4d7a30c889c7d5ce5794031))
* **YouTube - SponsorBlock:** Skip buttons are misplaced the first time fullscreen is opened, and appear and disappear without a fade ([53ca0b6](https://github.com/MorpheApp/morphe-patches/commit/53ca0b63104538579cd887fa47f16ccde614c4fd))
* **YouTube - SponsorBlock:** Skip buttons move to the side when the player controls hide ([#6984](https://github.com/MorpheApp/morphe-patches/issues/6984)) ([280a02c](https://github.com/MorpheApp/morphe-patches/commit/280a02c4330c983cbe2d105f32c56c756cbb73cb))
* **YouTube - Theme:** App crashes on startup if a drawable is created before the settings are available ([#6877](https://github.com/MorpheApp/morphe-patches/issues/6877)) ([c56ffbb](https://github.com/MorpheApp/morphe-patches/commit/c56ffbbd8d6f7262a4be6cedc73f89c57d79b040))
* **YouTube - Theme:** Avatar glow of the feed cards is white with a light theme color ([#6886](https://github.com/MorpheApp/morphe-patches/issues/6886)) ([71afead](https://github.com/MorpheApp/morphe-patches/commit/71afead45622a2170371cc1bef86fb9444b898d4))
* **YouTube - Theme:** Buttons, backgrounds and thumbnail seekbars keep the color of the app with RenderNext ([2c2aef2](https://github.com/MorpheApp/morphe-patches/commit/2c2aef22819608bdb456deddf4641bb58ddd67e2))
* **YouTube - Theme:** Cast icon of the feed menu does not use the text color after a video was opened ([#6914](https://github.com/MorpheApp/morphe-patches/issues/6914)) ([489e0aa](https://github.com/MorpheApp/morphe-patches/commit/489e0aab5713a06fa181f29c4a9b6b0fbd23a108))
* **YouTube - Theme:** Feed cards do not stand out from the white page with the light theme ([#6886](https://github.com/MorpheApp/morphe-patches/issues/6886)) ([703dfae](https://github.com/MorpheApp/morphe-patches/commit/703dfaebfb4020d11e3c7e76e1c643ea98d2a59c))
* **YouTube - Theme:** Light theme background is pink if the app was last used with the dark theme ([#6886](https://github.com/MorpheApp/morphe-patches/issues/6886)) ([12ddc06](https://github.com/MorpheApp/morphe-patches/commit/12ddc06da7daec34c7d737b68876897d1c073882))
* **YouTube - Theme:** Material You colors do not follow a change of the system colors while the app is open ([#6886](https://github.com/MorpheApp/morphe-patches/issues/6886)) ([fe6baee](https://github.com/MorpheApp/morphe-patches/commit/fe6baeeead68ec7003f3ea6aed6cc98a5c07ba8b))
* **YouTube - Theme:** Status bar icons are black over the player after a Short is opened with the light theme ([#6852](https://github.com/MorpheApp/morphe-patches/issues/6852)) ([d3fa1bc](https://github.com/MorpheApp/morphe-patches/commit/d3fa1bca990e0aadca71ccf3fe0d92e7e3b035a3))
* **YouTube - Theme:** Status bar is lighter than the page with a light theme color ([9a98768](https://github.com/MorpheApp/morphe-patches/commit/9a98768bf51a19faa761992b2e8b9fe5948b269c))
* **YouTube - Theme:** Tabs bar of a channel page does not have the gradient colors of the page ([e68260a](https://github.com/MorpheApp/morphe-patches/commit/e68260afe1ca163b258755091ba50cefb75c2c8c))
* **YouTube - Voice over translation:** Edge voices stay silent ([6bf19f4](https://github.com/MorpheApp/morphe-patches/commit/6bf19f4552ca8aaa16d881fa93faf45336cc3912))
* **YouTube / YouTube Music - Casting:** Casting without ads fails if the Cast device is on another subnet ([#6973](https://github.com/MorpheApp/morphe-patches/issues/6973)) ([8e03d6e](https://github.com/MorpheApp/morphe-patches/commit/8e03d6e072a3e1c6f9e3e4476a7b51231d5f1818))
* **YouTube / YouTube Music - Downloads:** Files exported to documents are named by the video id instead of the title ([#6937](https://github.com/MorpheApp/morphe-patches/issues/6937)) ([62cbee8](https://github.com/MorpheApp/morphe-patches/commit/62cbee824a8b9e520c4c11b8dcfa127194745db8))
* **YouTube / YouTube Music - Spoof video streams:** playerJs not found if the network blocks www.youtube.com ([#6865](https://github.com/MorpheApp/morphe-patches/issues/6865)) ([8e82b99](https://github.com/MorpheApp/morphe-patches/commit/8e82b99fa37ff5d8425f7a6193265b91a877255b))
* **YouTube / YouTube Music:** Morphe settings are empty if a translation has an invalid format ([#6853](https://github.com/MorpheApp/morphe-patches/issues/6853)) ([6afaebe](https://github.com/MorpheApp/morphe-patches/commit/6afaebe696cfb80c90f549eb4b3d2c9f60fb507b))
* **YouTube Music - Crossfade:** Equalizer apps show an error after quick skips and stop working after a pause ([#6866](https://github.com/MorpheApp/morphe-patches/issues/6866)) ([2edc701](https://github.com/MorpheApp/morphe-patches/commit/2edc701ed9fd376cee1dc18fdbad7c1bd594303f))
* **YouTube Music - Crossfade:** Find shuffle buttons in one layout pass ([#6858](https://github.com/MorpheApp/morphe-patches/issues/6858)) ([2bbb8ae](https://github.com/MorpheApp/morphe-patches/commit/2bbb8ae0153cd87fb126ffd477ac8a5b6aefeb07))
* **YouTube Music - Crossfade:** Track picked on a watch fades over the seek duration ([#6903](https://github.com/MorpheApp/morphe-patches/issues/6903)) ([0386785](https://github.com/MorpheApp/morphe-patches/commit/038678529cab06cb766fedcca2cf3a546abec9f7))
* **YouTube Music - Discord Rich Presence:** Last online track is shown while playing local files ([#6977](https://github.com/MorpheApp/morphe-patches/issues/6977)) ([31fa3b8](https://github.com/MorpheApp/morphe-patches/commit/31fa3b853d33f1cb016e540242405d82547a3b13))
* **YouTube Music - Downloads:** 1080p is saved in 720p if the AV1 decoder stops at 720p ([#7058](https://github.com/MorpheApp/morphe-patches/issues/7058)) ([5374015](https://github.com/MorpheApp/morphe-patches/commit/53740150b8a4182b55931d31d1507db7c3aa17da))
* **YouTube Music - Gemini support for Android Auto:** Improve search result matching ([#7000](https://github.com/MorpheApp/morphe-patches/issues/7000)) ([850b3c8](https://github.com/MorpheApp/morphe-patches/commit/850b3c84650a0b279215cc89e13fba6a843459b0))
* **YouTube Music - Navigation bar:** Extension does not compile because of a missing method declaration ([#7010](https://github.com/MorpheApp/morphe-patches/issues/7010)) ([a196a29](https://github.com/MorpheApp/morphe-patches/commit/a196a296eda68f9d411e7b705a15781519177167))
* **YouTube Music - Open other music player links:** Add patch root availability declaration ([#6872](https://github.com/MorpheApp/morphe-patches/issues/6872)) ([f6fefe1](https://github.com/MorpheApp/morphe-patches/commit/f6fefe102ed60bfe642758f8d8f825fd23b58be9))
* **YouTube Music - Scrobbling:** Show one toast instead of an error on every like when Last.fm refuses to love tracks ([#6938](https://github.com/MorpheApp/morphe-patches/issues/6938)) ([68d8bba](https://github.com/MorpheApp/morphe-patches/commit/68d8bbaff86bbb0b0710f5b049e29f9cf1bca6c7))
* **YouTube Music - Third-party lyrics:** Do not log errors for lyrics layouts that YouTube Music does not send ([#6940](https://github.com/MorpheApp/morphe-patches/issues/6940)) ([2b66adb](https://github.com/MorpheApp/morphe-patches/commit/2b66adbdb78c4580dbc217e7d90def405e91f05b))
* **YouTube Music - Third-party lyrics:** Do not wait for the segments of skipped tracks ([#6902](https://github.com/MorpheApp/morphe-patches/issues/6902)) ([f095b99](https://github.com/MorpheApp/morphe-patches/commit/f095b99e7b8b54e1b68e2c811d9e0efafd8bd81a))
* **YouTube Music - Third-party lyrics:** Find NetEase lyrics when the login is refused ([#6943](https://github.com/MorpheApp/morphe-patches/issues/6943)) ([2f801ac](https://github.com/MorpheApp/morphe-patches/commit/2f801ac9116c750a3768c9aceb8a83306f5d67fa))
* **YouTube Music - Third-party lyrics:** mark instrumental and unavailable ([#6931](https://github.com/MorpheApp/morphe-patches/issues/6931)) ([561e004](https://github.com/MorpheApp/morphe-patches/commit/561e00400ee23036708bcbacb35e796103942d05))
* **YouTube Music - Third-party lyrics:** VideoId state, lrc enhancement, download lyrics tag intergration ([#6790](https://github.com/MorpheApp/morphe-patches/issues/6790)) ([129d91f](https://github.com/MorpheApp/morphe-patches/commit/129d91fb4406feadda5a4c4a722d2838091ecddb))
* **YouTube Music - Third-party lyrics:** Wait before requesting LRCLIB again after it rate limits the app ([#6948](https://github.com/MorpheApp/morphe-patches/issues/6948)) ([40067e5](https://github.com/MorpheApp/morphe-patches/commit/40067e57a56ea29e53aead1ea25e93a741234f0b))
* **YouTube Music:** Search button disappearing from top bar ([4c97bd8](https://github.com/MorpheApp/morphe-patches/commit/4c97bd863fc2947b6ef3e25dbbcfe1110029f8e3))
* **YouTube:** "Force RenderNext" and the Save to playlist filters do not recognize the elements of a newer A/B test ([c98aacf](https://github.com/MorpheApp/morphe-patches/commit/c98aacf7ae2d4fce41c4e2fc1853b86d47ceab6e))
* **YouTube:** Buttons of the top bar are invisible with the light theme after leaving Shorts ([#7016](https://github.com/MorpheApp/morphe-patches/issues/7016)) ([f619ccf](https://github.com/MorpheApp/morphe-patches/commit/f619ccfa4398c101a09de11befd67d8e5f2118d7))
* **YouTube:** Double-tap seek pill moves ahead of the smooth seekbar ([1b5c27c](https://github.com/MorpheApp/morphe-patches/commit/1b5c27cd571f8fcb1e6aa922f924a21874dacf1c))
* **YouTube:** Feed badges cover the title of Shorts if the title is shown on more lines ([aba378d](https://github.com/MorpheApp/morphe-patches/commit/aba378d86e6d2a261232ed42a5b2e4834ceaf057))
* **YouTube:** Feed videos are cut off if they are scrolled while exiting fullscreen with RenderNext ([8311491](https://github.com/MorpheApp/morphe-patches/commit/8311491ae2ad716e06e54db8e74515ea5a2d44aa))
* **YouTube:** Handle uncovered cases and exceptions of several patches ([ca749c0](https://github.com/MorpheApp/morphe-patches/commit/ca749c0cf25fd4f7323eff01979569ab161d3448))
* **YouTube:** Hidden Shorts and videos leave empty cells in the grids, such as in the Subscriptions tab, with RenderNext ([#6878](https://github.com/MorpheApp/morphe-patches/issues/6878)) ([49ef8ab](https://github.com/MorpheApp/morphe-patches/commit/49ef8ab78ef9ba5712a1ab9b3ee87f0c74725fd2))
* **YouTube:** Large empty space below the Shorts if RenderNext does not measure them again ([#6878](https://github.com/MorpheApp/morphe-patches/issues/6878)) ([077d77e](https://github.com/MorpheApp/morphe-patches/commit/077d77efcf21e01bf387ffd401ef2faea62f770d))
* **YouTube:** Playback time of a Short is unknown if a link to it starts the app ([320d645](https://github.com/MorpheApp/morphe-patches/commit/320d645e7ca3d2c1f2d38fc3831fc348af239e1d))
* **YouTube:** View and like count badges are shifted if the app shows an icon beside the duration of the thumbnail ([976a2ea](https://github.com/MorpheApp/morphe-patches/commit/976a2eae20b035c05dfee36b95f5b75f1342661a))

</details>

Patches: RookieEnough/De-Vanced/patches-2.0.1.mpp  
[Changelog](https://github.com/RookieEnough/De-Vanced/releases/tag/v2.0.1)

<details><summary>Patches release notes (v2.0.1)</summary>

## [2.0.1](https://github.com/RookieEnough/De-Vanced/compare/v2.0.0...v2.0.1) (2026-12-31)

### 🐛 Bug Fixes

* **Google Photos - MicroG support:** Bypass Phenotype, FontProvider, and MDD checks ([#209](https://github.com/RookieEnough/De-Vanced/issues/209)) ([f19863f](https://github.com/RookieEnough/De-Vanced/commit/f19863f33ed9f8ec5d3315f003cdad0feabdec56))
* **Google Photos - MicroG support:** rewrite Locked Folder provider authorities in DEX ([#211](https://github.com/RookieEnough/De-Vanced/issues/211)) ([2a94cbb](https://github.com/RookieEnough/De-Vanced/commit/2a94cbb4c1a4b595e434a3945dc075a403d83b04))

</details>

Patches: sashade8-ship-it/dual-vot-patches/patches-2.8.0-dualvot.8.6.1.mpp  
[Changelog](https://github.com/sashade8-ship-it/dual-vot-patches/releases/tag/v2.8.0-dualvot.8.6.1)

<details><summary>Patches release notes (v2.8.0-dualvot.8.6.1)</summary>

## Dual VoT Patches 2.8.0-dualvot.8.6.1

Stable automated update based on Morphe Patches 2.8.0.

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
