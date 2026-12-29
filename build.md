PowerampEqualizer: build-1035-bundle-play  
ProtonVPN: 5.22.38.0  

Non-root APK requires [MicroG-RE 8.0.1](https://github.com/MorpheApp/morphe-microg/releases/tag/8.0.1)  
MicroG-RE for arm64-v8a: [microg-8.0.1-icon-arm64-v8a.apk](https://github.com/MorpheApp/morphe-microg/releases/download/8.0.1/microg-8.0.1-icon-arm64-v8a.apk)  
Use [zygisk-detach](https://github.com/j-hc/zygisk-detach) to detach the YouTube module from Play Store  

Patches: [dual-vot-patches](https://github.com/sashade8-ship-it/dual-vot-patches)  
Builder: [morphe-module](https://github.com/murikbmx/morphe-module), based on [revanced-magisk-module](https://github.com/j-hc/revanced-magisk-module)
  
Patches: hxreborn/morphe-patches/patches-1.117.0.mpp  
[Changelog](https://github.com/hxreborn/morphe-patches/releases/tag/v1.117.0)

<details><summary>Patches release notes (v1.117.0)</summary>

## [1.117.0](https://github.com/hxreborn/morphe-patches/compare/v1.116.0...v1.117.0) (2026-12-29)

### Bug Fixes

* **AliExpress - Disable update prompts:** store device score again ([cb999e4](https://github.com/hxreborn/morphe-patches/commit/cb999e4680468d8e6ddf75048726fb3da53f71af))
* **DeepSeek, DSeek:** Custom instructions: save and send long text whole ([7af0ede](https://github.com/hxreborn/morphe-patches/commit/7af0ede8e17f3d4c0a153063cd1ef34a6f99a1a5)), closes [#1750](https://github.com/hxreborn/morphe-patches/issues/1750)
* **Duolingo - Mute character voices:** keep Step by step levels spoken ([e3687b5](https://github.com/hxreborn/morphe-patches/commit/e3687b52052470c1c6791d1ac527faad926eed53))
* **imo, imo HD:** Remove chat protection: save Privacy Chat photos and videos ([09a5a5d](https://github.com/hxreborn/morphe-patches/commit/09a5a5de9a855cccfb6b8d4c1edb5080cc654040)), closes [#1747](https://github.com/hxreborn/morphe-patches/issues/1747)
* **MovieBox - Unlock premium:** download five videos at once ([3741063](https://github.com/hxreborn/morphe-patches/commit/374106398b40a9a8ae02598159d33b468fec82cd))
* **Proton VPN, Proton VPN (F-Droid):** Hide country: fit globe on landscape tablets ([44ebdfd](https://github.com/hxreborn/morphe-patches/commit/44ebdfd40aa44d627105933f6fff85afca5778b9))
* **Shared - Patches menu:** dim dialog buttons while they are off ([2dd5105](https://github.com/hxreborn/morphe-patches/commit/2dd5105726236fb45ca4e4e200dc20d40bef8bbb))
* **Shared - Patches menu:** keep titles readable next to long values ([1a37c34](https://github.com/hxreborn/morphe-patches/commit/1a37c346bda53b74831359b5498fdf1568bd2311))
* **TeraBox - Hide home shortcuts:** name hidden icons in description ([c5a01a9](https://github.com/hxreborn/morphe-patches/commit/c5a01a92617badda48da68ce603bddb3728acfd8))
* **Viber - Remove typing privacy banner:** keep typing privacy working ([9b9aded](https://github.com/hxreborn/morphe-patches/commit/9b9aded3b1d78a918a2d3aa5bf6c43e72f69dd8f))

### New Features

* **AliExpress - Collect daily coins:** show toast after each browse task ([#1736](https://github.com/hxreborn/morphe-patches/issues/1736)) ([dd4256b](https://github.com/hxreborn/morphe-patches/commit/dd4256b721a67e1376f3477b27d7d58480553818))
* **AliExpress - Patches menu:** explain risk of three patches ([84a2ead](https://github.com/hxreborn/morphe-patches/commit/84a2eade1f2551b56a99c8e49ca6d999348e6315))
* **AliExpress:** add Fix back navigation patch ([ddbc66c](https://github.com/hxreborn/morphe-patches/commit/ddbc66cdc2f86f38fccbb64d5cfab78302969a09))
* **BeReal - Patches menu:** explain risk of three patches ([5b78fa4](https://github.com/hxreborn/morphe-patches/commit/5b78fa469f777f60f2c37ed00087120dc5ba4549))
* **botim - Disable tracking:** stop Amplitude and app event tracking ([ad3f74e](https://github.com/hxreborn/morphe-patches/commit/ad3f74e4000ab2d739c9f68e662977bf28a5d098))
* **botim:** add Remove unused permissions patch ([2ca17ca](https://github.com/hxreborn/morphe-patches/commit/2ca17cafc372fc8a2e55ee3127e030ad5f96108d))
* **DeepSeek, DSeek:** Continue in new chat: attach old chat as text file ([2da9a60](https://github.com/hxreborn/morphe-patches/commit/2da9a607586ca051f09c5618d18ff6a4b41e27d3))
* **DeepSeek, DSeek:** Patches menu: explain risk of six patches ([7b317b7](https://github.com/hxreborn/morphe-patches/commit/7b317b7b4953123b042b1fa7ae60f0fc517abd90))
* **Duolingo - Hide suggested feed posts:** keep followed people's posts ([2120c4d](https://github.com/hxreborn/morphe-patches/commit/2120c4d51d77ba66365865ce6779d43aa9fc1890))
* **Duolingo - Patches menu:** explain risk of picked puzzle pieces ([a5e0870](https://github.com/hxreborn/morphe-patches/commit/a5e08706a51bc9cb270a43a1c71fe530a2f7003d))
* **Duolingo - Skip after-lesson prompts:** add streak and league switch ([0132acf](https://github.com/hxreborn/morphe-patches/commit/0132acf55a6a37e7cf079acedeeed68a0bd59ecb))
* **Etsy:** add Show You tab patch ([0b3943b](https://github.com/hxreborn/morphe-patches/commit/0b3943bb4b911e43607f4f484f903302feb1f159))
* **Keepa - Patches menu:** explain risk of multiple accounts ([c51a6c9](https://github.com/hxreborn/morphe-patches/commit/c51a6c9c82960cf5772b2b40d0e0edfcc9378d2c))
* **Kick - AMOLED dark theme:** add menu switch ([c868674](https://github.com/hxreborn/morphe-patches/commit/c868674b78971f43919e93eced352bf0c74c1a03))
* **Kick - Remember video quality:** add menu switch ([6a73a7d](https://github.com/hxreborn/morphe-patches/commit/6a73a7d52e1971be900acd5779c5e9d947f4db7f))
* **Kick:** add Keep playing over other apps patch ([cdda586](https://github.com/hxreborn/morphe-patches/commit/cdda586798ea4a9b985be0108a9e9e81892b3743))
* **MovieBox - Unlock premium:** choose videos at once and downloader ([db34a97](https://github.com/hxreborn/morphe-patches/commit/db34a974483be06698d846edc018366e9163d584))
* **Proton Mail - Hide layout components:** hide Unread and pictures ([4c9878d](https://github.com/hxreborn/morphe-patches/commit/4c9878d4b4939f2d43d85fc6867dde83ee645095))
* **Proton VPN, Proton VPN (F-Droid):** Hide country: add touch globe and connect flight ([50b8c6d](https://github.com/hxreborn/morphe-patches/commit/50b8c6ddeb60ac33c9f2b533a1c9d14018463f4e))
* **Proton VPN, Proton VPN (F-Droid):** Hide country: animate empty map ([e1792bb](https://github.com/hxreborn/morphe-patches/commit/e1792bbec535c9fe6d30b57195e59e8d7ebd4880))
* **Proton VPN, Proton VPN (F-Droid):** add Connect on Wi-Fi patch ([742bf56](https://github.com/hxreborn/morphe-patches/commit/742bf56792baaeddeae1af4fd2602374877f81ae))
* **Proton VPN, Proton VPN (F-Droid):** add Hide country patch ([01362dd](https://github.com/hxreborn/morphe-patches/commit/01362dd19ab992cf19d650f4e11cd2050565a1ba))
* **Proton VPN, Proton VPN (F-Droid):** add Warn when VPN disconnects patch ([8894f8b](https://github.com/hxreborn/morphe-patches/commit/8894f8b1d59a7539f98d3331a0b497b6abafec12))
* **Shared - Patches menu:** expand all patches in Patch status ([b3aa2a8](https://github.com/hxreborn/morphe-patches/commit/b3aa2a8fd56a39fa427f493bac6093374469230e))
* **Shared - Patches menu:** show risk text from patch icon ([2570072](https://github.com/hxreborn/morphe-patches/commit/25700721ef2b7458777ce39955cce332ba888102))
* **TeraBox:** add Hide home feed patch ([8a7e59d](https://github.com/hxreborn/morphe-patches/commit/8a7e59d087c7c6c81c6587146ee2e48b5f57b4cc)), closes [#1748](https://github.com/hxreborn/morphe-patches/issues/1748)
* **Viber - Patches menu:** explain risk of four patches ([c074d09](https://github.com/hxreborn/morphe-patches/commit/c074d09dd00303957bfdec4d5cfe16c5e17b3a4d))
* **Wattpad:** add Keep long dashes patch ([3c1da77](https://github.com/hxreborn/morphe-patches/commit/3c1da77d3ea10e7687accfd3457bcd22c5e4fad7))

### Updated App Support

* **Viber:** add support for `29.11.2.0` ([18d427e](https://github.com/hxreborn/morphe-patches/commit/18d427e1ed66881ba0938d5c0d5c4116e5297284)), closes [#1749](https://github.com/hxreborn/morphe-patches/issues/1749)

</details>

CLI: MorpheApp/morphe-cli/morphe-desktop-2.9.0-all.jar    

Skipped:  
Gboard: jasonwu1994/Gboard-patches/patches-5.3.0.mpp
GooglePhotos: RookieEnough/De-Vanced/patches-2.0.0.mpp
Twitch: jordanwoodson/lurk-morphe-patches/patches-1.31.1.mpp
YouTube: sashade8-ship-it/dual-vot-patches/patches-2.8.0-dualvot.8.6.1.mpp  
