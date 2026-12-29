# Zenni & The Hollow Star — Source baseline

**Game source baseline:** CoCX v0.9a.995 (`CoCX_0.9a.995` source snapshot).

This contribution is maintained against the CoCX 0.9a.995 game source, **not** the older `master-wip` revision currently present in this fork (v0.9a.731-732), and not the ordinary `master` branch.

## Intended changes

- Zenni's laboratory, samples, trust-dependent dialogue, companion mechanics, combat, resurrection, and betrayal encounters.
- Four accidentally sentient laboratory creations: Seraphine, Vespera, Ember, and Frostwhisper.
- The Hollow Star containment dungeon, distinct composite monsters, fatal endings, traps, the two-phase Warden, and the Concordance reward.
- The associated sprite artwork.

Unrelated personal debug shortcuts and Android fullscreen/layout changes are outside the scope of the contribution.

## Review and build status

This contribution is prepared against the **CoCX 0.9a.995 source baseline**, not the older master-wip revision.

- Handoff source archive: CoCX_Zenni_HollowStar_GitHub_PR_Handoff.zip
- Handoff archive SHA-256: 323fc6fdcd71cbb6b78c32384ca938bb1d8566e6e86f7d1273699065ea479dad
- Contribution debug SWF: CoCX_Zenni_HollowStar_Contribution_Debug.swf
- Contribution SWF SHA-256: 9c29e52bc5bf37a32f9b01b0cb09b7ccefd1e01a674878fb1c3c08983d14122a

The branch workflow imports the source overlay and stores the compiled SWF as a build artifact, then removes the transfer files from the branch. The SWF is separate from the tracked source tree.

Apache Flex 4.16.1 and Player API 32.0 compiled the review and contribution SWFs. Ruffle 0.8.0 loaded the review title screen and character-creation screen. The test window did not accept keyboard or paste input in the character name field, so interactive gameplay and the debug action remain unverified.

## Integration guidance

Do not merge the branch into the older `master-wip` baseline without reconciling the source versions first. Record the exact source commit and corresponding SWF hash when publishing a review build.
