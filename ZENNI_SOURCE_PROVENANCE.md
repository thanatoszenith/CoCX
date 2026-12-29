# Zenni & The Hollow Star — Source baseline

**Game source baseline:** CoCX v0.9a.995 (`CoCX_0.9a.995` source snapshot).

This restoration is maintained against the CoCX 0.9a.995 game source, not the older `master-wip` revision currently present in this fork, and not the ordinary `master` branch.

## Included restoration

- Zenni's laboratory, samples, trust-dependent dialogue, companion mechanics, combat, resurrection, and betrayal encounters.
- Four accidentally sentient laboratory creations: Seraphine, Vespera, Ember, and Frostwhisper, with their imported project portraits preserved.
- The Hollow Star containment dungeon, composite monsters, traps, two-phase Warden, and Concordance reward.
- The requested debug-only All Unlocks button for perks, abilities, and achievements.
- The final ARM64 debug APK, matching mobile SWF, and mod-only source overlay in `artifacts/CoCX_0.9a.995_Restoration/`.

The source ZIP contains added or changed mod files and build notes only; it is not a full CoCX source tree. The supplied current APK retains its working fullscreen behavior. No fullscreen source change was added.

## Review and build status

Apache Flex 4.16.1 and Player API 32.0 compiled the restoration builds. Ruffle 0.8.0 loaded the review SWF title screen and character-creation screen. Interactive gameplay and the full game regression pass remain outstanding.

## Integration guidance

Do not merge the branch into an older `master-wip` baseline without reconciling source versions first. Use the source overlay only with its matching CoCX 0.9a.995 source snapshot.
