PowerampEqualizer: build-1035-bundle-play  
ProtonVPN: 5.22.3.0  

Non-root APK requires [MicroG-RE 7.5.0](https://github.com/MorpheApp/MicroG-RE/releases/tag/7.5.0)  
MicroG-RE for arm64-v8a: [microg-7.5.0-icon-arm64-v8a.apk](https://github.com/MorpheApp/MicroG-RE/releases/download/7.5.0/microg-7.5.0-icon-arm64-v8a.apk)  
Use [zygisk-detach](https://github.com/j-hc/zygisk-detach) to detach the YouTube module from Play Store  

Patches: [dual-vot-patches](https://github.com/sashade8-ship-it/dual-vot-patches)  
Builder: [morphe-module](https://github.com/murikbmx/morphe-module), based on [revanced-magisk-module](https://github.com/j-hc/revanced-magisk-module)
  
Patches: hxreborn/morphe-patches/patches-1.100.0.mpp  
[Changelog](https://github.com/hxreborn/morphe-patches/releases/tag/v1.100.0)

<details><summary>Patches release notes (v1.100.0)</summary>

## [1.100.0](https://github.com/hxreborn/morphe-patches/compare/v1.99.0...v1.100.0) (2026-12-08)

### Bug Fixes

* **AliExpress - Collect daily coins:** resume browse tasks on return ([262dd66](https://github.com/hxreborn/morphe-patches/commit/262dd66d1281ad6db95fc6688df51557e4527e53))
* **MovieBox - Unlock premium:** adapt to 08/12/2026 backend change ([6c99277](https://github.com/hxreborn/morphe-patches/commit/6c992773b16b8da11a1bd531f453bafeb5b576b7)), closes [#1358](https://github.com/hxreborn/morphe-patches/issues/1358)
* **MovieBox - Unlock premium:** restore 1080p downloads in India ([5fe1954](https://github.com/hxreborn/morphe-patches/commit/5fe195474c3473929e3096d86082fd23e1a65469))
* **MovieBox TV - Fix quality selection:** restore 1080p playback ([36282d7](https://github.com/hxreborn/morphe-patches/commit/36282d709462c571e0d5e3142195f20dff71a463)), closes [#1366](https://github.com/hxreborn/morphe-patches/issues/1366)
* **OverPeak - Play offline:** start with no network connection ([5ac78b1](https://github.com/hxreborn/morphe-patches/commit/5ac78b195a55730de52d9ca97a0c8106211d7d28))
* **Pepper - Material 3 switches:** name each extension call in full ([86cfff5](https://github.com/hxreborn/morphe-patches/commit/86cfff5dde6079b18c2b3afa4556dbef723bd042))
* **TDM:** remove patches ([ba50d3a](https://github.com/hxreborn/morphe-patches/commit/ba50d3ab547616c8d6e8f4b40a2b97ddaf219fef))
* **TradingView - Floating navigation bar:** expand chart in full screen ([a4d0405](https://github.com/hxreborn/morphe-patches/commit/a4d0405fc26de90ec8f5d7c76f18adf37d184f36)), closes [#1364](https://github.com/hxreborn/morphe-patches/issues/1364)

### New Features

* **Afterlight - GmsCore support:** sign in with Google ([b355866](https://github.com/hxreborn/morphe-patches/commit/b35586613d171102d1d4dfc355a848bba98d0f3a))
* **Afterlight - Unlock Pro:** unlock Pro filters and editing tools ([30e43a3](https://github.com/hxreborn/morphe-patches/commit/30e43a3f1c5d711c93cce0d379a4105126715e24))
* **Airbrush - GmsCore support:** sign in with Google ([65591b7](https://github.com/hxreborn/morphe-patches/commit/65591b7d46c9b06012a0f6ce6df23022904eac63))
* **Airbrush - Unlock premium:** add paid video filters and remove ads ([8b2d3aa](https://github.com/hxreborn/morphe-patches/commit/8b2d3aaeb964c11a40ae9a3ba9d395021987090f))
* **APK Extractor - Unlock premium:** unlock Premium and remove ads ([95b481c](https://github.com/hxreborn/morphe-patches/commit/95b481cc4eeaa361b451bd3a4d667d8f60b6d4f1))
* **Bluetooth Keyboard & Mouse - Unlock Pro:** unlock layouts and themes ([c5fbea0](https://github.com/hxreborn/morphe-patches/commit/c5fbea0d4dcbfb7986833ceb3d7a33a395d7a67c))
* **Brain Out - Remove ads:** remove ads ([3abe05d](https://github.com/hxreborn/morphe-patches/commit/3abe05dac1bd44e7faa81bf164c33347d4757656))
* **Earbuds for Galaxy Buds - Unlock premium:** remove Premium wall ([4c3384f](https://github.com/hxreborn/morphe-patches/commit/4c3384f44912bd39681307138bdaa1d220b16367))
* **Glassify - Disable update prompts:** stop Play and battery prompts ([cf78410](https://github.com/hxreborn/morphe-patches/commit/cf784109960ecf09dbd8bcb50a713929b8775149))
* **Margins - Unlock member:** unlock color themes and past session days ([c22aca0](https://github.com/hxreborn/morphe-patches/commit/c22aca00e8fe2e41a2cd1d39305c91f91742bc63))
* **OldRoll - Unlock VIP:** unlock all VIP features and remove ads ([89d373b](https://github.com/hxreborn/morphe-patches/commit/89d373b3a6dcf21b9d4f4990c537f4a49bb72e3c))
* **OverPeak - Max skills:** unlock every skill at max level ([bd2754c](https://github.com/hxreborn/morphe-patches/commit/bd2754c5cea12c0024fc8a4f7619710a6350b05d))
* **OverPeak - Play offline:** play without internet connection ([f5e8de4](https://github.com/hxreborn/morphe-patches/commit/f5e8de414143c9b1646f6171dd156e67e0e1799b))
* **OverPeak - Remove ads:** remove ads and grant rewards instantly ([ca7683c](https://github.com/hxreborn/morphe-patches/commit/ca7683c821787a3ecbd2a2a1e8c21d35f870c548))
* **OverPeak - Skip cutscenes:** show Skip button in first 5 seconds ([10ae604](https://github.com/hxreborn/morphe-patches/commit/10ae604372469b16b8af32ae4d5a5945bf78710e))
* **OverPeak - Skip tutorials:** hide tutorial pop-ups ([5d0f6b0](https://github.com/hxreborn/morphe-patches/commit/5d0f6b0fb80976a610c64f1dfdd5b5a481a105ce))
* **OverPeak - Unlimited credits:** 999,999 credits and free purchases ([8017b64](https://github.com/hxreborn/morphe-patches/commit/8017b6456d8b5b3eebb3c570f3866e64b6d535bc))
* **OverPeak - Unlimited energy:** flight and abilities use no energy ([a2c579e](https://github.com/hxreborn/morphe-patches/commit/a2c579e7115f53eb0556cd93597316335f0f2dc1))
* **OverPeak - Unlimited health:** take no damage ([7f21786](https://github.com/hxreborn/morphe-patches/commit/7f217860db8cd726a5f317b7ee4ae3c767b6f6f4))
* **OverPeak - Unlock suits:** unlock every suit ([fb0e52d](https://github.com/hxreborn/morphe-patches/commit/fb0e52d97a5975a06c37d8098b0547c9ce7e855a))
* **Pepper - Material 3 switches:** restyle alert and filter toggles ([502e257](https://github.com/hxreborn/morphe-patches/commit/502e257ba1c1a9692931e5875ce5607e3a3e5aa4))
* **Shotsy - GmsCore support:** sign in with Google ([f37af0c](https://github.com/hxreborn/morphe-patches/commit/f37af0ccb2b81d4a02089de2fb3d6af2019a9255))
* **Shotsy - Unlock premium:** enable Shotsy+ and medication charts ([b446acb](https://github.com/hxreborn/morphe-patches/commit/b446acb20871c65dbccf109678e01bd1ecbbb246))
* **TDM - Unlock premium:** unlock Premium and remove ads ([4873643](https://github.com/hxreborn/morphe-patches/commit/487364356aaa910ac0edc19518917c18adc5b456))
* **Wonder Weeks - Unlock premium:** open leaps without subscription ([cc3c92f](https://github.com/hxreborn/morphe-patches/commit/cc3c92f18b14b541a166162ba503dd043b5b8559))
* **Zero Cleaner - Unlock premium:** unlock Turbo and themes, remove ads ([b0b1292](https://github.com/hxreborn/morphe-patches/commit/b0b12922b4f0f3669bd59dc4d3cd4aa3c97ce6f5))
* **zFont - Unlock Pro:** unlock Pro features and remove ads ([dd970f3](https://github.com/hxreborn/morphe-patches/commit/dd970f3fad3b7edf15432bc396d3bf2441d7b1bf))

</details>

CLI: MorpheApp/morphe-cli/morphe-desktop-2.6.3-all.jar    

Skipped:  
Gboard: jasonwu1994/Gboard-patches/patches-4.7.0.mpp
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
