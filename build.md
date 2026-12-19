PowerampEqualizer: build-1035-bundle-play  
ProtonVPN: 5.22.3.0  

Non-root APK requires [MicroG-RE 7.6.2](https://github.com/MorpheApp/MicroG-RE/releases/tag/7.6.2)  
MicroG-RE for arm64-v8a: [microg-7.6.2-icon-arm64-v8a.apk](https://github.com/MorpheApp/MicroG-RE/releases/download/7.6.2/microg-7.6.2-icon-arm64-v8a.apk)  
Use [zygisk-detach](https://github.com/j-hc/zygisk-detach) to detach the YouTube module from Play Store  

Patches: [dual-vot-patches](https://github.com/sashade8-ship-it/dual-vot-patches)  
Builder: [morphe-module](https://github.com/murikbmx/morphe-module), based on [revanced-magisk-module](https://github.com/j-hc/revanced-magisk-module)
  
Patches: hxreborn/morphe-patches/patches-1.108.0.mpp  
[Changelog](https://github.com/hxreborn/morphe-patches/releases/tag/v1.108.0)

<details><summary>Patches release notes (v1.108.0)</summary>

## [1.108.0](https://github.com/hxreborn/morphe-patches/compare/v1.107.0...v1.108.0) (2026-12-19)

### Bug Fixes

* **AliExpress - Pay in USD at checkout:** remove experimental tag ([f940d7f](https://github.com/hxreborn/morphe-patches/commit/f940d7f86e3bf2f2dab573f705e1d06eb9d50dc4)), refs [#1392](https://github.com/hxreborn/morphe-patches/issues/1392)
* **Candy Crush Saga - Remove offer pop-ups:** work with no pop-up offers ([9a9bd69](https://github.com/hxreborn/morphe-patches/commit/9a9bd69d78319c1fae8949d730fa4202f7afb882))
* **Candy Crush Saga:** add support for 32-bit ARM APKs ([c4ce8cd](https://github.com/hxreborn/morphe-patches/commit/c4ce8cd35d8d5d0a373c04710e8daf873cf36ff5)), refs [#1573](https://github.com/hxreborn/morphe-patches/issues/1573)
* **Clink - Unlock Pro:** open Pro tools on 2.1.4 ([7cb8adb](https://github.com/hxreborn/morphe-patches/commit/7cb8adb33e4a5e1e276e93f752f1386b0eac3e9e)), closes [#1571](https://github.com/hxreborn/morphe-patches/issues/1571)
* **DeepSeek - Continue paused replies automatically:** resume replies ([515eefc](https://github.com/hxreborn/morphe-patches/commit/515eefc60db7e6664c75331458258dc6b5be423a))
* **MovieBox - Unlock premium:** adapt to 18/12/2026 backend change ([93d23b3](https://github.com/hxreborn/morphe-patches/commit/93d23b397c356c72309bfe23c93173da70bf1abb)), closes [#1582](https://github.com/hxreborn/morphe-patches/issues/1582)
* **MovieBox - Unlock premium:** adapt to 18/12/2026 changes for 1080p ([6593dd5](https://github.com/hxreborn/morphe-patches/commit/6593dd586fd38ea8ef641c3ae4fd3f9594033f73)), closes [#1582](https://github.com/hxreborn/morphe-patches/issues/1582)
* **MovieBox - Unlock premium:** keep client details out of logs ([e0b8cc3](https://github.com/hxreborn/morphe-patches/commit/e0b8cc3b706c51f48c826cca960b9d049a205a91))
* **MovieBox - Unlock premium:** offer every available download quality ([db4e4b0](https://github.com/hxreborn/morphe-patches/commit/db4e4b063ba6a2870b2feee005f1837755f4de15)), closes [#1582](https://github.com/hxreborn/morphe-patches/issues/1582)
* **MovieBox TV - Fix quality selection:** play every available quality ([6d5cf70](https://github.com/hxreborn/morphe-patches/commit/6d5cf708190b014ef4230f1fb75982b302c4b1b6)), closes [#1597](https://github.com/hxreborn/morphe-patches/issues/1597)
* **Viber - Disable analytics:** stop Viber's own usage events ([598b453](https://github.com/hxreborn/morphe-patches/commit/598b453c717eb43b0b1a15eb0c49d13b8471dbb7))

### New Features

* **AliExpress - Floating navigation bar:** fill system button area ([9cb21b7](https://github.com/hxreborn/morphe-patches/commit/9cb21b71c746151e33e30cce2e628d692f0513f7)), closes [#1533](https://github.com/hxreborn/morphe-patches/issues/1533)
* **AliExpress - Floating navigation bar:** include by default ([063d84a](https://github.com/hxreborn/morphe-patches/commit/063d84a8e83abde743bfa15bc27b4ba012c2bfcb)), refs [#1536](https://github.com/hxreborn/morphe-patches/issues/1536)
* **AliExpress - Pay in USD at checkout:** add experimental switch ([9a06b0a](https://github.com/hxreborn/morphe-patches/commit/9a06b0a30ea6cebda6794edaa617ddaff69bb59d)), refs [#1392](https://github.com/hxreborn/morphe-patches/issues/1392)
* **Candy Crush Saga - Toggle events:** add Events switch to Settings ([4b5018a](https://github.com/hxreborn/morphe-patches/commit/4b5018a1c7f0504595c7fcf29a54a3497d683680)), closes [#1556](https://github.com/hxreborn/morphe-patches/issues/1556)
* **DeepSeek - Chat wallpaper:** preview picture under visibility slider ([09d5673](https://github.com/hxreborn/morphe-patches/commit/09d567350469c926a697b14d7950522ed2301529))
* **DeepSeek - Choose launcher icon:** preview icons in row and picker ([b233a7c](https://github.com/hxreborn/morphe-patches/commit/b233a7c41e8939736c76816dc82ccae61e5461b7))
* **DeepSeek - Custom accent color:** preview colors in row and picker ([67a79e8](https://github.com/hxreborn/morphe-patches/commit/67a79e8b853222bca8329378ef62b07085a592db))
* **DeepSeek - Finish replies in the background:** notify when finished ([35407c3](https://github.com/hxreborn/morphe-patches/commit/35407c356573dd7356fec79fd6007f79f70ac566))
* **DeepSeek - Show standard home greeting:** hide if custom text is set ([70bd66f](https://github.com/hxreborn/morphe-patches/commit/70bd66f26f64d411ae6d185c0b4b4b9a0c6abaf8))
* **DeepSeek:** add support for DSeek ([691eb98](https://github.com/hxreborn/morphe-patches/commit/691eb98fc8d60d2358f86d0b61e6f9a60a253ea2))
* **Duolingo - Skip collected puzzle pieces:** lessons award new pieces ([b091668](https://github.com/hxreborn/morphe-patches/commit/b091668597691b8974f61848ae3d9318553961e0)), closes [#1570](https://github.com/hxreborn/morphe-patches/issues/1570)
* **Shreddit - Unlock Pro:** enable 16 erase standards and dark theme ([c92c5c8](https://github.com/hxreborn/morphe-patches/commit/c92c5c8d60ea1d12e1cfceadd55f8b429572a3cb))
* **Shreddit - Work offline:** open without contacting developer server ([7bf7b86](https://github.com/hxreborn/morphe-patches/commit/7bf7b86c82572483db9467ee05c09965e898da8d))
* **TradingView - Floating navigation bar:** include by default ([5193149](https://github.com/hxreborn/morphe-patches/commit/5193149b7646745f2961001490a3cc3899143cbe)), refs [#1536](https://github.com/hxreborn/morphe-patches/issues/1536)
* **TradingView - Hide Community tab:** include by default ([1fefe62](https://github.com/hxreborn/morphe-patches/commit/1fefe621cdffcb37c780549ac6a8f48fe8bff2da)), refs [#1536](https://github.com/hxreborn/morphe-patches/issues/1536)
* **TradingView - Hide Minds and Ideas tabs:** include by default ([6057474](https://github.com/hxreborn/morphe-patches/commit/60574742d8a732cb7b5819e074e1585ceacbc787)), refs [#1536](https://github.com/hxreborn/morphe-patches/issues/1536)
* **TradingView - Hide watchlist bar:** include by default with switch ([a106928](https://github.com/hxreborn/morphe-patches/commit/a1069281ec06be6c710c54515951fdb7beda2210)), closes [#1536](https://github.com/hxreborn/morphe-patches/issues/1536)
* **Viber - Chat backup to file:** restore chats without Google Drive ([2a37e98](https://github.com/hxreborn/morphe-patches/commit/2a37e9840fe0c4ae8e83ce577a527f84415855d6)), closes [#1559](https://github.com/hxreborn/morphe-patches/issues/1559)

### Updated App Support

* **DeepSeek:** add support for `2.10.4` ([0251808](https://github.com/hxreborn/morphe-patches/commit/0251808c7cfa7990c53d2e1c00def60e3efae031))
* **Viber:** add support for `29.9.0.0` and `29.10.1-b.0` ([e8bed0d](https://github.com/hxreborn/morphe-patches/commit/e8bed0d306e42eddaf048afc258aa69895e2df74))

</details>

CLI: MorpheApp/morphe-cli/morphe-desktop-2.7.0-all.jar    

Skipped:  
Gboard: jasonwu1994/Gboard-patches/patches-5.1.0.mpp
GooglePhotos: RookieEnough/De-Vanced/patches-1.6.6.mpp
Twitch: jordanwoodson/lurk-morphe-patches/patches-1.25.1.mpp
YouTube: sashade8-ship-it/dual-vot-patches/patches-2.6.0-dualvot.8.6.0.mpp  
