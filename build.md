YouTube: 21.35.448  
Default Morphe settings for YouTube:  
- morphe_header_logo = PREMIUM
- morphe_hide_end_screen_cards = true
- morphe_hide_end_screen_suggested_video = true
- morphe_shorts_autoplay = true
- morphe_shorts_quality_default_wifi = 1080
- morphe_video_quality_default_wifi = 1080  

Non-root APK requires [MicroG-RE 7.4.0](https://github.com/MorpheApp/MicroG-RE/releases/tag/7.4.0)  
MicroG-RE for arm64-v8a: [microg-7.4.0-icon-arm64-v8a.apk](https://github.com/MorpheApp/MicroG-RE/releases/download/7.4.0/microg-7.4.0-icon-arm64-v8a.apk)  
Root APK (*-root.apk): original package name, no MicroG (YouTube: no stream spoofing). Full apk with native libs, install it in place of the original app with root  
Use [zygisk-detach](https://github.com/j-hc/zygisk-detach) to detach the YouTube module from Play Store  

Patches: [dual-vot-patches](https://github.com/sashade8-ship-it/dual-vot-patches)  
Builder: [morphe-module](https://github.com/murikbmx/morphe-module), based on [revanced-magisk-module](https://github.com/j-hc/revanced-magisk-module)
  
Patches: sashade8-ship-it/dual-vot-patches/patches-2.5.0-dualvot.8.6.0.mpp  
[Changelog](https://github.com/sashade8-ship-it/dual-vot-patches/releases/tag/v2.5.0-dualvot.8.6.0)

<details><summary>Patches release notes (v2.5.0-dualvot.8.6.0)</summary>

## Dual VoT Patches 2.5.0-dualvot.8.6.0

Based on Morphe Patches 2.5.0.

- One MPP with the official Morphe translator and Yandex voice-over.
- Isolated Yandex settings, resources and test dependencies to reduce upstream merge conflicts.
- Preserved existing settings and separate translator controls.
- Hardened update validation and publication for Stable and Dev.

</details>

CLI: MorpheApp/morphe-cli/morphe-desktop-2.6.3-all.jar    

Skipped:  
Gboard: jasonwu1994/Gboard-patches/patches-4.7.0.mpp
GooglePhotos: RookieEnough/De-Vanced/patches-1.6.6.mpp
PowerampEqualizer: hxreborn/morphe-patches/patches-1.97.0.mpp
ProtonVPN: hxreborn/morphe-patches/patches-1.97.0.mpp  

Без изменений, перенесено из релиза 55:  
- gboard-wu-v18.5.4.993608717-release-arm64-v8a-4.7.0.apk  
- googlephotos-devanced-module-v7.92.0.977185651-arm64-v8a-1.6.6.zip  
- googlephotos-devanced-v7.92.0.977185651-arm64-v8a-1.6.6-non-root.apk  
- googlephotos-devanced-v7.92.0.977185651-arm64-v8a-1.6.6-root.apk  
- proton-vpn-hxreborn-v5.22.3.0-all-1.97.0.apk  
