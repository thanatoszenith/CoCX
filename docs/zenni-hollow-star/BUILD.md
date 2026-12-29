# Build notes

## Target

- Source baseline: CoCX master-wip 0.9a.995.
- Apache Flex SDK: 4.16.1.
- Player API: 32.0 (`playerglobal.swc`).
- SWF version: 44.

## Prerequisites

Use Java and Apache Ant with an Apache Flex SDK that supports the project's AIR and Flash libraries. Set `FLEX_HOME` to the SDK directory. The overlay includes `lib/zenni_air_stub/air-stubs.swc`, which supplies compile-time AIR declarations when the chosen SDK does not include the AIR libraries.

## Compile

From the source root after applying the overlay:

```sh
ant -f build.xml debug
```

The debug target writes `target/CoC-debug.swf`. Use the release target for a non-debug build. The included SWF artifact is a debug build with the original debug menu and Zenni test presets.

The AIR stub only provides compile-time declarations; it does not contain an AIR runtime.