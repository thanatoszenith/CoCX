# Source baseline and packaged builds

Zenni & the Hollow Star targets the CoCX master-wip **0.9a.995** source snapshot. The maintained branch is `feature/zenni-hollow-star-v0.9a.995`. The default branch is the older game tree, and an independently maintained `master-wip` checkout can also differ from this snapshot. Check the version and reconcile the source before applying the overlay or merging the feature.

## Files

- The full game source and the mod are in the maintained branch.
- The [mod-only ZIP and compiled builds](artifacts/CoCX_0.9a.995_Restoration/README.md) are packaged separately. The ZIP overlays the labeled CoCX source baseline.
- The desktop and mobile debug builds use Apache Flex 4.16.1, Player API 32.0, and SWF version 44. The Android package uses the mobile build and retains the original ARM64 application shell and fullscreen configuration.

The [artifact index](artifacts/CoCX_0.9a.995_Restoration/README.md) records the current build revision, hashes, and signature checks. See the [playtest checklist](docs/zenni-hollow-star/TESTING.md) for gameplay coverage.
