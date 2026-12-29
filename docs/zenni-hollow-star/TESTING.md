# Test checklist

## Automated checks

- Compile the debug SWF with Apache Flex 4.16.1 and Player API 32.0.
- Confirm the debug build exposes the Zenni-specific test menu.
- Confirm the four daughter portrait files are present and match their imported source hashes.
- Confirm the Zenni and Hollow Star sprite color budgets are met and the daughter portraits remain byte-for-byte unchanged.
- Confirm the Zenni progression flags are referenced by source code.

## In-game checks

- Meet Zenni and complete each of the four sample branches.
- Confirm each daughter option displays the corresponding imported portrait and conversation.
- Complete the four laboratory maintenance projects and final integration.
- Test Zenni's travel, camp recovery, death/rebirth, and companion combat routes.
- Break the phylactery after meeting Zenni, then confirm the immediate fight/run choice and the speed-gated escape.
- Clear the four traps, ten composite encounters, and both Warden phases; check the one-time reward and simulation replay.
- Confirm existing main-menu button positions and sizes are unchanged.

The local review SWF opened in Ruffle 0.8.0. Its title screen and character-creation flow loaded. A full gameplay regression pass has not been completed.

Ruffle's official downloads page: https://ruffle.rs/downloads
