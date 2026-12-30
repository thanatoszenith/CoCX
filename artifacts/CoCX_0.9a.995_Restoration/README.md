# CoCX 0.9a.995 restoration artifacts

This folder contains the restored debug APK, its matching standalone mobile SWF, and a mod-only source overlay. The APK retains the supplied fullscreen behavior. The source ZIP contains files added or changed for Zenni, Hollow Star, the All Unlocks debug action, build support, and documentation; it is not a complete CoCX source tree.

## Files and SHA-256

- `CoCX_HollowStar_Restored_Debug_ARM64.apk` — 37,569,422 bytes — `dc1fa8d0d565ae95aea4aab383eddc33d969453be020818cefaeb851c94aa282`
- `CoC-Mobile-Beta.swf` — 28,107,557 bytes — `b7a5926af8990a0a19414819db2929a41cf32eef908c37b69110e3fe810c4e73`
- `CoCX_Zenni_HollowStar_ModOnly_Source_0.9a.995_Debug.zip` — 1,522,039 bytes — `5f2979eb6049b698d8bac3314ede46dafd65b5c0f18c99b6a1f1945e59dbdc19`

## Validation

The mobile debug SWF includes the audited Cliffs campaign and shared companion slot. The desktop debug build passed 50 checks in Ruffle covering both endings, route thresholds, resource costs, roster switching, and all four daughters' abilities. The APK is aligned and verifies with the same signing certificate as the previous package. Its embedded SWF matches the standalone mobile SWF, and the remaining application files match the previous APK byte for byte. This mobile build has not been installed on an Android device.
