# Zenni & The Hollow Star — CoCX 0.9a.995 restoration

Restored debug content for Corruption of Champions Xianxia, based on the CoCX 0.9a.995 source snapshot.

## Included content

- Zenni's Cliffs laboratory, research and sample progression, dialogue, shop, and combat encounters.
- Four sample lineages: True Dragon, Sphinx, Siren, and Manticore.
- Companion travel, independent health, combat actions, camp recovery, soul-anchor rebirth, and betrayal routes.
- A Cliffs campaign after Final Integration and Zenni's recruitment trial. The player's corruption changes how they answer Zenni and which route can open.
- Seraphine, Vespera, Cindra, and Frostwhisper take part in the campaign and become available afterward. They share one active companion slot with Zenni and use their existing CoCX portraits.
- Hollow Star containment annex, ten composite encounters, four traps, two-phase Warden, simulation, and one-time Concordance reward.
- Debug tools including All Unlocks and the Zenni/Hollow Star test menus.

## Playtest status

The debug SWF was rebuilt with Apache Flex 4.16.1 and Player API 32.0, then played in Ruffle 0.8.0. The Zenni Scenario Validation screen rendered five readable PASS results. The manual run also covered All Unlocks, all four daughter portraits, companion travel and HP display, betrayal/rebirth, all six lower-lab investigations, the one-time inspection gift, Final Integration, all ten composites, all four traps, both Warden phases, and the one-time reward. The Warden simulation defeat cutoff preserved original progress.

Ordinary acquisition and full progression through the four sample lineage routes, every Zenni combat action, the successful simulation victory path, and the speed-gated phylactery escape remain unplayed. Physical Android installation and save transfer were not tested. See [the manual playtest checklist](docs/zenni-hollow-star/TESTING.md).

## Build and packaging

The source overlay targets CoCX 0.9a.995. The APK keeps the supplied fullscreen behavior. `artifacts/CoCX_0.9a.995_Restoration/` contains the matching debug APK, standalone SWF, and mod-only source ZIP; the source ZIP contains only files added or changed for the mod and its build support, not the complete CoCX source tree.