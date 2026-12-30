# Zenni and the Hollow Star developer guide

The expansion targets CoCX 0.9a.995. Use the [baseline notes](ZENNI_SOURCE_PROVENANCE.md) when applying the source overlay to another checkout. See the [feature summary](docs/zenni-hollow-star/FEATURE_SUMMARY.md) for gameplay details.

## Source map

| Area | Entry points and files |
| --- | --- |
| Cliffs exploration | [`Cliffs.as`](classes/classes/Scenes/Areas/Cliffs.as) registers the Strange Door, Concealed Lab, and Hidden Stair encounters. [`SceneLib.as`](classes/classes/Scenes/SceneLib.as) exposes `zenniScene`. |
| Lab and quest | [`ZenniScene.as`](classes/classes/Scenes/NPCs/ZenniScene.as) owns lab progression, Final Integration, the recruitment trial, and the family roster. Start with `campVisit()` or `enterLab()`, then follow `familyCampaignMenu()` and `askCliffOpinion()` for the Cliffs campaign. |
| Contract fights and endings | [`ClaimantOpponent.as`](classes/classes/Scenes/NPCs/ClaimantOpponent.as) sets up the scout and enforcer and their base gem rewards. It delegates wins and losses to `afterClaimantVictory()` and `afterClaimantDefeat()` in `ZenniScene.as`. The good ending uses `finishSafeTransfer()`. The corruption route's daily session uses `studyCaptive()`. |
| Companion combat | [`ZenniCompanionCombat.as`](classes/classes/Scenes/NPCs/ZenniCompanionCombat.as) and [`DaughterCompanionCombat.as`](classes/classes/Scenes/NPCs/DaughterCompanionCombat.as) implement companion actions. [`CombatFollowersActions.as`](classes/classes/Scenes/Combat/CombatFollowersActions.as) connects those actions to fights. [`ZenniStatusView.as`](classes/coc/view/ZenniStatusView.as) displays companion health. |
| Hollow Star | `discoverHollowStar()` in `ZenniScene.as` starts the dungeon. [`ZenniComposite.as`](classes/classes/Scenes/NPCs/ZenniComposite.as) covers the composites. [`ZenniBoss.as`](classes/classes/Scenes/NPCs/ZenniBoss.as) covers Zenni's own fights. |
| Save state and debug | [`kFLAGS.as`](classes/classes/GlobalFlags/kFLAGS.as) declares the saved progression and companion fields. [`DebugMenu.as`](classes/classes/Scenes/DebugMenu.as) sets up lab, combat, and campaign scenarios. |
| Portraits | [`SpriteDb.as`](classes/classes/display/SpriteDb.as) registers the portraits. See the [sprite inventory](docs/zenni-hollow-star/SPRITES.md) for sources and dimensions. |

## Build and run

Install Java, Apache Ant, and Apache Flex 4.16.1. Set `FLEX_HOME` to your SDK directory and configure Player API 32.0. From the checkout root, run the target you need.

| Command | Output |
| --- | --- |
| `ant -f build.xml debug` | `target/CoC-debug.swf` |
| `ant -f build.xml release` | `target/CoC-release.swf` |
| `ant -f build.xml CoCMobileBeta` | `target/CoC-Mobile-Beta.swf` |

Each Ant invocation clears `target/` during initialization. Copy any outputs you plan to keep elsewhere before rebuilding. See the [build notes](docs/zenni-hollow-star/BUILD.md) for SDK and AIR requirements. The [published downloads](artifacts/CoCX_0.9a.995_Restoration/README.md) include a desktop debug SWF, the mobile SWF embedded in the ARM64 debug APK, and a mod-only ZIP with a source manifest.

## Debug presets

Open the debug SWF in Ruffle and load a dedicated test save or start a new game. From camp, type `DEBUG` in the game window, then choose **Perfected Chimera Tests → More Tests → Route Presets**. The presets set corruption and gems and reset Zenni's quest state. The captivity preset also provides healing herbs if the inventory has room.

For normal progression, find Zenni in the Cliffs, complete Final Integration, and win her recruitment trial. Open **Cliff docket** in the lab or from Zenni's camp visit. A reply at corruption 20 or below can start the good route. A reply at 80 or above can start the corruption route. At 21–79 the route remains open. Once committed, the route stays locked even if corruption changes.

## Reviewing changes

- Keep existing flag IDs stable. Check route commitment, one-time rewards, and the shared companion slot after saving and loading.
- For quest or combat changes, reproduce the affected scenario with a debug preset and again through its normal game entry point when possible. Record the corruption, act, and build used.
- Check the [playtest checklist](docs/zenni-hollow-star/TESTING.md) for covered paths and open cases. The desktop audit ran in Ruffle. Android package alignment, signatures, and the embedded SWF were checked; on-device installation remains untested.
- Follow the [coding guidelines](CODING.md) and [contribution notes](CONTRIBUTING.md). Keep game content and Android packaging changes separate so reviewers can evaluate them independently.
