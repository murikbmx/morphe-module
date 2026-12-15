PowerampEqualizer: build-1035-bundle-play  
ProtonVPN: 5.22.3.0  
YouTube: 21.35.448  
Default Morphe settings for YouTube:  
- morphe_header_logo = PREMIUM
- morphe_hide_end_screen_cards = true
- morphe_hide_end_screen_suggested_video = true
- morphe_shorts_autoplay = true
- morphe_shorts_quality_default_wifi = 1080
- morphe_video_quality_default_wifi = 1080  

Non-root APK requires [MicroG-RE 7.6.2](https://github.com/MorpheApp/MicroG-RE/releases/tag/7.6.2)  
MicroG-RE for arm64-v8a: [microg-7.6.2-icon-arm64-v8a.apk](https://github.com/MorpheApp/MicroG-RE/releases/download/7.6.2/microg-7.6.2-icon-arm64-v8a.apk)  
Root APK (*-root.apk): original package name, no MicroG (YouTube: no stream spoofing). Full apk with native libs, install it in place of the original app with root  
Use [zygisk-detach](https://github.com/j-hc/zygisk-detach) to detach the YouTube module from Play Store  

Patches: [dual-vot-patches](https://github.com/sashade8-ship-it/dual-vot-patches)  
Builder: [morphe-module](https://github.com/murikbmx/morphe-module), based on [revanced-magisk-module](https://github.com/j-hc/revanced-magisk-module)
  
Patches: hxreborn/morphe-patches/patches-1.105.0.mpp  
[Changelog](https://github.com/hxreborn/morphe-patches/releases/tag/v1.105.0)

<details><summary>Patches release notes (v1.105.0)</summary>

## [1.105.0](https://github.com/hxreborn/morphe-patches/compare/v1.104.0...v1.105.0) (2026-12-15)

### Bug Fixes

* **AliExpress - Fix dark mode:** keep status bar icons white ([dfbd421](https://github.com/hxreborn/morphe-patches/commit/dfbd42120a8d41806a91f55c1ed768dfa476d530))
* **Cx File Explorer - Dark theme:** keep chosen theme after restart ([98e8dff](https://github.com/hxreborn/morphe-patches/commit/98e8dff17eda6bd70bb0fc012e3932b1e34f1418)), closes [#1518](https://github.com/hxreborn/morphe-patches/issues/1518)
* **Outlook - Summarize messages with AI BYOK:** add to selection menu ([8e0ec61](https://github.com/hxreborn/morphe-patches/commit/8e0ec614a5d54259a59823bb9daa598c502a5472))
* **Proton VPN - Floating navigation bar:** match stock Home scrolling ([7e4fbe4](https://github.com/hxreborn/morphe-patches/commit/7e4fbe4e387755cc33a51654fa6bc50181db2678)), closes [#1510](https://github.com/hxreborn/morphe-patches/issues/1510)
* **Public - Hide ads:** keep feed clear of under-post and full-page ads ([113c10e](https://github.com/hxreborn/morphe-patches/commit/113c10e12b59df9151e5112ca1d689a1345683c2)), closes [#1513](https://github.com/hxreborn/morphe-patches/issues/1513)
* **TradingView - Spoof signature:** receive alert notifications ([b66f4a7](https://github.com/hxreborn/morphe-patches/commit/b66f4a76dc0201eec40a0cfefd3e531b4c2c3468)), closes [#1517](https://github.com/hxreborn/morphe-patches/issues/1517)

### New Features

* **AliExpress - Remove bundle deals:** hide SuperDeals by default ([48175c9](https://github.com/hxreborn/morphe-patches/commit/48175c9c931a1aeef17781d1f510df46c9f4c89c))
* **Hidden Settings - GmsCore support:** sign in with Google ([f0e6700](https://github.com/hxreborn/morphe-patches/commit/f0e67007014d65d2c4ce0ddbbfcb4ead9fdc1ba4))
* **Hidden Settings - Remove ads:** hide banner and interstitial ads ([75cc0d7](https://github.com/hxreborn/morphe-patches/commit/75cc0d76aee9f526446b8276b454a8ed494b040f))
* **Hidden Settings - Unlock premium:** unlock AI assistant and premium ([520333b](https://github.com/hxreborn/morphe-patches/commit/520333b7b1ab788fd55ac3ad6b9ec3e4daeec0ac))
* **Outlook - Floating navigation bar:** show tabs in glass bar ([b2a5b2d](https://github.com/hxreborn/morphe-patches/commit/b2a5b2db3faa9a1f650fd7d7499b2a34c740018d)), closes [#1444](https://github.com/hxreborn/morphe-patches/issues/1444)
* **Showly - Disable analytics:** stop Play Billing diagnostics ([872be8a](https://github.com/hxreborn/morphe-patches/commit/872be8a0bdcd842ddf3ea65222835fd73635a9bb)), closes [#1432](https://github.com/hxreborn/morphe-patches/issues/1432)
* **Viber - Hide Viber Out and channel promotions:** hide keypad banner ([83254db](https://github.com/hxreborn/morphe-patches/commit/83254dba9609ab0f23decab728f22b842aa9f407)), closes [#1506](https://github.com/hxreborn/morphe-patches/issues/1506)
* **Viber - Patches menu:** add Russian translation ([8287bce](https://github.com/hxreborn/morphe-patches/commit/8287bce80a050ed2d3921e080cc8a38564f130b3)), closes [#1452](https://github.com/hxreborn/morphe-patches/issues/1452)

### Updated App Support

* **AT Theme Studio:** add support for `1.3.0` ([3d504a3](https://github.com/hxreborn/morphe-patches/commit/3d504a37847b2e21608ad648ce947817f9764e36)), closes [#1459](https://github.com/hxreborn/morphe-patches/issues/1459)
* **botim:** add support for `4.23.1` ([3466b4c](https://github.com/hxreborn/morphe-patches/commit/3466b4c842367b3f961cf7788a9ccb40581d5087)), closes [#1465](https://github.com/hxreborn/morphe-patches/issues/1465)
* **Echo Equalizer:** add support for `10.4` ([f747f64](https://github.com/hxreborn/morphe-patches/commit/f747f64de9703d083558cdd773eab5bc45d73768)), closes [#1470](https://github.com/hxreborn/morphe-patches/issues/1470)
* **ExifTool for photo and video:** add support for `5.1.5-gms` ([d8d5997](https://github.com/hxreborn/morphe-patches/commit/d8d5997506e32abfcedd06025634552a60d26f76)), closes [#1471](https://github.com/hxreborn/morphe-patches/issues/1471)
* **Fddb:** add support for `v7.11.1-Build-1-gms-release` ([e3565ce](https://github.com/hxreborn/morphe-patches/commit/e3565cebd9615308cb0c11dea9c8c89e409c2f79)), closes [#1472](https://github.com/hxreborn/morphe-patches/issues/1472)
* **Film(ish):** add support for `1.2.4` ([c1e3c66](https://github.com/hxreborn/morphe-patches/commit/c1e3c6674147484421a9c62f9e754a51e9bb26f9)), closes [#1473](https://github.com/hxreborn/morphe-patches/issues/1473)
* **Habitify:** add support for `56.0.0` ([d367db7](https://github.com/hxreborn/morphe-patches/commit/d367db77ded6b90e92030bcba25c3898b54eac61)), closes [#1476](https://github.com/hxreborn/morphe-patches/issues/1476)
* **Hypic:** add support for `10.5.0` ([298b7b3](https://github.com/hxreborn/morphe-patches/commit/298b7b39a8a5312788859d4cd3445b84c8b064c3)), closes [#1477](https://github.com/hxreborn/morphe-patches/issues/1477)
* **imo:** add support for `2026.11.1041` ([5bdeaed](https://github.com/hxreborn/morphe-patches/commit/5bdeaedd459ad4a4b8baa54adb0623aebe2814e6)), closes [#1478](https://github.com/hxreborn/morphe-patches/issues/1478)
* **Liftoff:** add support for `2.18.7` ([98532f9](https://github.com/hxreborn/morphe-patches/commit/98532f9a0275ddb293e61881d30b5ee689ae2108)), closes [#1479](https://github.com/hxreborn/morphe-patches/issues/1479)
* **LocalSend:** add support for `1.19.1` ([2a8a04d](https://github.com/hxreborn/morphe-patches/commit/2a8a04d37675e181121f9f94cb50b7c6eddf04b6)), closes [#1480](https://github.com/hxreborn/morphe-patches/issues/1480)
* **MangaTime:** add support for `1.27.2` ([3002a6a](https://github.com/hxreborn/morphe-patches/commit/3002a6ad71d0a1b0221b4ae6132e876af0ac94e4)), closes [#1481](https://github.com/hxreborn/morphe-patches/issues/1481)
* **Medal:** add support for `7.8.0` ([ef0dc90](https://github.com/hxreborn/morphe-patches/commit/ef0dc90ab0c95f186f9edbc054b49e5ba25861b6)), closes [#1482](https://github.com/hxreborn/morphe-patches/issues/1482)
* **MemoNeet:** add support for `64.2` ([842e351](https://github.com/hxreborn/morphe-patches/commit/842e351b108957340fa33ccfe59c86477cf84d9c)), closes [#1483](https://github.com/hxreborn/morphe-patches/issues/1483)
* **Monet Launcher:** add support for `1.1.8` ([fdaf557](https://github.com/hxreborn/morphe-patches/commit/fdaf5573a18d23efe14085875f1a704a8060b3dd)), closes [#1484](https://github.com/hxreborn/morphe-patches/issues/1484)
* **Proton Mail:** add support for `7.12.14` ([10b181b](https://github.com/hxreborn/morphe-patches/commit/10b181b93c2455dfdf21b54d22c50fbc51777841)), closes [#1488](https://github.com/hxreborn/morphe-patches/issues/1488)

</details>

CLI: MorpheApp/morphe-cli/morphe-desktop-2.7.0-all.jar  
Patches: sashade8-ship-it/dual-vot-patches/patches-2.6.0-dualvot.8.6.0.mpp  
[Changelog](https://github.com/sashade8-ship-it/dual-vot-patches/releases/tag/v2.6.0-dualvot.8.6.0)

<details><summary>Patches release notes (v2.6.0-dualvot.8.6.0)</summary>

## Dual VoT Patches 2.6.0-dualvot.8.6.0

Stable automated update based on Morphe Patches 2.6.0.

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

Skipped:  
Gboard: jasonwu1994/Gboard-patches/patches-5.1.0.mpp
GooglePhotos: RookieEnough/De-Vanced/patches-1.6.6.mpp
Twitch: jordanwoodson/lurk-morphe-patches/patches-1.25.1.mpp  
