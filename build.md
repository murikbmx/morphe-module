Gboard: 18.8.3.1022711984-release-arm64-v8a  
PowerampEqualizer: build-1035-bundle-play  
ProtonVPN: 5.22.3.0  
Twitch: 32.4.0  

Non-root APK requires [MicroG-RE 7.6.0](https://github.com/MorpheApp/MicroG-RE/releases/tag/7.6.0)  
MicroG-RE for arm64-v8a: [microg-7.6.0-icon-arm64-v8a.apk](https://github.com/MorpheApp/MicroG-RE/releases/download/7.6.0/microg-7.6.0-icon-arm64-v8a.apk)  
Use [zygisk-detach](https://github.com/j-hc/zygisk-detach) to detach the YouTube module from Play Store  

Patches: [dual-vot-patches](https://github.com/sashade8-ship-it/dual-vot-patches)  
Builder: [morphe-module](https://github.com/murikbmx/morphe-module), based on [revanced-magisk-module](https://github.com/j-hc/revanced-magisk-module)
  
Patches: hxreborn/morphe-patches/patches-1.102.0.mpp  
[Changelog](https://github.com/hxreborn/morphe-patches/releases/tag/v1.102.0)

<details><summary>Patches release notes (v1.102.0)</summary>

## [1.102.0](https://github.com/hxreborn/morphe-patches/compare/v1.101.0...v1.102.0) (2026-12-10)

### Bug Fixes

* **AliExpress - Floating navigation bar:** apply to AppGallery 8.180.1 ([866adb0](https://github.com/hxreborn/morphe-patches/commit/866adb0381a47b0a6686b4a97c0b04ee84623057))
* **imo - Remove chat protection:** copy and forward Privacy Chat texts ([506603d](https://github.com/hxreborn/morphe-patches/commit/506603dbf12eda5e8ff50ae5ec402f990e0eb2b0))
* **LocalSend - Patches menu in Settings:** work with any patch selection ([8dd9f09](https://github.com/hxreborn/morphe-patches/commit/8dd9f099fc10a93a86a1ca5642dd27de06a3269d))
* **LocalSend - Share over hotspot:** shorten patch name ([9f3d7cd](https://github.com/hxreborn/morphe-patches/commit/9f3d7cd736ba7ba2dd09c196c8cf3a91f5de55b1))
* **Patreon:** offer `126.48.0.15` on Android 8 and 9 ([242caf9](https://github.com/hxreborn/morphe-patches/commit/242caf9d9400380d76eed7ca4f61aa5ed253be08))
* **Patreon:** remove `126.46.0.14` app target ([c9f3b95](https://github.com/hxreborn/morphe-patches/commit/c9f3b95052c2d1585d9e0b65f32bab6f1571a605))
* **Pepper - Remove deal link identifiers:** clean shared deal links ([d514b0a](https://github.com/hxreborn/morphe-patches/commit/d514b0a40192da4649731fcb3f29228cc9bcb799))
* **Pepper:** offer `8.22.05` from Android 8 ([6436143](https://github.com/hxreborn/morphe-patches/commit/6436143f9d51ec118ce1f8b0f9ed2e0764c7e45d))
* **Proton VPN - Pause VPN:** crash on launch with GitHub APK 5.22.3.0 ([18a9cda](https://github.com/hxreborn/morphe-patches/commit/18a9cdab9b0cfa2d2a8f34968868b05abeb71fc0))
* **Viber:** remove experimental tag from `29.6.0.0` ([a813e44](https://github.com/hxreborn/morphe-patches/commit/a813e44e0d84082c07750ebe7b512fa3954f5c95))

### New Features

* **imo:** add support for imo HD ([3640b8c](https://github.com/hxreborn/morphe-patches/commit/3640b8c233baea2c652289b4bdcc414c7a858b81)), closes [#1391](https://github.com/hxreborn/morphe-patches/issues/1391)
* **LocalSend - Fix file and folder picker:** stop errors on phones, TVs ([2f7dce9](https://github.com/hxreborn/morphe-patches/commit/2f7dce9ed3d85fd4d70d091d483ef90508c4951e))
* **LocalSend - Keep screen on during transfers:** stop screen timeout ([3d8a2e6](https://github.com/hxreborn/morphe-patches/commit/3d8a2e6cdc8af207ed9744e2fd5b4040dc640304))
* **LocalSend - Notify on received files:** open file from notification ([1954a8f](https://github.com/hxreborn/morphe-patches/commit/1954a8f7abdb9ded84cf64da8bf2c7dd23b22b13))
* **LocalSend - Overwrite files with same name:** skip numbered copies ([9a4bdd5](https://github.com/hxreborn/morphe-patches/commit/9a4bdd5cf9e5d339eaa9ccb76559868f4713b25d))
* **LocalSend - Patches menu in Settings:** add hxreborn patches row ([38c5bd7](https://github.com/hxreborn/morphe-patches/commit/38c5bd795967511c13c7da8600847e872f2cb117))
* **LocalSend - Receive with screen off:** add tile and stop-time notice ([cb5ef81](https://github.com/hxreborn/morphe-patches/commit/cb5ef818812220dfc0f857eeac9dc00da47297bb))
* **LocalSend - Share over hotspot, no Wi-Fi needed:** add join QR code ([47f5191](https://github.com/hxreborn/morphe-patches/commit/47f51916cd1c9763c9f0e7ad3ae32b473749160e))
* **LocalSend - Share text and clipboard:** add menu entry and shortcut ([0d9bf67](https://github.com/hxreborn/morphe-patches/commit/0d9bf67b0e0e7d2e81cb2be59334b89f73b5d677))
* **LocalSend - Show all network addresses:** list port and interface ([657db57](https://github.com/hxreborn/morphe-patches/commit/657db5761f64c8d1e6ecc392823ab952d0b201f7))
* **LocalSend - Show full IP addresses:** replace [#tags](https://github.com/hxreborn/morphe-patches/issues/tags) on Receive tab ([a1f4aef](https://github.com/hxreborn/morphe-patches/commit/a1f4aef1fa195decf2d8e445fd666f0cdb10e486))
* **Monet - Increase displayed cards limit:** show up to 100 per row ([32464e7](https://github.com/hxreborn/morphe-patches/commit/32464e72b852a4008bef2626e9d179b140fd2436))
* **Pepper - Exact times:** show dates instead of relative times ([b193ec8](https://github.com/hxreborn/morphe-patches/commit/b193ec89cc2f78929635d254e50f83aa64871b37))
* **Pepper - Filter deals:** hide deals matching your own rules ([6ff7c27](https://github.com/hxreborn/morphe-patches/commit/6ff7c277b733d0e958b2496caaf25cd53cd4dd0c))
* **Pepper - Show price with shipping:** add total next to shipping cost ([dbbd156](https://github.com/hxreborn/morphe-patches/commit/dbbd1568384ab88d70f9ce9d17dca13c40ecd1c9))
* **Perplexity:** hide mode and voice buttons separately ([53b8a27](https://github.com/hxreborn/morphe-patches/commit/53b8a2737e1614669bb9b9c0f6b12455e070a0b1)), closes [#1390](https://github.com/hxreborn/morphe-patches/issues/1390)

### Updated App Support

* **Athan:** add support for `11.0.9` ([bc4d190](https://github.com/hxreborn/morphe-patches/commit/bc4d1908ff2a3ccfeeabcd391c2e2b163b1fe6a5))
* **Liftoff:** add support for `2.18.6` ([302d653](https://github.com/hxreborn/morphe-patches/commit/302d6535b77ed56f03a4d5829d21b6f4aebcac6f))
* **Magic Earth:** add support for `7.1.26.47.015A35DD.EB1E568B5` ([ccaf571](https://github.com/hxreborn/morphe-patches/commit/ccaf571cd1b4cb3fb72e2c14ec74e582e8dfa032))
* **MangaTime:** add support for `1.27.0` ([c7cb114](https://github.com/hxreborn/morphe-patches/commit/c7cb1147535829a05c49312819931d3d48f1c830))
* **MBC Shahid:** add support for `8.14.0` ([8c4dcac](https://github.com/hxreborn/morphe-patches/commit/8c4dcac5c2c45577ef0539c0be0b27b5396bd109))
* **Medal:** add support for `7.7.2` ([c20ac96](https://github.com/hxreborn/morphe-patches/commit/c20ac966376ac46354703eb8d6b1cce50abb9c7f))
* **Monet Launcher:** add support for `1.1.6` ([9b5e343](https://github.com/hxreborn/morphe-patches/commit/9b5e3438b8f87b9e57acd51fbdc749799e761643))
* **MyScript Math:** add support for `2.0.2` ([622f7a5](https://github.com/hxreborn/morphe-patches/commit/622f7a5254953d0597d13c777976586c398a23c9))
* **Nextdoor:** add support for `5.41.7` ([8cfcb0f](https://github.com/hxreborn/morphe-patches/commit/8cfcb0f66c397e12868b2ed598e11966852128e5))
* **Notesnook:** add support for `3.4.18` ([0fb6d5a](https://github.com/hxreborn/morphe-patches/commit/0fb6d5ac06e46abb50d45df4fc6e45be53f4981a))
* **One4Home Launcher:** add support for `0.5.278` ([09b560d](https://github.com/hxreborn/morphe-patches/commit/09b560d19209249c6b78d3967206eacdf07d8a53))
* **Opal:** add support for `4.22.0` ([ad894d7](https://github.com/hxreborn/morphe-patches/commit/ad894d7a3534eb219760333df789ebc9b4e337ef))
* **Pepper:** add support for `8.23.02` ([ace6e44](https://github.com/hxreborn/morphe-patches/commit/ace6e441bfff6a4e0ad41b1c0c8f3ccc606a2eb0))
* **Photone:** add support for `1.6.0` ([8128791](https://github.com/hxreborn/morphe-patches/commit/81287910d44718b8688138344a6c6d21c97351b7))
* **Proton Pass:** add support for the F-Droid build of `1.43.0` ([845fec7](https://github.com/hxreborn/morphe-patches/commit/845fec78ec02e0d809c08a69778290e755ea24e7))
* **Proton VPN:** add support for the F-Droid build of `5.22.3.0` ([e2b1f40](https://github.com/hxreborn/morphe-patches/commit/e2b1f402e681a42ea280a759f15ca6de2d76c0b0))
* **Psiphon:** add support for `2.5.18` ([c96bfd2](https://github.com/hxreborn/morphe-patches/commit/c96bfd2cf16fd6b698781d16ba84d0a1fbc530fb))
* **Quick Cursor:** add support for `3.4.3` ([b07f396](https://github.com/hxreborn/morphe-patches/commit/b07f39653322691a34b120fe19180c78806de2ea))
* **RateGlance:** add support for `1.19.4` ([6990f8d](https://github.com/hxreborn/morphe-patches/commit/6990f8d9215f312e84866a96c4161dc9fdfe7155))
* **Ridmik Keyboard:** add support for `21.1.0` ([c125d81](https://github.com/hxreborn/morphe-patches/commit/c125d816dc7222453349cc06e7c9626727209981))
* **Rubber Bands:** add support for `4.0` ([1023a7f](https://github.com/hxreborn/morphe-patches/commit/1023a7f0e3290b79924e131d8c6795ef13ddfaef))
* **Serializd:** add support for `1.1003` ([a0edccb](https://github.com/hxreborn/morphe-patches/commit/a0edccb12e8706b479c1dbd1fc4f99be1073315b))
* **Showly:** add support for `3.73.0` ([1b416e6](https://github.com/hxreborn/morphe-patches/commit/1b416e65721b15823223ef0deaed7f94d590cf17))
* **Sygic:** add support for `26.7.2-123554` ([44fcf9e](https://github.com/hxreborn/morphe-patches/commit/44fcf9ece613c18f3872b3c3e272a1b51e4e302d))
* **The Wonder Weeks - Baby Leaps:** add support for `14.0.3` ([7b35ecc](https://github.com/hxreborn/morphe-patches/commit/7b35eccc24b1caa07b048e3192407d83d75fd42a))
* **Trainline:** add support for `445.0.0.187228` ([74c1a98](https://github.com/hxreborn/morphe-patches/commit/74c1a985c6db4d5b107fbe69f3cfea680a3047a3))
* **ULTIMEA:** add support for `1.4.5` ([9e685d2](https://github.com/hxreborn/morphe-patches/commit/9e685d22ffd3c03962b83942653563b6ecbd5b4b))
* **Video MP3 Converter:** add support for `2.8.2` ([a424377](https://github.com/hxreborn/morphe-patches/commit/a424377dccea99f31ece9890a127627877be4428))
* **VoCat - My Own Vocabulary:** add support for `5.2.4` ([4fadde6](https://github.com/hxreborn/morphe-patches/commit/4fadde6044254ca7f41ea751dcf2ee7381745ec0))
* **vpnify:** add support for `2.3.1` ([89ef039](https://github.com/hxreborn/morphe-patches/commit/89ef0393f168bbb0ddd7ed41bd9fe31e381f38b5))
* **Wattpad:** add support for `11.45.0` ([be280f8](https://github.com/hxreborn/morphe-patches/commit/be280f843291d945f15c0e7a2976e39cddc47fa3))
* **Write It! - Learn Languages:** add support for `2026.11.7` ([6ff7169](https://github.com/hxreborn/morphe-patches/commit/6ff71696401f1d0379a511af4fcea937f25d843e))
* **Xianyu:** add support for `7.29.52.2` ([7378932](https://github.com/hxreborn/morphe-patches/commit/7378932ebe52a217fef67b548818578d3213dee4))
* **Yi iot:** add support for `5.2.3_20261208` ([1069dde](https://github.com/hxreborn/morphe-patches/commit/1069ddec03d633a3ea60875583408de1ff13dc9e))

</details>

Patches: jasonwu1994/Gboard-patches/patches-5.0.1.mpp  
[Changelog](https://github.com/jasonwu1994/Gboard-patches/releases/tag/v5.0.1)

<details><summary>Patches release notes (v5.0.1)</summary>

### 🐛 Bug Fixes

* **Gboard:** `AI Writing Tools`: fix every writing tool showing "Can't use this tool right now" when the Gboard server backend is selected.
* **Gboard:** `Inline Suggestions`: fix the gray inline completion still not appearing after **Text correction > Smart Compose** is turned on.
* **Gboard:** `Signature Bypass`: fix the landscape keyboard on Android 15 and later leaving an empty strip beside the camera cutout.
* **Gboard:** **Frosted Glass**: fix the keyboard losing the Frosted Glass effect after switching to one-handed mode.
  * The empty area beside the keyboard is now tinted too, without drawing the keyboard body's border.
  * The side buttons now follow **Key transparency** like the keys.
  * Full-width keyboards keep the theme's rounded corners.

### 🐛 修復

* **Gboard:** `AI Writing Tools`：修復選擇 Gboard 伺服器後端時，所有寫作工具都顯示「目前無法使用這個工具」的問題。
* **Gboard:** `Inline Suggestions`：修復開啟**修正和建議 > 智慧撰寫**後，仍不會出現灰色自動完成文字的問題。
* **Gboard:** `Signature Bypass`：修復 Android 15 以上的橫向鍵盤，在相機挖孔旁留下一條空白的問題。
* **Gboard:** **磨砂玻璃**：修復切換到單手模式後，鍵盤失去磨砂玻璃效果的問題。
  * 鍵盤旁的空白區域會一起著色，但不會畫出鍵盤本體的邊框。
  * 側邊按鈕會跟按鍵一樣，套用**按鍵透明度**。
  * 一般寬度的鍵盤會保留主題的圓角。

</details>

CLI: MorpheApp/morphe-cli/morphe-desktop-2.6.3-all.jar  
Patches: jordanwoodson/lurk-morphe-patches/patches-1.25.0.mpp  
[Changelog](https://github.com/jordanwoodson/lurk-morphe-patches/releases/tag/v1.25.0)

<details><summary>Patches release notes (v1.25.0)</summary>

## [1.25.0](https://github.com/jordanwoodson/lurk-morphe-patches/compare/v1.24.0...v1.25.0) (2026-12-10)

### Kick

#### 🚀 Updated App Support

* support Kick 40.35.9 ([6de7856](https://github.com/jordanwoodson/lurk-morphe-patches/commit/6de785621fb4b7814c9f37a23b154de7d04a1ffc))

### Rumble

#### 🚀 Updated App Support

* support Rumble 3.25.0 ([70f365a](https://github.com/jordanwoodson/lurk-morphe-patches/commit/70f365aeebc91deffa2830408cb9f7872d1d155b))

### Twitch

#### ✨ New Features

* **Audio button in picture-in-picture** closes the window and keeps the stream playing ([5497e11](https://github.com/jordanwoodson/lurk-morphe-patches/commit/5497e11253ec7432b129ce495c99df67edfca07a))

#### 🚀 Updated App Support

* support Twitch 32.4.0 ([9ee9140](https://github.com/jordanwoodson/lurk-morphe-patches/commit/9ee91403feffdb4baa732d1ca45ccf430cecc199))

</details>  

Skipped:  
GooglePhotos: RookieEnough/De-Vanced/patches-1.6.6.mpp
YouTube: sashade8-ship-it/dual-vot-patches/patches-2.5.0-dualvot.8.6.0.mpp  

Без изменений, перенесено из релиза 64:  
- googlephotos-devanced-module-v7.92.0.977185651-arm64-v8a-1.6.6.zip  
- googlephotos-devanced-v7.92.0.977185651-arm64-v8a-1.6.6-non-root.apk  
- googlephotos-devanced-v7.92.0.977185651-arm64-v8a-1.6.6-root.apk  
- youtube-dualvot-module-v21.35.448-arm64-v8a-2.5.0-dualvot.8.6.0.zip  
- youtube-dualvot-v21.35.448-arm64-v8a-2.5.0-dualvot.8.6.0-non-root.apk  
- youtube-dualvot-v21.35.448-arm64-v8a-2.5.0-dualvot.8.6.0-root.apk  
