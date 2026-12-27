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

This branch currently contains the **0.9a.995 game baseline**. The Zenni & Hollow Star source overlay and compiled review SWF must be imported and verified before opening the upstream pull request.

The standalone SWF is intended as a separate review artifact, not a tracked source file. Build verification of the content must refer to the exact source commit it was compiled from. Interactive gameplay verification remains a separate requirement.

## Integration guidance

Do not merge the branch into the older `master-wip` baseline without reconciling the source versions first. Record the exact source commit and corresponding SWF hash when publishing a review build.
