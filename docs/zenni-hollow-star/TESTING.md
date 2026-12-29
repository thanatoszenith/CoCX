# Manual playtest and verification

## Build and diagnostic

- [x] Rebuilt the debug SWF with Apache Flex 4.16.1 and Player API 32.0.
- [x] Opened the rebuilt SWF in Ruffle 0.8.0 and reached a new game, camp, and the dedicated Perfected Chimera Tests menu.
- [x] Ran Zenni Scenario Validation in the rebuilt SWF. All five checks rendered as readable `PASS` lines, with no parser/link error:
  - hostile Zenni cannot remain recruited;
  - hostile Zenni cannot accompany the player;
  - early phylactery destruction does not cause retroactive hostility;
  - Ember's upgrade requires blood history;
  - phylactery mechanics stay hidden until the final research milestone.
- [x] Used All Unlocks: the debug output reported 2,141 perks added, and abilities and defined achievements became available.
- [x] Confirmed all four imported daughter portraits load: Seraphine, Vespera, Ember, and Frostwhisper.

## Zenni and laboratory playtest

- [x] Opened the lab and confirmed the four sample choices and Mutagenics options are gated when the required samples are missing.
- [x] Opened Research, Field Projects, Journal/Hollow Star counters, and the daughter creation route.
- [x] Solved the archive investigation and used the maintenance regulator route; progress advanced from 0/6 to 2/6.
- [x] Joined Zenni as a follower, traveled with her, confirmed her separate 1.7m/1.7m HP display, and returned to camp.
- [x] Exercised hostile betrayal and defeat/recovery screens.
- [x] Triggered Phoenix Rebirth on the first lethal hit and confirmed a later lethal hit reached the hostile death sequence.
- [ ] Complete all four sample branches, every maintenance project, and final integration in ordinary progression.
- [ ] Exercise every Zenni combat action and complete the post-meeting speed-gated phylactery escape in ordinary progression.

## Hollow Star playtest

- [x] Cleared all ten composite encounters at level 100.
- [x] Passed all four traps: Glass-laser lattice, Pressure-seal turbines, Sporic flood valves, and Soul-static conductor.
- [x] Defeated both Warden phases, opened the inner vault, and claimed the one-time Hollow Star Concordance.
- [x] Confirmed a second visit reports the core as already claimed.
- [x] Started the Warden simulation, reached its phase transition, and exercised the defeat cutoff. The projector stopped the copy and stated that original dungeon progress was unchanged.
- [ ] Complete a successful Warden simulation replay.

## Remaining platform coverage

The Ruffle pass covered the debug SWF. A physical Android install and save transfer were not available in this session. The supplied fullscreen behavior was left intact. The project was not exhaustively traversed through every dialogue branch, every combat action, or every save/load path.