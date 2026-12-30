# Developing Zenni & the Hollow Star

Use the [CoCX 0.9a.995 feature branch](README_ZENNI_HOLLOWSTAR.md) for content work. If you are applying the mod-only overlay to another checkout, compare its source version with the [source baseline](ZENNI_SOURCE_PROVENANCE.md) first.

## Review a change

1. Start with the [source map and gameplay entry points](README_ZENNI_HOLLOWSTAR.md) and follow the [project coding guide](CODING.md).
2. Keep changes to quest flags, encounters, and companion behavior focused. Keep Android shell, fullscreen, and touchscreen work separate from gameplay changes.
3. Preserve save identifiers and verify the affected path on a new save and an existing save. A quest change should handle leaving, returning, and retrying an encounter.
4. Build with the [CoCX 0.9a.995 build notes](docs/zenni-hollow-star/BUILD.md). For playtesting, use the [scenario checklist](docs/zenni-hollow-star/TESTING.md) and check the ordinary entry point as well as any debug presets.
5. If publishing a build, record its gameplay source revision and hashes in the [artifact index](artifacts/CoCX_0.9a.995_Restoration/README.md). Keep the source overlay and APK's embedded SWF in sync with that build.
