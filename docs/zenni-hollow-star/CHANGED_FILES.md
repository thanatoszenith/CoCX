# Changed source and asset files

The overlay targets **CoCX master-wip 0.9a.995**.

## Shared source integration

- `build.xml` — includes the local compile-time AIR compatibility stub path.
- `classes/classes/CoC.as` — identifies the mod build as 0.9a.995mod.
- `classes/classes/GlobalFlags/kFLAGS.as` — declares Zenni, laboratory, companion, combat, and Hollow Star state.
- `classes/classes/Items/ConsumableLib.as` — registers the Hollow Star Concordance.
- `classes/classes/MainViewManager.as` — refreshes the traveling companion health panel.
- `classes/classes/Monster.as` — adds the Zenni-specific combat and scaling hooks.
- `classes/classes/Player.as` — adds Zenni companion and player-state integration.
- `classes/classes/PlayerController.as` — applies the combat regeneration interaction.
- `classes/classes/PlayerInfo.as` — carries the source compatibility fix needed by the restored build.
- `classes/classes/StatusEffects.as` — registers Zenni combat status effects.
- `classes/classes/display/SpriteDb.as` — embeds the Zenni and Hollow Star portraits.
- `classes/classes/Scenes/Areas/Cliffs.as` — adds the Hollow Star discovery entry.
- `classes/classes/Scenes/Camp.as` — adds Zenni's camp, recovery, and travel controls.
- `classes/classes/Scenes/Combat/Combat.as` — connects Zenni's independent combat participation.
- `classes/classes/Scenes/Combat/CombatFollowersActions.as` — updates companion actions during combat.
- `classes/classes/Scenes/Combat/CombatUI.as` — presents Zenni and Hollow Star combat information.
- `classes/classes/Scenes/DebugMenu.as` — adds Zenni-specific test presets.
- `classes/classes/Scenes/NPCs/EmberScene.as` — adds the Ember sample interaction.
- `classes/classes/Scenes/SceneLib.as` — registers Zenni's scene access.
- `classes/coc/view/MainView.as` — adds the companion health panel without changing the main menu button layout.

## New source files

- `classes/classes/Items/Consumables/HollowStarConcordance.as`
- `classes/classes/Scenes/NPCs/ClaimantOpponent.as` — the Cliffs scout and enforcer encounters.
- `classes/classes/Scenes/NPCs/DaughterCompanionCombat.as` — abilities for Seraphine, Vespera, Cindra, and Frostwhisper.
- `classes/classes/Scenes/NPCs/ZenniBoss.as`
- `classes/classes/Scenes/NPCs/ZenniCombatEffects.as`
- `classes/classes/Scenes/NPCs/ZenniCompanionCombat.as`
- `classes/classes/Scenes/NPCs/ZenniComposite.as`
- `classes/classes/Scenes/NPCs/ZenniScaling.as`
- `classes/classes/Scenes/NPCs/ZenniScene.as` — the laboratory, Cliffs campaign, roster, and Hollow Star.
- `classes/coc/view/ZenniStatusView.as`

## Assets and build support

- `res/sprites/` — 18 Zenni and Hollow Star PNGs, including the four daughter portraits.
- `lib/zenni_air_stub/air-stubs.swc` — compile-time AIR API declarations for Flex builds without the AIR library.