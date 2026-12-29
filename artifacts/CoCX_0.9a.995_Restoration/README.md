# CoCX 0.9a.995 restoration artifacts

This folder contains the restored debug APK, the matching mobile SWF, and a mod-only source overlay. The APK keeps the supplied fullscreen behavior. The source ZIP includes only files added or changed for Zenni, Hollow Star, the debug All Unlocks action, build support, and documentation; it is not the complete CoCX source tree.

## Files and SHA-256

- `CoCX_HollowStar_Restored_Debug_ARM64.apk` — 37,539,202 bytes — `2b4d6a54cef4419bcb656e19d1af2422b74c8fca729f5e53259350444b13c8d4`
- `CoC-Mobile-Beta.swf` — 28,080,222 bytes — `462c8955b3c6ec630331d398731d4bedf6b911bfa2633d2914be6b2618789b88`
- `CoCX_Zenni_HollowStar_ModOnly_Source_0.9a.995_Debug.zip` — 1,496,896 bytes — `5ddb22ee4cd2f98d9a06f06739f7f8f5e98b26e63e27674502cc9b471ede5c52`

## Validation

The debug SWF rebuilt with Apache Flex 4.16.1 and Player API 32.0. It opened in Ruffle 0.8.0. All Unlocks reported 2,141 perks added. The rebuilt SWF cleared ten composites and all four trap bypasses; Thundercoil combat now completes without the null-status failure. Warden entry and combat UI load, but its two-phase victory and reward were not verified with the temporary level 9 test character. See `docs/TESTING.md` in the source ZIP for the checklist and remaining playtest scope.

The APK signature verifies with v1, v2, and v3 using the same signing certificate as the supplied APK (`07e8458c4d414938ebd2ceba39f8e0ace720262afeaf1b5fab3108dce6660871`). The embedded SWF SHA-256 matches the standalone file above. An Android device run was not available.
