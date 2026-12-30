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
- [x] Confirmed all four imported daughter portraits load: Seraphine, Vespera, Cindra (listed as Ember in the earlier build), and Frostwhisper.

## Zenni and laboratory playtest

- [x] Opened the lab with a one-sample preset and confirmed the remaining sample choices and Mutagenics options are gated when their required samples are missing.
- [x] Opened Research, Field Projects, Journal/Hollow Star counters, and the daughter creation route.
- [x] Completed all six lower-lab investigations with the debug character: archive scale correction, growth ward coolant, containment vent order, resonance tuning, workshop assistant repair, and pressure regulator. The investigation counter reached 6/6 and the field log reported all six systems complete.
- [x] Claimed the inspection gift; it appeared after all six investigations and disappeared from the menu after its one-time claim.
- [x] Used the four-sample debug preset to start and complete Final Integration. The perfected form sprite displayed, and the companion recruitment scene opened.
- [x] Joined Zenni as a follower in a prior run, traveled with her, confirmed her separate 1.7m/1.7m HP display, and returned to camp.
- [x] Exercised hostile betrayal and defeat/recovery screens.
- [x] Triggered Phoenix Rebirth on the first lethal hit and confirmed a later lethal hit reached the hostile death sequence.
- [ ] Traverse ordinary specimen acquisition and all four complete sample lineage routes without presets.
- [ ] Exercise every Zenni combat action and complete the post-meeting speed-gated phylactery escape in ordinary progression.

## Cliffs campaign verification

Ruffle debug coverage: 66 checks passed, including corruption boundaries and route commitment, both endings, base rewards, transfer cost and elapsed time, the daily cap and Subject Synthesis, and all four daughters' combat turns. The audit advances battles through the normal victory callback; the checklist below tracks ordinary play and save coverage.

- [ ] Start after Final Integration and the recruitment trial. Check the opinion prompt at corruption 20, 21, 79, and 80. Commit at each eligible endpoint, then change corruption and verify that the chosen route stays locked.
- [ ] Confirm the stolen goods are the trial notebook and the only working graft stabilizer sample. Check that Vey's contract quotes 250,000 gems, split into 50,000 in escrow and 200,000 after the demonstration. Verify that Vey promises the thief 5,000 from his share and that neither installment goes to the Champion.
- [ ] Win the scout and enforcer fights, including a retry after losing. Verify that their respective 350 and 1,250 gem rewards cannot be earned twice.
- [ ] Complete the good ending. Check that the thief is released under protection and Vey faces district justice. Try the transfer with 1,999 gems, then return with 2,000. Verify the single payment and one day of elapsed time.
- [ ] Complete the corruption ending. Verify that Vey and the thief are both held and that the daughters agree to their roles of their own accord. Run a session with 1,000 gems and a healing herb. Reopen the menu on the same day, then try again the next day. Check the cost, limit, and existing Subject Synthesis reward.
- [ ] Save and reload after the theft, before each ending, and after recruitment. Verify that the current objective and both ending outcomes persist, and that switching family members leaves ordinary companion slots available.

## Hollow Star playtest

- [x] Cleared all ten composite encounters at level 100.
- [x] Passed all four traps: Glass-laser lattice, Pressure-seal turbines, Sporic flood valves, and Soul-static conductor.
- [x] Defeated both Warden phases, opened the inner vault, and claimed the one-time Hollow Star Concordance.
- [x] Confirmed a second visit reports the core as already claimed.
- [x] Started the Warden simulation, reached its phase transition, and exercised the defeat cutoff. The projector stopped the copy and stated that original dungeon progress was unchanged.
- [ ] Complete a successful Warden simulation replay.

## Remaining platform coverage

The Ruffle pass covered the debug SWF. A physical Android install and save transfer were not available in this session. The supplied fullscreen behavior was left intact. Ordinary specimen acquisition, every combat action, every dialogue branch, the successful simulation victory path, and every save/load path were not exhaustively traversed.