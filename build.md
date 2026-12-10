PowerampEqualizer: build-1035-bundle-play  
ProtonVPN: 5.22.3.0  

Non-root APK requires [MicroG-RE 7.5.0](https://github.com/MorpheApp/MicroG-RE/releases/tag/7.5.0)  
MicroG-RE for arm64-v8a: [microg-7.5.0-icon-arm64-v8a.apk](https://github.com/MorpheApp/MicroG-RE/releases/download/7.5.0/microg-7.5.0-icon-arm64-v8a.apk)  
Use [zygisk-detach](https://github.com/j-hc/zygisk-detach) to detach the YouTube module from Play Store  

Patches: [dual-vot-patches](https://github.com/sashade8-ship-it/dual-vot-patches)  
Builder: [morphe-module](https://github.com/murikbmx/morphe-module), based on [revanced-magisk-module](https://github.com/j-hc/revanced-magisk-module)
  
Patches: hxreborn/morphe-patches/patches-1.101.0.mpp  
[Changelog](https://github.com/hxreborn/morphe-patches/releases/tag/v1.101.0)

<details><summary>Patches release notes (v1.101.0)</summary>

## [1.101.0](https://github.com/hxreborn/morphe-patches/compare/v1.100.0...v1.101.0) (2026-12-09)

### Bug Fixes

* **AliExpress - Floating navigation bar:** pass the full menu signature ([4374046](https://github.com/hxreborn/morphe-patches/commit/437404605a749af0dd342405e9b219a8bb2a10ec))
* **AliExpress - Remove bundle deals:** stop For you failing to load ([57dd1a1](https://github.com/hxreborn/morphe-patches/commit/57dd1a1011b8ca4c4ffb5fc099caff47671a1d16))
* **AliExpress - Remove sponsored items:** hide Ad cards in search ([492cff4](https://github.com/hxreborn/morphe-patches/commit/492cff4b57ff5b869bc99acaf9ed81a35c1a3f11))
* **AliExpress - Remove sponsored items:** stop For you failing to load ([a36ddd1](https://github.com/hxreborn/morphe-patches/commit/a36ddd1bbda279226283cb9b314bfddba03e30e2))
* **botim:** remove `4.20.1`, `4.21.0` and `4.21.1` app targets ([e4dc389](https://github.com/hxreborn/morphe-patches/commit/e4dc389b1c32fa8f5f683df15f725ad2d869451b))
* **MovieBox:** show unavailable screen instead of empty results ([24f097c](https://github.com/hxreborn/morphe-patches/commit/24f097c95a9702f47f2fbbd53152e37fd838a224))

### New Features

* **AliExpress - Floating navigation bar:** add liquid glass nav bar ([f9e212d](https://github.com/hxreborn/morphe-patches/commit/f9e212d3d6a947b74679ba2c192444f908e8cc1a))
* **AliExpress - Hide navigation buttons:** hide chosen bottom bar tabs ([b5fec4d](https://github.com/hxreborn/morphe-patches/commit/b5fec4dba6523ba91fc8892d2e82c3e165aa70b1))
* **AliExpress - Remove bundle deals:** keep search results bundle-free ([7617bf6](https://github.com/hxreborn/morphe-patches/commit/7617bf6ed8eeeb087dc6e5c759928025593ccb15)), closes [#1375](https://github.com/hxreborn/morphe-patches/issues/1375)
* **Apk Extractor - AMOLED dark theme:** add toggle under Theme setting ([e2d9310](https://github.com/hxreborn/morphe-patches/commit/e2d931028dbcccdbeff250e6fd7dfc5eab931f2d))
* **Apk Extractor - Follow system theme:** add Auto theme choice ([1ebaec3](https://github.com/hxreborn/morphe-patches/commit/1ebaec3fc9f00e91209043d61f15c7cb832a7627))
* **Apk Extractor - Remove ads:** hide consent form and Premium upsell ([9b3ca07](https://github.com/hxreborn/morphe-patches/commit/9b3ca07cfd3c0b253202b3630e496f25edbad7c8))
* **Apk Extractor - Remove nags:** hide rate prompt and support rows ([86b48d8](https://github.com/hxreborn/morphe-patches/commit/86b48d870ce4783e6b536614dbc66ee704a7f2e9))
* **Perplexity - Hide composer buttons:** leave only plus and Send ([335a241](https://github.com/hxreborn/morphe-patches/commit/335a241d4cbb3b330da0d70c23f528120fdf23be)), closes [#1373](https://github.com/hxreborn/morphe-patches/issues/1373)
* **Proton VPN - Pause VPN:** pause for a set time, then reconnect alone ([c4ac662](https://github.com/hxreborn/morphe-patches/commit/c4ac6625fe94b21cbfe91925c1bc649ce2d60f6b)), closes [#1351](https://github.com/hxreborn/morphe-patches/issues/1351)
* **Shared - Floating navigation bar:** add opt-in badge-free tab sizing ([85748e5](https://github.com/hxreborn/morphe-patches/commit/85748e522d5a44085b7157161dd4acd54afc9143))
* **Shared - Floating navigation bar:** add opt-in blur skip over pages ([c901e22](https://github.com/hxreborn/morphe-patches/commit/c901e223b2abeec499c49572571e18d76dc26466))
* **Shared - Floating navigation bar:** add opt-in dark mode tab colours ([6667dd2](https://github.com/hxreborn/morphe-patches/commit/6667dd22fbd45acd1a3f04abf54d6be5523d668f))
* **Shared - Floating navigation bar:** add support for code-built bars ([75b95d4](https://github.com/hxreborn/morphe-patches/commit/75b95d4169220e19793a25308421f6db29cd17fa))

### Updated App Support

* **Air Explorer:** add support for `1.6.1` ([7932f09](https://github.com/hxreborn/morphe-patches/commit/7932f09002e717d279df2fb908d1d29337e533a6))
* **Aloa:** add support for `1.3.7` ([2e4fd4d](https://github.com/hxreborn/morphe-patches/commit/2e4fd4db506606acc7487534470cebdf229a84db))
* **BeHisabi:** add support for `1.0.9` ([02630d5](https://github.com/hxreborn/morphe-patches/commit/02630d5e2bab9ec6153f6505518f710b197ea9a1))
* **Biwenger:** add support for `4.0.8` ([6688430](https://github.com/hxreborn/morphe-patches/commit/6688430f09ccc0f1f8a5ce3fccb8409368634922))
* **Clink:** add support for `2.1.4` ([ebb15c9](https://github.com/hxreborn/morphe-patches/commit/ebb15c9b21b6273e297661a1c98a1fd5e23274ac))
* **Duolingo:** add support for `6.108.3` ([e8e6e36](https://github.com/hxreborn/morphe-patches/commit/e8e6e367f76bc6dfa6c3fa0b3dff5dc885e05720))
* **Echo Equalizer:** add support for `10.3` ([9c774d2](https://github.com/hxreborn/morphe-patches/commit/9c774d2b9c2b5c2390bb4429818faeedde82b175))
* **Etsy:** add support for `8.6.0` ([6b6c902](https://github.com/hxreborn/morphe-patches/commit/6b6c902ca2a1573796db18cfdf648cd40525e9f4))
* **Fddb:** add support for `v7.10.1-Build-1-gms-release` ([eba8ef8](https://github.com/hxreborn/morphe-patches/commit/eba8ef88b11c8c5cf3dd074859a27f72ce5e6ba0))
* **Filmish:** add support for `1.2.3` ([c249560](https://github.com/hxreborn/morphe-patches/commit/c249560a237c98fe23e9d2eafae2b2b44d4876f1))
* **Flights25:** add support for `1.4.8` ([252746a](https://github.com/hxreborn/morphe-patches/commit/252746a5a27d7b99d0b2550e080b883763eca205))
* **Flipboard:** add support for `4.3.69` ([817826f](https://github.com/hxreborn/morphe-patches/commit/817826f3234ecc73a3b254214ef215e8eeb760b9))
* **FocusNow:** add support for `4.0.1` ([9e6b64c](https://github.com/hxreborn/morphe-patches/commit/9e6b64c20f87dd49b329f90604173edadb5393e8))
* **Habitify:** add support for `55.0.0` ([6f5714b](https://github.com/hxreborn/morphe-patches/commit/6f5714bfb1347eae6b4c61acf7c3ab999ae824d7))
* **Hypic:** add support for `10.4.0` ([5e312a7](https://github.com/hxreborn/morphe-patches/commit/5e312a7456ca0b7ec81b7c74e5e5ee36b27157a0))
* **imo:** add support for `2026.11.1031` ([6c74c18](https://github.com/hxreborn/morphe-patches/commit/6c74c18b8fa56b950169a346e07077ceb2ebb872))
* **Keepa:** add support for `6.9.1` ([390e931](https://github.com/hxreborn/morphe-patches/commit/390e9313b21af1742e3cbe5fc751dd216bc2b1ab))
* **Klassik Radio+:** add support for `p5.12.4` ([bf462cc](https://github.com/hxreborn/morphe-patches/commit/bf462cc381268d575dda6afa16e221ee9cadae7a))
* **Proton Mail:** add support for `7.12.13` ([efc575e](https://github.com/hxreborn/morphe-patches/commit/efc575ed3e01995e3f97262cfbf7db34d17ef36a)), closes [#1347](https://github.com/hxreborn/morphe-patches/issues/1347)

</details>

CLI: MorpheApp/morphe-cli/morphe-desktop-2.6.3-all.jar    

Skipped:  
Gboard: jasonwu1994/Gboard-patches/patches-5.0.0.mpp
GooglePhotos: RookieEnough/De-Vanced/patches-1.6.6.mpp
Twitch: jordanwoodson/lurk-morphe-patches/patches-1.24.0.mpp
YouTube: sashade8-ship-it/dual-vot-patches/patches-2.5.0-dualvot.8.6.0.mpp  

Без изменений, перенесено из релиза 60:  
- gboard-wu-v18.5.4.993608717-release-arm64-v8a-4.7.0.apk  
- googlephotos-devanced-module-v7.92.0.977185651-arm64-v8a-1.6.6.zip  
- googlephotos-devanced-v7.92.0.977185651-arm64-v8a-1.6.6-non-root.apk  
- googlephotos-devanced-v7.92.0.977185651-arm64-v8a-1.6.6-root.apk  
- twitch-lurk-v32.3.0-arm64-v8a-1.24.0.apk  
- youtube-dualvot-module-v21.35.448-arm64-v8a-2.5.0-dualvot.8.6.0.zip  
- youtube-dualvot-v21.35.448-arm64-v8a-2.5.0-dualvot.8.6.0-non-root.apk  
- youtube-dualvot-v21.35.448-arm64-v8a-2.5.0-dualvot.8.6.0-root.apk  
