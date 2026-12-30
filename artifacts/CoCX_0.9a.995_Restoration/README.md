# CoCX 0.9a.995 downloads

The packages include the Vey campaign. See the [developer guide](../../README_ZENNI_HOLLOWSTAR.md) for source paths, build targets, and debug presets.

| Download | Use | Bytes | SHA-256 |
| --- | --- | ---: | --- |
| [Android ARM64 debug APK](CoCX_HollowStar_Restored_Debug_ARM64.apk) | Installable build with the prior application shell and signing certificate. | 35,193,742 | `6e0f1499d9d50bcd8ba268b91a7ff9a62edd2af9a7289c2d9bff21293a416fea` |
| [Desktop debug SWF](CoC-debug-audited.swf) | Desktop build for Ruffle and the in-game debug presets. | 25,772,077 | `3c01561756d2542db5d38122ddcfb347cb83c96e59801923d86f733911eb967f` |
| [Standalone mobile SWF](CoC-Mobile-Beta.swf) | The exact mobile SWF embedded in the APK. | 25,734,633 | `b154cbaa32506b078d4d4ca32161df5c82661c822ab74e2caf80bc68e242a789` |
| [Mod-only source ZIP](CoCX_Zenni_HollowStar_ModOnly_Source_0.9a.995_Debug.zip) | Apply to a matching CoCX 0.9a.995 checkout. Includes a file manifest. | 1,902,648 | `82a36bce88e5c62faf72196e4e1c6f4ea4af8f90e5bdebf5160775e318484b3f` |

## Build and verification

Gameplay source revision: [f15df0c](https://github.com/thanatoszenith/CoCX/commit/f15df0c9b96af421a9ff24fc709811f599e5430c). The desktop audit passed 66 checks in Ruffle, including both endings and the companion combat actions. The audit used debug victory callbacks.

Debug source paths in both SWFs are relative to the project. Their ActionScript bytecode is unchanged. The APK passed alignment and signature verification, and all non-SWF application entries match the previous APK. Android installation remains untested.
