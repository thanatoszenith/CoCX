# Zenni & The Hollow Star — CoCX 0.9a.995 restoration

Restored debug content for Corruption of Champions Xianxia, **based on the CoCX 0.9a.995 source code**. The content was developed against that specific source snapshot, not the latest upstream master.

## Content

- Zenni's Cliffs laboratory, research and sample progression, personal dialogue, shop and combat encounters.
- Four research samples: True Dragon, Sphinx, Siren, and Manticore. Sample collection raises trust from level 1 to 5.
- Independent companion behavior, combat actions, survival mechanisms, and a betrayal route.
- Four accidentally sentient creations: Seraphine, Vespera, Ember, and Frostwhisper.
- Hollow Star containment annex, ten composite encounters, environmental hazards, a two-phase Warden, and the Hollow Star Concordance reward.
- Original sprites for Zenni, her daughters, the Hollow Star composites, and the Warden.

## Integration and playtest status

Zenni-specific scenario testing options are available through the existing debug menu, including sample presets and encounter tests. These are intended for development and should be omitted from a production release if the project maintainers prefer.

The debug SWF compiled with Apache Flex 4.16.1 and Player API 32.0. The All Unlocks button granted 2,141 perks, enabled the combat ability menus, and unlocked the defined achievements. The Hollow Star run cleared all ten composites and used all four force-passage trap routes. The tenth composite completed combat without the previously found null-status failure.

The Warden and its first combat turn loaded. The temporary level 9 test character was defeated before the Warden's two-phase victory and reward path could be checked. The sample branches, lab projects and final integration, companion/death routes, phylactery escape, Warden phases, and save/load behavior still need a full progression pass.

Build with the project's Apache Flex configuration and the required Flash Player libraries. Original game font assets are not redistributed in the contribution package; provide them in their expected source locations when building.

## Scope

Android-specific layout adjustments, fullscreen changes, and unrelated debug shortcuts or mass-unlock controls are not included.
