# CoCX 0.9a.995 restoration artifacts

This folder contains the restored debug APK, its matching standalone mobile SWF, and a mod-only source overlay. The APK retains the supplied fullscreen behavior. The source ZIP contains files added or changed for Zenni, Hollow Star, the All Unlocks debug action, build support, and documentation; it is not a complete CoCX source tree.

## Files and SHA-256

- `CoCX_HollowStar_Restored_Debug_ARM64.apk` — 37,258,126 bytes — `5f384b970f9c8d3eb9367c93fdec26aeb69b04370fdbe79f265d3376d4473917`
- `CoC-Mobile-Beta.swf` — 28,153,763 bytes — `4530079951f44b19eadd6c0f2639422e2a88a28280fd2e55f0721b11f54846da`
- `CoCX_Zenni_HollowStar_ModOnly_Source_0.9a.995_Debug.zip` — 1,462,086 bytes — `b4128279d649d6bdf7fb631699384f8d307ba6bd4f248429748000d9ad1fd0b2`

## Validation

The debug SWF rebuilt with Apache Flex 4.16.1 and Player API 32.0 and opened in Ruffle 0.8.0. The Zenni Scenario Validation screen rendered all five checks as readable PASS lines. The manual pass also covered All Unlocks (2,141 perks reported), all four daughter portraits, companion travel and health display, hostile betrayal and rebirth, all six lower-lab investigations, the one-time inspection gift, Final Integration, all ten composites, all four traps, both Warden phases, and the one-time Concordance reward. The Warden simulation defeat cutoff preserved original progress.

The APK verifies with v1, v2, and v3 signatures under the same certificate as the prior debug APK (`07e8458c4d414938ebd2ceba39f8e0ace720262afeaf1b5fab3108dce6660871`). Its embedded SWF SHA-256 matches the standalone file above. Physical Android installation and save transfer were not tested. Ordinary acquisition and full progression through the four sample lineage routes, every Zenni combat action, the successful simulation replay, and the speed-gated phylactery escape remain unplayed; see `docs/TESTING.md` in the source ZIP.