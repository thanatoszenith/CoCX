# Zenni & The Hollow Star — CoCX 0.9a.995 restoration

Restored debug content for Corruption of Champions Xianxia, based on the CoCX 0.9a.995 source snapshot.

## Included content

- Zenni's Cliffs laboratory, research and sample progression, dialogue, shop, and combat encounters.
- Four sample lineages: True Dragon, Sphinx, Siren, and Manticore.
- Companion travel, independent health, combat actions, camp recovery, soul-anchor rebirth, and betrayal routes.
- Seraphine, Vespera, Ember, and Frostwhisper using their imported CoCX portraits unchanged.
- Hollow Star containment annex, ten composite encounters, four traps, two-phase Warden, simulation, and one-time Concordance reward.
- Debug tools including All Unlocks and the Zenni/Hollow Star test menus.

## Playtest status

The debug SWF was rebuilt with Apache Flex 4.16.1 and Player API 32.0, then played in Ruffle 0.8.0. The new Zenni Scenario Validation screen rendered five readable PASS results. The manual run also covered All Unlocks, the daughter portraits, companion travel/HP display, betrayal/rebirth, all ten composites, all four traps, the two-phase Warden, and the one-time reward. The Warden simulation defeat cutoff preserved original progress.

Some ordinary progression branches remain unplayed: all four complete sample routes, every maintenance project and final integration, every Zenni combat action, the successful simulation victory path, and the post-meeting speed-gated phylactery escape. Physical Android installation and save transfer were not tested. See [the manual playtest checklist](docs/zenni-hollow-star/TESTING.md).

## Build and packaging

The source overlay targets CoCX 0.9a.995. The APK keeps the supplied fullscreen behavior. `artifacts/CoCX_0.9a.995_Restoration/` contains the matching debug APK, standalone SWF, and mod-only source ZIP; the source ZIP contains only files added or changed for the mod and its build support, not the complete CoCX source tree.