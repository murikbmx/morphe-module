PowerampEqualizer: build-1035-bundle-play  
ProtonVPN: 5.22.3.0  

Non-root APK requires [MicroG-RE 7.6.2](https://github.com/MorpheApp/MicroG-RE/releases/tag/7.6.2)  
MicroG-RE for arm64-v8a: [microg-7.6.2-icon-arm64-v8a.apk](https://github.com/MorpheApp/MicroG-RE/releases/download/7.6.2/microg-7.6.2-icon-arm64-v8a.apk)  
Use [zygisk-detach](https://github.com/j-hc/zygisk-detach) to detach the YouTube module from Play Store  

Patches: [dual-vot-patches](https://github.com/sashade8-ship-it/dual-vot-patches)  
Builder: [morphe-module](https://github.com/murikbmx/morphe-module), based on [revanced-magisk-module](https://github.com/j-hc/revanced-magisk-module)
  
Patches: hxreborn/morphe-patches/patches-1.107.0.mpp  
[Changelog](https://github.com/hxreborn/morphe-patches/releases/tag/v1.107.0)

<details><summary>Patches release notes (v1.107.0)</summary>

## [1.107.0](https://github.com/hxreborn/morphe-patches/compare/v1.106.0...v1.107.0) (2026-12-17)

### Bug Fixes

* **TeraBox - GmsCore support:** offer MicroG-RE sign-in in Clone app ([2c4e07d](https://github.com/hxreborn/morphe-patches/commit/2c4e07dd459c0034053a408528d704d4477ae43a)), closes [#1544](https://github.com/hxreborn/morphe-patches/issues/1544)

### New Features

* **AliExpress - Floating navigation bar:** add Material 3 style ([e241441](https://github.com/hxreborn/morphe-patches/commit/e24144128762b10d086d2609f39f2b5630f7e07a))
* **Castle:** patch builds that ship with Baidu Protect ([5165e9c](https://github.com/hxreborn/morphe-patches/commit/5165e9c84dd8e547d5cdd43ef77ddb9574109996))
* **Hidden Settings - AMOLED dark theme:** keep or dim card surfaces ([2859620](https://github.com/hxreborn/morphe-patches/commit/2859620d4744a939f645a578e80af8d4e5d900f0))
* **Outlook - Floating navigation bar:** add Material 3 style ([736dd50](https://github.com/hxreborn/morphe-patches/commit/736dd50949fb800aeecc29de434233c4b958e3b0))
* **Pepper - Floating navigation bar:** add Material 3 style ([3d7925b](https://github.com/hxreborn/morphe-patches/commit/3d7925b8bc3fb46e9c30cc9d63bcc4363c5b6943))
* **Proton Pass - Floating navigation bar:** add Material 3 style ([a861644](https://github.com/hxreborn/morphe-patches/commit/a861644095817a17d12067b038dd62780b514a30))
* **Proton VPN - Floating navigation bar:** add Material 3 style ([262ffc9](https://github.com/hxreborn/morphe-patches/commit/262ffc90e97a41e8bffde447c8b8763b5ed0c838))
* **Shared - Patches menu:** peek at previous page with back gesture ([720f312](https://github.com/hxreborn/morphe-patches/commit/720f31268b315319b5fcb05e9141cc0c61160ad7))
* **Shared - Patches menu:** show scrollbar on About pages ([a260bb8](https://github.com/hxreborn/morphe-patches/commit/a260bb8ad2cb072ec387e6a1c3375e344720312c))
* **Shared - Patches menu:** slide between pages with spring motion ([b57e38e](https://github.com/hxreborn/morphe-patches/commit/b57e38e42aa73c4a8a0ea7e7bde082bb782cbffd))
* **TradingView - Floating navigation bar:** add Material 3 style ([03588e4](https://github.com/hxreborn/morphe-patches/commit/03588e44132892c2ad85811a692ce6e49f4250dd))
* **Viber - Disable AI features:** hide ChatGPT replies until tapped ([ead3c7f](https://github.com/hxreborn/morphe-patches/commit/ead3c7f836e63ab2917487ef86cde3c24201a356)), closes [#1457](https://github.com/hxreborn/morphe-patches/issues/1457)
* **Viber - Floating navigation bar:** add Material 3 style ([3953283](https://github.com/hxreborn/morphe-patches/commit/39532835d7f076a6a24dffcbeeab90752a2d244a))
* **Viber - Show who called in groups:** label missed and answered calls ([a4c6a90](https://github.com/hxreborn/morphe-patches/commit/a4c6a9010937c856c4b562158f38ff3fa5897005)), closes [#1516](https://github.com/hxreborn/morphe-patches/issues/1516)
* **VPN Super - GmsCore support:** sign in with Google ([1042eb6](https://github.com/hxreborn/morphe-patches/commit/1042eb641ead6f5144ad005d86d57622b9fd8ba8)), closes [#1541](https://github.com/hxreborn/morphe-patches/issues/1541)
* **VPN Super - Hide setup banner:** clear Finish your setup from home ([bb1d6a4](https://github.com/hxreborn/morphe-patches/commit/bb1d6a4692fe7ccaf1075b99d7abe10e7c4fd01c)), closes [#1541](https://github.com/hxreborn/morphe-patches/issues/1541)

### Updated App Support

* **Castle:** add support for `2.1.4` ([dc1d845](https://github.com/hxreborn/morphe-patches/commit/dc1d845694b2bf9b8d29308cc2e6db6c97e828ac)), closes [#1522](https://github.com/hxreborn/morphe-patches/issues/1522)
* **Symfonium:** add support for `16.0.0` ([6d66bc6](https://github.com/hxreborn/morphe-patches/commit/6d66bc6ad6fc66ec1412e0ff80431c504d0c7d8f)), closes [#1542](https://github.com/hxreborn/morphe-patches/issues/1542)
* **zFont 3 - Emoji & Font Changer:** add support for `3.9.2.5-sideload` ([af540a9](https://github.com/hxreborn/morphe-patches/commit/af540a93ca1c6b58f922fc1d05986af617e8328d)), closes [#1543](https://github.com/hxreborn/morphe-patches/issues/1543)

</details>

CLI: MorpheApp/morphe-cli/morphe-desktop-2.7.0-all.jar    

Skipped:  
Gboard: jasonwu1994/Gboard-patches/patches-5.1.0.mpp
GooglePhotos: RookieEnough/De-Vanced/patches-1.6.6.mpp
Twitch: jordanwoodson/lurk-morphe-patches/patches-1.25.1.mpp
YouTube: sashade8-ship-it/dual-vot-patches/patches-2.6.0-dualvot.8.6.0.mpp  
