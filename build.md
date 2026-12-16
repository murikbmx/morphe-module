PowerampEqualizer: build-1035-bundle-play  
ProtonVPN: 5.22.3.0  

Non-root APK requires [MicroG-RE 7.6.2](https://github.com/MorpheApp/MicroG-RE/releases/tag/7.6.2)  
MicroG-RE for arm64-v8a: [microg-7.6.2-icon-arm64-v8a.apk](https://github.com/MorpheApp/MicroG-RE/releases/download/7.6.2/microg-7.6.2-icon-arm64-v8a.apk)  
Use [zygisk-detach](https://github.com/j-hc/zygisk-detach) to detach the YouTube module from Play Store  

Patches: [dual-vot-patches](https://github.com/sashade8-ship-it/dual-vot-patches)  
Builder: [morphe-module](https://github.com/murikbmx/morphe-module), based on [revanced-magisk-module](https://github.com/j-hc/revanced-magisk-module)
  
Patches: hxreborn/morphe-patches/patches-1.106.0.mpp  
[Changelog](https://github.com/hxreborn/morphe-patches/releases/tag/v1.106.0)

<details><summary>Patches release notes (v1.106.0)</summary>

## [1.106.0](https://github.com/hxreborn/morphe-patches/compare/v1.105.0...v1.106.0) (2026-12-16)

### Bug Fixes

* **Apk Extractor - AMOLED dark theme:** lift menus and dialogs off black ([76fb37e](https://github.com/hxreborn/morphe-patches/commit/76fb37e0a363e5168a61048f6b2c6998d9ce051c))
* **Apk Extractor - AMOLED dark theme:** show pure black from app start ([325c075](https://github.com/hxreborn/morphe-patches/commit/325c075f9e2079eeee4279cd4b95eefacf8e2b3a))
* **Clip Studio Paint - Lower Android requirement:** run 5.2.0 and 5.2.1 ([c8d9c7f](https://github.com/hxreborn/morphe-patches/commit/c8d9c7f321bf7a3c83aec1b4f6a22ebc438f5657)), closes [#1535](https://github.com/hxreborn/morphe-patches/issues/1535)
* **ReadEra - Read chapter aloud:** apply to 2300 ([205313e](https://github.com/hxreborn/morphe-patches/commit/205313e489a878052627ac2163355b580e999b25))
* **Shared - Floating navigation bar:** open settings page in every app ([7addb52](https://github.com/hxreborn/morphe-patches/commit/7addb52a66d07b076d15c1168cf694ac944eb21a))

### New Features

* **All Video Player App - Start without subtitles:** hide default subs ([abb8d3e](https://github.com/hxreborn/morphe-patches/commit/abb8d3ec996e85d4dc192399c9442a67b82f7479)), closes [#1521](https://github.com/hxreborn/morphe-patches/issues/1521)
* **DeepSeek - AMOLED dark theme:** turn chat and drawer pages black ([c539e0c](https://github.com/hxreborn/morphe-patches/commit/c539e0c65912ac6262a7fcae426c87f15b56d3c6))
* **DeepSeek - Animated reply text wave:** sweep light across chat text ([cd7ecef](https://github.com/hxreborn/morphe-patches/commit/cd7ecef9c47964c7e446993fd35edc5ce3402c0f))
* **DeepSeek - Attach long pasted text as a file:** upload long pastes ([205c19e](https://github.com/hxreborn/morphe-patches/commit/205c19ec32a83141d3d7c53b5363dbdc4436918c))
* **DeepSeek - Chat wallpaper:** show your own picture behind chats ([94df7a9](https://github.com/hxreborn/morphe-patches/commit/94df7a9b18498df95f3c6497ed9667fb3c24032e))
* **DeepSeek - Choose launcher icon:** add blue dark and black icons ([cb83799](https://github.com/hxreborn/morphe-patches/commit/cb837994acd46b2375c278b659c3b6e89fd144a8))
* **DeepSeek - Clear old cached images:** free storage from stale images ([0b9655a](https://github.com/hxreborn/morphe-patches/commit/0b9655ab7166cd93c594131f051d020c593cbbbe))
* **DeepSeek - Continue paused replies automatically:** finish replies ([6db3c2b](https://github.com/hxreborn/morphe-patches/commit/6db3c2b21d84bccd7390e2986470ce70161a96e3))
* **DeepSeek - Copy reply as Markdown:** keep headings and code ([a6fb42a](https://github.com/hxreborn/morphe-patches/commit/a6fb42aea1ec16ba1fd35aa3d4214b6e7af73f9b))
* **DeepSeek - Copy reply reasoning:** copy thinking text from replies ([2ab358a](https://github.com/hxreborn/morphe-patches/commit/2ab358acaafdb49c7dcb0c22627966a2b8ba5ab9))
* **DeepSeek - Custom accent color:** pick a color for buttons and chips ([fc58c4e](https://github.com/hxreborn/morphe-patches/commit/fc58c4e1bbed39cc6653d30fa839be587ef3ef22))
* **DeepSeek - Custom assistant avatar:** show a whale or your picture ([f892426](https://github.com/hxreborn/morphe-patches/commit/f8924262c9e955dd56ecdb8ece15e117c5607468))
* **DeepSeek - Custom home greeting:** show your own text on chat home ([67c46df](https://github.com/hxreborn/morphe-patches/commit/67c46df1d54deecad4006828731be1af2e1c17f0))
* **DeepSeek - Custom instructions:** add your text to new chat starts ([3284eee](https://github.com/hxreborn/morphe-patches/commit/3284eee2d4e9546b58fa7970845db8eb4f8040ee))
* **DeepSeek - Custom user message color:** pick your own bubble colors ([edac654](https://github.com/hxreborn/morphe-patches/commit/edac654c1cf301fa2cedbae6e0f34bdb7a9da3f9))
* **DeepSeek - Disable root checks:** report no su or Magisk traces ([84425e9](https://github.com/hxreborn/morphe-patches/commit/84425e9af9084c2671db774578744fa06fddbd52))
* **DeepSeek - Disable tracking:** skip AppLog and APMPlus analytics ([852841d](https://github.com/hxreborn/morphe-patches/commit/852841db5ca37e3a2838b8c0a42dff0bdd532b53))
* **DeepSeek - Disable update prompts:** update only from Settings ([70991c7](https://github.com/hxreborn/morphe-patches/commit/70991c7e9fc412a0a8725bd07b4f95e8df07f09b))
* **DeepSeek - Emoji rain on keywords:** drop emoji on your words ([da6f4c6](https://github.com/hxreborn/morphe-patches/commit/da6f4c6d0004b8426f8f9a47287afb83d4d29bd0))
* **DeepSeek - Export chat database backup:** save chats to a zip file ([b13ed10](https://github.com/hxreborn/morphe-patches/commit/b13ed108aa78e52795a2aac5bed559e6113f5e2f))
* **DeepSeek - GmsCore support:** run on phones without Google services ([484c0a0](https://github.com/hxreborn/morphe-patches/commit/484c0a065bbfbeec73c5687e9ce027ca018da574))
* **DeepSeek - Keep chats out of model training:** turn off data sharing ([e604ed1](https://github.com/hxreborn/morphe-patches/commit/e604ed1685ee2c62e161884cd8681e3237f7643c))
* **DeepSeek - Lift attachment limits:** accept more and larger files ([01779be](https://github.com/hxreborn/morphe-patches/commit/01779be34f4640e7c9060b75667b5327deb0ce4d))
* **DeepSeek - Lift edit and regenerate limits:** redo past the cap ([ca3b63b](https://github.com/hxreborn/morphe-patches/commit/ca3b63b8337cf18c071a7c54acf321cc51d5cb56))
* **DeepSeek - Open patches from sign-in:** set up before signing in ([f87d4e0](https://github.com/hxreborn/morphe-patches/commit/f87d4e00a6c3bb33efdf8d4ac0162107bd74ef1f))
* **DeepSeek - Pause patches after a crash:** reopen stock with a notice ([6c12a28](https://github.com/hxreborn/morphe-patches/commit/6c12a284d7ab78075e3f61c9cc21f7278add8c71))
* **DeepSeek - Remove attachment prompt suggestions:** keep input clear ([a4e1c58](https://github.com/hxreborn/morphe-patches/commit/a4e1c58f0b5ec29f20b7c3fa4012e642dee66fb2))
* **DeepSeek - Remove model switch suggestions:** keep chat input clear ([2b5ac8c](https://github.com/hxreborn/morphe-patches/commit/2b5ac8c2291637a5d3368c842ffb937083e2ee0d))
* **DeepSeek - Save chat as Markdown file:** keep chats as text files ([0a216c3](https://github.com/hxreborn/morphe-patches/commit/0a216c3cd61cde0589b518f427ef9cd735130764))
* **DeepSeek - Show chat statistics:** count stored chats and messages ([226d501](https://github.com/hxreborn/morphe-patches/commit/226d5017bd63e7d2873fede93489afa2e314db26))
* **DeepSeek - Show copy button on code in reasoning:** copy text blocks ([32993fd](https://github.com/hxreborn/morphe-patches/commit/32993fd39dcaac918a0589ceab4c5f8c77f20cd2))
* **DeepSeek - Show Expert and Vision models:** list both in the picker ([0ba6338](https://github.com/hxreborn/morphe-patches/commit/0ba63383005e840b8f00bd1a0866817709eafa68))
* **DeepSeek - Show message details:** see when each message was sent ([bb67aa9](https://github.com/hxreborn/morphe-patches/commit/bb67aa98eb1216a7546cf1e1051560a6c7e0c883))
* **DeepSeek - Show standard home greeting:** get one steady chat title ([1eb503c](https://github.com/hxreborn/morphe-patches/commit/1eb503c78fc49322436ddf6549ccab91265dd4b4))
* **DeepSeek - Spinning home whale logo:** set how fast the whale turns ([b658160](https://github.com/hxreborn/morphe-patches/commit/b658160d49f68d8a36b39d0fc530faec37b8c62a))
* **DeepSeek - Swipe to open settings:** reach settings from chats ([10679d9](https://github.com/hxreborn/morphe-patches/commit/10679d91d4daa851d7bfeb5eba63b74e31f526de))
* **DeepSeek - Text math and search defaults:** set math and web search ([f1c4c65](https://github.com/hxreborn/morphe-patches/commit/f1c4c65251ffd73283b071e36c91bb5c740d1a6a))
* **DeepSeek - Voice input timing and bitrate:** tune hold and silence ([57f783e](https://github.com/hxreborn/morphe-patches/commit/57f783e7b697a8bc38853ca71c3e587b7fcbeb61))
* **Disable Play Store updates:** hide patched apps from Play updates ([9495468](https://github.com/hxreborn/morphe-patches/commit/94954686664b0ae17a5d7d29a9223bdf9440f805)), closes [#1534](https://github.com/hxreborn/morphe-patches/issues/1534)
* **Hidden Settings - AMOLED dark theme:** add patches row to Settings ([4d2222c](https://github.com/hxreborn/morphe-patches/commit/4d2222cf5ea7763c4cc815d27784d9363c1f8d05)), closes [#1523](https://github.com/hxreborn/morphe-patches/issues/1523)
* **Hidden Settings - AMOLED dark theme:** add switch to patches menu ([d04fff3](https://github.com/hxreborn/morphe-patches/commit/d04fff31710521483bccec39c7bed1a9f60c6599)), closes [#1523](https://github.com/hxreborn/morphe-patches/issues/1523)
* **Pepper - Start on Alerts tab:** show saved keyword alerts at launch ([5abe133](https://github.com/hxreborn/morphe-patches/commit/5abe133173d5a4016e24261b8a59842b09a7b746)), closes [#1525](https://github.com/hxreborn/morphe-patches/issues/1525)
* **ReadEra - Clock and battery page indicators:** show time or battery ([5c82ebb](https://github.com/hxreborn/morphe-patches/commit/5c82ebbdfa721caa20aab2ea79c54d882c30ff1c))
* **ReadEra - Import log-named text files:** list books in logs folders ([d4ee54c](https://github.com/hxreborn/morphe-patches/commit/d4ee54c8f6a59e73272f70857ec20a33b006c9d1))
* **ReadEra - More sleep timer choices:** add 1 to 60 minute timer ([80c7210](https://github.com/hxreborn/morphe-patches/commit/80c7210df4243baa2acb85c2ab8f7a510bc07fc9))
* **ReadEra - Pause Read aloud for short sounds:** resume after alerts ([6677e9e](https://github.com/hxreborn/morphe-patches/commit/6677e9e2c2368c88bd1609229d84c97c0f420892))
* **ReadEra - Quotes and notes section:** share listed quotes at once ([8c3da04](https://github.com/hxreborn/morphe-patches/commit/8c3da043cfee04bc4e7c3e61539dd520a456e13d))
* **ReadEra - Read aloud notification controls:** add sleep timer button ([116b224](https://github.com/hxreborn/morphe-patches/commit/116b224b9606ad5f61fa02c6f9ec2e9384f82805))
* **ReadEra - Search bookmarks and quotes:** filter rows as you type ([8fa7920](https://github.com/hxreborn/morphe-patches/commit/8fa792046a360b988f68060408a374551656ed29))
* **ReadEra - Spoken sentence highlight color:** add five color presets ([1b236c6](https://github.com/hxreborn/morphe-patches/commit/1b236c69e3ee8a2ab7bfac823d55af81d182337d))
* **ReadEra - Stop Read aloud at book end:** clear playback notification ([0cdbfc1](https://github.com/hxreborn/morphe-patches/commit/0cdbfc1024b047ed6bdf64619e6c72ad79c72c53))
* **TeraBox - Hide pending backup card:** show Upload records at top ([2a0a174](https://github.com/hxreborn/morphe-patches/commit/2a0a1740d71b262b53e2c1aa6b4fdcd5ebc3a5e1)), closes [#1526](https://github.com/hxreborn/morphe-patches/issues/1526)

### Updated App Support

* **Audible:** add support for `26.49.03` ([d44b6af](https://github.com/hxreborn/morphe-patches/commit/d44b6af2ef22ac8274388dd0d8b4ea260e36ae05)), closes [#1460](https://github.com/hxreborn/morphe-patches/issues/1460)
* **Audiomack:** add support for `8.13.0` ([25dfcd7](https://github.com/hxreborn/morphe-patches/commit/25dfcd7fb2038731da53dd148892e0d4bc46aa1a)), closes [#1461](https://github.com/hxreborn/morphe-patches/issues/1461)
* **ClassDojo:** add support for `9.20.0` ([65e4a98](https://github.com/hxreborn/morphe-patches/commit/65e4a988311adfe9aa2d57668bd346699b40f860)), closes [#1469](https://github.com/hxreborn/morphe-patches/issues/1469)
* **Nara Baby:** add support for `2.10.0` ([9acf678](https://github.com/hxreborn/morphe-patches/commit/9acf6789e89c23942c3c0e5845b7b9e4519df010)), closes [#1486](https://github.com/hxreborn/morphe-patches/issues/1486)
* **OverPeak:** add support for `0.72` ([8ac5fbb](https://github.com/hxreborn/morphe-patches/commit/8ac5fbb29965d9ab1aea63f5e97e7ba881078cc2))
* **Public:** add support for `3.4.7` ([ffa1abb](https://github.com/hxreborn/morphe-patches/commit/ffa1abb781112b3f29ccbc135943c4a2b6a8a187)), closes [#1511](https://github.com/hxreborn/morphe-patches/issues/1511)
* **TeraBox:** add support for `4.30.5` ([1df5871](https://github.com/hxreborn/morphe-patches/commit/1df5871ac47d7678cea8a6bc2ac77609c19d3510)), closes [#1519](https://github.com/hxreborn/morphe-patches/issues/1519)
* **VPN Super:** add support for `2.38.0` ([23c2d94](https://github.com/hxreborn/morphe-patches/commit/23c2d94b512dab721d9566f4b04463bf3a1fcfc8)), closes [#1368](https://github.com/hxreborn/morphe-patches/issues/1368)

</details>

CLI: MorpheApp/morphe-cli/morphe-desktop-2.7.0-all.jar    

Skipped:  
Gboard: jasonwu1994/Gboard-patches/patches-5.1.0.mpp
GooglePhotos: RookieEnough/De-Vanced/patches-1.6.6.mpp
Twitch: jordanwoodson/lurk-morphe-patches/patches-1.25.1.mpp
YouTube: sashade8-ship-it/dual-vot-patches/patches-2.6.0-dualvot.8.6.0.mpp  
