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

Non-root APK requires [MicroG-RE 8.0.1](https://github.com/MorpheApp/morphe-microg/releases/tag/8.0.1)  
MicroG-RE for arm64-v8a: [microg-8.0.1-icon-arm64-v8a.apk](https://github.com/MorpheApp/morphe-microg/releases/download/8.0.1/microg-8.0.1-icon-arm64-v8a.apk)  
Root APK (*-root.apk): original package name, no MicroG (YouTube: no stream spoofing). Full apk with native libs, install it in place of the original app with root  
Use [zygisk-detach](https://github.com/j-hc/zygisk-detach) to detach the YouTube module from Play Store  

Patches: [dual-vot-patches](https://github.com/sashade8-ship-it/dual-vot-patches)  
Builder: [morphe-module](https://github.com/murikbmx/morphe-module), based on [revanced-magisk-module](https://github.com/j-hc/revanced-magisk-module)
  
Patches: hxreborn/morphe-patches/patches-1.115.0.mpp  
[Changelog](https://github.com/hxreborn/morphe-patches/releases/tag/v1.115.0)

<details><summary>Patches release notes (v1.115.0)</summary>

## [1.115.0](https://github.com/hxreborn/morphe-patches/compare/v1.114.0...v1.115.0) (2026-12-28)

### Bug Fixes

* **Albo - GmsCore support:** sign in with Google by default ([61d60c4](https://github.com/hxreborn/morphe-patches/commit/61d60c453275cc4dee474fb340acee4e1b8630a0))
* **Aloa - GmsCore support:** sign in with Google by default ([2835987](https://github.com/hxreborn/morphe-patches/commit/28359871ee56aab7b3cfc430f8aa13e65cb20010))
* **Candy Crush Saga - Disable events:** hide Contest and Expeditions ([0ad054a](https://github.com/hxreborn/morphe-patches/commit/0ad054a17b417ec126a744533fc3c53a254861bd))
* **Chipolo - GmsCore support:** open map without MicroG location access ([8287ef6](https://github.com/hxreborn/morphe-patches/commit/8287ef68f5fce49e96bceb8300e3a46668a41894))
* **DeepSeek, DSeek:** Local API: add a setup line and a plainer warning ([a8309fc](https://github.com/hxreborn/morphe-patches/commit/a8309fcbc7fea26da9274191c4d3377f72a3793b))
* **DeepSeek, DSeek:** Local API: add section headers to the page ([48b07f5](https://github.com/hxreborn/morphe-patches/commit/48b07f59f81295e835650b8ca9d723e2434a3648))
* **DeepSeek, DSeek:** Local API: keep waiting streams connected ([d6bff0f](https://github.com/hxreborn/morphe-patches/commit/d6bff0f231bdf36b3c2baeed6cccc27f4797b81b))
* **DeepSeek, DSeek:** Local API: report no network when only a VPN is up ([60b4d65](https://github.com/hxreborn/morphe-patches/commit/60b4d65f2b3396132c7875e04136749bc7ecbf1b))
* **DeepSeek - Pause patches after a crash:** remove the patch ([7aabc76](https://github.com/hxreborn/morphe-patches/commit/7aabc76e61ab0c0f885d411cc77989979d3210b1))
* **DeepSeek, DSeek:** Switch between saved accounts: add section headers ([ae6378b](https://github.com/hxreborn/morphe-patches/commit/ae6378b1a0e91b4456dd61a9e9afac4557b28b94))
* **Keepa - Amazon wishlist sync:** keep syncing when theme changes ([b067361](https://github.com/hxreborn/morphe-patches/commit/b067361ec4bd406f3f53d52529855bd670894bd7))
* **Keepa - Amazon wishlist sync:** report Amazon server errors ([4cfe94f](https://github.com/hxreborn/morphe-patches/commit/4cfe94f1a30271b4a6a6a14a06327ff2fa55a8fb))
* **Keepa - Amazon wishlist sync:** sync after Android closes Keepa ([8468527](https://github.com/hxreborn/morphe-patches/commit/846852783e82e05c5a9d483b02fc08d95208e209))
* **Keepa:** add section headers to the patches menu ([cc9021d](https://github.com/hxreborn/morphe-patches/commit/cc9021d349bac16885e21a639b81590e09f5b00a))
* **Network Analyzer - Export results:** show notice for empty results ([985753a](https://github.com/hxreborn/morphe-patches/commit/985753ac7dcee557fa694187026bd86391f21700))
* **Network Analyzer - LAN device details:** drop export from description ([a7964f2](https://github.com/hxreborn/morphe-patches/commit/a7964f2f9b66d7ab33479dee16246db1a4add830))
* **Network Analyzer - UPnP browser:** ignore device with invalid port ([ea92d78](https://github.com/hxreborn/morphe-patches/commit/ea92d7833b354c22b4bd840b74f0cb71879af169))
* **Network Analyzer:** keep patch features working after a second launch ([9489985](https://github.com/hxreborn/morphe-patches/commit/94899856c403b95684c07b539f101beb4b8b3656))
* **Network Analyzer:** remove unused name field from Wake on LAN ([3d5cca3](https://github.com/hxreborn/morphe-patches/commit/3d5cca37e99821ba88e382f4da4b930b709882f7))
* **Chollometro, Dealabs, HotUKDeals, Mydealz, Pepper, Pepper NL, Pepper PL, Pepper SE, Preisjäger, PromoDescuentos:** Local keyword alerts: announce every new matching deal ([9d48e0a](https://github.com/hxreborn/morphe-patches/commit/9d48e0a04d86648e7a8f94e9e1b62dbf2f2997e2))
* **Chollometro, Dealabs, HotUKDeals, Mydealz, Pepper, Pepper NL, Pepper PL, Pepper SE, Preisjäger, PromoDescuentos:** Open deal links directly: work in Mydealz and 7 more apps ([d3d7aaa](https://github.com/hxreborn/morphe-patches/commit/d3d7aaaf1df85f45b3dc2572b282ff573d4cda24))
* **Proton VPN, Proton VPN (F-Droid):** Split tunneling rules: offer reconnect for rules ([44c6a46](https://github.com/hxreborn/morphe-patches/commit/44c6a460447ceb73b7a8628d55d2a7e418636ae5))
* **ReadEra - Quotes and notes section:** match hyphens and accented caps ([f12f0e0](https://github.com/hxreborn/morphe-patches/commit/f12f0e0041e26278e26c1a7456ee86800ed3f9c5))
* **ReadEra - Remove nags:** hide Premium rows in TTS and Backup ([7115c91](https://github.com/hxreborn/morphe-patches/commit/7115c91f09a77e0508b0a4f8148495b6c933bf08))
* **Shared - Patches menu:** show one page title at a time on scroll ([09bb45a](https://github.com/hxreborn/morphe-patches/commit/09bb45a8e0178905823ea2d07ed80b649f7a0495))
* **TradingView - Unlock chart features:** keep replay across timeframes ([bc31c79](https://github.com/hxreborn/morphe-patches/commit/bc31c799178e49565d2532fa69ea378fdb494a59))
* **TradingView - Unlock chart features:** list 30+ drawings per chart ([8e79e90](https://github.com/hxreborn/morphe-patches/commit/8e79e9049532e9df36f02d86b4963920fd43c48e))
* **Viber - Chat backup to file:** show when saving or restoring fails ([b9c4f7b](https://github.com/hxreborn/morphe-patches/commit/b9c4f7b2ac802849e7bbe364fba252989ad0b031))
* **Viber - Floating navigation bar:** show picker options in dark mode ([481a415](https://github.com/hxreborn/morphe-patches/commit/481a4154dbb9d563819e9cf89f9ed9652c9b5cf5))
* **Viber - Hide foldered groups:** show groups in Add to a group ([6d7d7e3](https://github.com/hxreborn/morphe-patches/commit/6d7d7e3879b9e47366437664e210ec6aed5320b0))

### New Features

* **1Weather:** add Hide News tab patch ([e69908e](https://github.com/hxreborn/morphe-patches/commit/e69908eb941f51cc65019fd31ddda495a515f9c6))
* **1Weather:** add Hide rating and widget prompts patch ([e398dc3](https://github.com/hxreborn/morphe-patches/commit/e398dc36daca5c3d270a741cf4eebcb719b5abc9))
* **1Weather:** add Hide wildfire cards patch ([66a1cc4](https://github.com/hxreborn/morphe-patches/commit/66a1cc491edb7057088e5bd74cdd30ce45a3619e))
* **AliExpress:** add Remove promotional notifications patch ([be55583](https://github.com/hxreborn/morphe-patches/commit/be55583fdc1d966cce278e1c3063b95c7605f2fb))
* **AliExpress:** add Sanitize sharing links patch ([2c08c0c](https://github.com/hxreborn/morphe-patches/commit/2c08c0c70b5d36a560a347524cc2358ca0c40488))
* **Clip Studio Paint:** add Hide status bar patch ([5e85a48](https://github.com/hxreborn/morphe-patches/commit/5e85a48714b94eb6ee4bfbc33f14acc9ade18932))
* **Cxxdroid, Jvdroid:** add Multi-select files in Open patch ([1183a17](https://github.com/hxreborn/morphe-patches/commit/1183a1748e0b0286596d2dc9df2c86f300794981))
* **DeepSeek, DSeek:** Local API: add support for stop texts and JSON mode ([8129538](https://github.com/hxreborn/morphe-patches/commit/8129538ac6e91ccd65105eb29712d7f28361edfc))
* **DeepSeek, DSeek:** Local API: add support for tool calls ([47daf76](https://github.com/hxreborn/morphe-patches/commit/47daf76bda568a2dc353c1f2172a2559f1c0954b))
* **DeepSeek, DSeek:** Local API: pause when DeepSeek asks for a captcha ([569fbfc](https://github.com/hxreborn/morphe-patches/commit/569fbfc267dc3ecbc932c82a59a17f9ac93e08cf))
* **DeepSeek, DSeek:** add Local API patch ([41097c5](https://github.com/hxreborn/morphe-patches/commit/41097c5b635a67c1b02ea8f2cbea382653c0eda1))
* **Duolingo - AMOLED dark theme:** add patches menu switch ([584691b](https://github.com/hxreborn/morphe-patches/commit/584691b89aac62b6c824e2158048819b6804aa1f))
* **Duolingo - Disable forced update:** keep outdated versions usable ([e9def11](https://github.com/hxreborn/morphe-patches/commit/e9def11ec1232af0240f35728f33b710d8ba7336))
* **Duolingo - Disable tracking:** add patches menu switch ([0af34e3](https://github.com/hxreborn/morphe-patches/commit/0af34e3768695321262073eebd16bcda000b43db))
* **Duolingo - Hide navigation buttons:** remove chosen bottom bar tabs ([ea56eb5](https://github.com/hxreborn/morphe-patches/commit/ea56eb54c1ed7aca6a674c9328017238a1a3044d))
* **Duolingo - Linear lesson progress:** add patches menu switch ([3dd4dec](https://github.com/hxreborn/morphe-patches/commit/3dd4decc8d61a1fb36b6ba7ac7fcdac39820f4b3))
* **Duolingo - Mute character voices:** silence spoken lines in Math ([a402fdc](https://github.com/hxreborn/morphe-patches/commit/a402fdc1a6fbcd2c51510a73b188feac63f210e4))
* **Duolingo - Patches menu:** list AMOLED theme and tracking patches ([7bd6b4d](https://github.com/hxreborn/morphe-patches/commit/7bd6b4d879bea9a72bc2eee88020d229a8e51e01))
* **Duolingo - Prevent screenshot detection:** add patches menu switch ([2a3b5ba](https://github.com/hxreborn/morphe-patches/commit/2a3b5bae65153837c3bd1e9bb568316512e5fb99))
* **Duolingo - Show keyboard button:** type word bank translations ([c444337](https://github.com/hxreborn/morphe-patches/commit/c444337e3cad52e866e65087236c4eb843191b4d))
* **Duolingo - Skip after-lesson prompts:** remove ratings and surveys ([e229695](https://github.com/hxreborn/morphe-patches/commit/e229695a7b541d3038b746afabfe52f02aaae440))
* **Duolingo - Skip collected puzzle pieces:** add patches menu switch ([4774d08](https://github.com/hxreborn/morphe-patches/commit/4774d08d1abf14730adf9e4122f1dac19325026c))
* **Duolingo - Unlock premium:** replace Super or Max with one switch ([c88e1db](https://github.com/hxreborn/morphe-patches/commit/c88e1db9286397c5b6fcdde2dcf1415ff2eb6867))
* **Etsy:** add Block shop patch ([a3941da](https://github.com/hxreborn/morphe-patches/commit/a3941dac2cc5b7642c42c7f90485552ade441e85))
* **Etsy:** add Remove screenshot restriction patch ([adf9cb2](https://github.com/hxreborn/morphe-patches/commit/adf9cb2d3bf450ca0b7f9deebe4a85851079944b))
* **FlipaClip:** add Disable long press eyedropper patch ([ffb7d7d](https://github.com/hxreborn/morphe-patches/commit/ffb7d7d43cad9cf0121e75e676342579aa5b86e5))
* **Flipboard:** add Hide paywalled stories patch ([d314262](https://github.com/hxreborn/morphe-patches/commit/d314262dd3f69466216c06defac5bdc80d1fb0f3))
* **Flipboard:** add Hide video stories patch ([a8d3327](https://github.com/hxreborn/morphe-patches/commit/a8d3327077f6f3b841132c2a8e8c3b5777ec1111))
* **Shared - GmsCore support:** show MicroG download when none is installed ([d4e838e](https://github.com/hxreborn/morphe-patches/commit/d4e838e5a7963d14c853c7923399987404a29ed0))
* **Ground News:** add Open articles in browser patch ([0e49127](https://github.com/hxreborn/morphe-patches/commit/0e49127a1d850c35edb48169a7797423dd50eb0d))
* **Hindu Calendar:** add Show tithi names in month widget patch ([d5f3f20](https://github.com/hxreborn/morphe-patches/commit/d5f3f20c31ae1d235751a0dda74dfceeded9b72d))
* **imo, imo HD:** add Hide chat list call button patch ([9cbedaa](https://github.com/hxreborn/morphe-patches/commit/9cbedaabf4e5e1aa4085fb043107217f8c09d150))
* **Kick:** add Remember video quality patch ([81d6ad3](https://github.com/hxreborn/morphe-patches/commit/81d6ad30c954c61242a1a5d502b6ac0be596caaa))
* **MovieBox TV - Unlock premium:** hide Premium offers on Home ([f3252cf](https://github.com/hxreborn/morphe-patches/commit/f3252cfd2fc9dfeacd9d2a85acb11c8f41ffe698))
* **MovieBox TV:** add Search with system keyboard patch ([dce784f](https://github.com/hxreborn/morphe-patches/commit/dce784f9d3834b40fbafbdd8bd8d13990a0d3522))
* **MovieBox TV:** add Skip sign-in prompt patch ([f0f6820](https://github.com/hxreborn/morphe-patches/commit/f0f6820f10a467c94ab23de4c7666d954e0a64af))
* **MovieBox:** add Sync subtitles by line patch ([e5d44c2](https://github.com/hxreborn/morphe-patches/commit/e5d44c282c770de50e68ea7c3de0352d07e86701))
* **Musicolet:** add Hide Queues tab patch ([fbc0811](https://github.com/hxreborn/morphe-patches/commit/fbc0811fb39492aa4f43c5d1021d9f61d1e1f329))
* **Nextdoor:** add Open feed on Recent patch ([a8ae046](https://github.com/hxreborn/morphe-patches/commit/a8ae046728c3c284a3ab0074efd4cfc639de10b1))
* **Outlook - Remove inbox ads:** remove Microsoft 365 offers ([ff4e429](https://github.com/hxreborn/morphe-patches/commit/ff4e429e8568dd01cf94c721818c28bc234db22a))
* **Outlook:** add Improve email printing patch ([96b3cd8](https://github.com/hxreborn/morphe-patches/commit/96b3cd8e6bd342d9d5bed6dc32e3bdf2fb55cf06))
* **Outlook:** add Move action buttons to top patch ([b701a3b](https://github.com/hxreborn/morphe-patches/commit/b701a3b0b9f32b7a2dd9d0f04cf4fe41f9f09003))
* **Outlook:** add Unlock Dynamic Colors theme patch ([a1af339](https://github.com/hxreborn/morphe-patches/commit/a1af3391f6d23b96bbe16c93a620e1251d5f0bc4))
* **OverPeak:** add Faster side quest progress patch ([dcc897e](https://github.com/hxreborn/morphe-patches/commit/dcc897ef4bd0d2a5521217b856216c911ffa6f50))
* **Patreon:** add Stop automatic playback patch ([6e89289](https://github.com/hxreborn/morphe-patches/commit/6e89289baad072df73c601bce8c494b55428f7a7))
* **Perplexity:** add Hide Discover button patch ([85d4dd4](https://github.com/hxreborn/morphe-patches/commit/85d4dd48adec84aa9e667b640599ffea7c062dd6))
* **Proton Mail:** add Always show entire message patch ([d42ffba](https://github.com/hxreborn/morphe-patches/commit/d42ffba2347d07d067bca3daea399dc5e51c1719))
* **Proton Mail:** add Show newest message first patch ([6d149bf](https://github.com/hxreborn/morphe-patches/commit/6d149bf921ca278d5babd389a9edb973374c2603))
* **Proton VPN, Proton VPN (F-Droid):** add Hide real IP address patch ([ba702e6](https://github.com/hxreborn/morphe-patches/commit/ba702e65703ff3af7b073bf6ab09c3094679e49d))
* **QR & Barcode Scanner:** add Quick Settings tile patch ([c6aa7c6](https://github.com/hxreborn/morphe-patches/commit/c6aa7c6ce690d5ad324ae3d1b89559abae33ccb6))
* **ReadEra:** add Open only books and documents patch ([7dc7c9c](https://github.com/hxreborn/morphe-patches/commit/7dc7c9c328a99ace82b95fc3c1f73c79cf248e7b))
* **Ridmik Keyboard:** add Disable cut and paste on long press patch ([88105ce](https://github.com/hxreborn/morphe-patches/commit/88105cef4c9ecdad65818591907a021ee135ae3f))
* **Ridmik Keyboard:** add Disable space bar cursor control patch ([0a8d5c2](https://github.com/hxreborn/morphe-patches/commit/0a8d5c21951754153a88c6477fce189d34cd3bc1))
* **Showly - Disable analytics:** remove Privacy switches from Settings ([6982fdc](https://github.com/hxreborn/morphe-patches/commit/6982fdc839af9610786dd9c56d2617dd19689d94))
* **Showly - Disable analytics:** skip purchase server at launch ([81812ec](https://github.com/hxreborn/morphe-patches/commit/81812ecc4f77d86a2991751ea331f37864eb4f9c))
* **Showly - Disable analytics:** stop Remote Config and news pushes ([6214ee8](https://github.com/hxreborn/morphe-patches/commit/6214ee872b0ce2d562bd8a573c789dbadbb03b27))
* **Sygic:** add Remove unit switch prompts patch ([870d6b1](https://github.com/hxreborn/morphe-patches/commit/870d6b1adad189d72562e93c7dcfb4db254ccbd0))
* **TeraBox - Hide promotions:** hide import banner on Files ([f2473ad](https://github.com/hxreborn/morphe-patches/commit/f2473ad93d8ff19b4d9cdf10263c2a739f72a5b3))
* **TeraBox - Hide promotions:** hide rating prompts ([e1543f1](https://github.com/hxreborn/morphe-patches/commit/e1543f12fd9531902d86d45ee07b65854aa80a56))
* **TradingView - Hide upgrade promotions:** show message at plan limits ([23adc09](https://github.com/hxreborn/morphe-patches/commit/23adc09e6aabc74ba75d887fdc363417fffa18f9))
* **TradingView:** add Hide Buy and Sell bar patch ([8a0ba1c](https://github.com/hxreborn/morphe-patches/commit/8a0ba1c56a466e75b53e4f66109fbbbc9e76bdb8))
* **TradingView:** add Remove rating prompt patch ([3f915cd](https://github.com/hxreborn/morphe-patches/commit/3f915cd876705ef08ee0158b3aa893343040cee8))
* **TradingView:** add Start tab patch ([23239a7](https://github.com/hxreborn/morphe-patches/commit/23239a75076f312051cf54ef5092e7e8fd4b4250))
* **Trainline:** add Show 24-hour times patch ([d9e7a86](https://github.com/hxreborn/morphe-patches/commit/d9e7a86d28c8b7ad5be28371280237009ba0d6fa))
* **Ultimate Guitar:** add Skip feature tours patch ([288ab8f](https://github.com/hxreborn/morphe-patches/commit/288ab8f40c83a83b604b929af84f83b0506cbad2))
* **Viber:** add Mute business chats patch ([e1b9d4b](https://github.com/hxreborn/morphe-patches/commit/e1b9d4b4ab5a561c28dca00969598080c1176185))
* **Wattpad:** add Hide Social Feed patch ([cd30dc4](https://github.com/hxreborn/morphe-patches/commit/cd30dc4a3718c2f78b4fc3067d8defe606982f95))
* **weather24:** add Hide forecast videos patch ([49ea78d](https://github.com/hxreborn/morphe-patches/commit/49ea78d7810465e927aaa4d34f1390127d445cde))
* **weather24:** add Hide ski areas patch ([328763a](https://github.com/hxreborn/morphe-patches/commit/328763a2c0ba1d1a1bb2a84939dde7743b3e5488))
* **weather24:** add Remember forecast list patch ([63ecd56](https://github.com/hxreborn/morphe-patches/commit/63ecd560b6244cace23e752b2744709fedef18bc))

</details>

Patches: jasonwu1994/Gboard-patches/patches-5.2.0.mpp  
[Changelog](https://github.com/jasonwu1994/Gboard-patches/releases/tag/v5.2.0)

<details><summary>Patches release notes (v5.2.0)</summary>

### ✨ New Features

* **Gboard:** add **Show All Emoji**. Gboard hides emoji that your system font can't draw; turn this on to keep them in the emoji panel.
  * These emoji usually appear as empty boxes on your device, but the person you send them to may see them normally.
  * The settings page shows how many emoji your device is missing, what they look like, and which emoji sit next to them in the panel, so you can tell the boxes apart. This list is available even when the feature is off.
  * Off by default. Restart Gboard after turning it on or off.
  * Emoji images are downloaded from Google Noto Emoji when you open the settings page. If a download fails, only the code point is shown.

### ✨ 新功能

* **Gboard:** 新增**顯示所有表情符號**。Gboard 會隱藏系統字型無法顯示的表情符號，開啟後會將它們保留在表情符號面板中。
  * 這些表情符號在你的裝置上通常顯示為方框，但對方的裝置仍可能正常顯示。
  * 設定頁會列出這台裝置缺少的表情符號數量、實際圖片，以及它們在面板中的左右相鄰表情符號，方便辨認面板上的方框。功能關閉時也能查看。
  * 預設關閉，開啟或關閉後需要重新啟動 Gboard。
  * 開啟設定頁時會從 Google Noto Emoji 下載圖片；下載失敗時只顯示字碼。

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

Patches: RookieEnough/De-Vanced/patches-2.0.0.mpp  
[Changelog](https://github.com/RookieEnough/De-Vanced/releases/tag/v2.0.0)

<details><summary>Patches release notes (v2.0.0)</summary>

## [2.0.0](https://github.com/RookieEnough/De-Vanced/compare/v1.8.0...v2.0.0) (2026-12-26)

### ⚠ BREAKING CHANGES

* De-Vanced now uses Morphe Patcher 2.0, and releases are signed with a new key.

### ✨ New Features

* Use Morphe Patcher 2.0 and a new signing key ([9348163](https://github.com/RookieEnough/De-Vanced/commit/934816372e2cb6e1ac01231902f16a73f3f3c215))

### 🐛 Bug Fixes

* **Peacock TV - Hide ads:** Match the final method of 7.9.21 ([cd8d1bd](https://github.com/RookieEnough/De-Vanced/commit/cd8d1bd1d8feb56c8fd6016a6ec87ade5375892e))
* Remove Angulus patch that no longer works with current app versions ([2c0e235](https://github.com/RookieEnough/De-Vanced/commit/2c0e235b833009b169f153a1ddca269a95205031))
* Remove NU.nl patches that no longer work with current app versions ([ea6ccae](https://github.com/RookieEnough/De-Vanced/commit/ea6ccaee76a956ac6e4edccf6887ae7b016e4d46))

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
