[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/dart_tiledmap/master/images/warpgogol-mark.png) open engineering

Parse Tiled TMX and JSON maps into typed pure-Dart objects: tile layers, object groups, image layers, embedded or external tilesets, custom properties, compressed tile data, and geometry primitives without depending on Flutter.
External `.tsx` tilesets are not loaded implicitly. Use `FileTsxProvider` from `dart_tiledmap_io.dart` on the Dart VM or provide an application-owned `TsxProvider` implementation.

API fingerprint:

```dart
final map = TileMapParser.parseTmx(tmx);
final ground = map.layerByName('Ground');
final tile = map.tileByGid(1);
```

[![Pub version](https://img.shields.io/pub/v/dart_tiledmap.svg)](https://pub.dev/packages/dart_tiledmap)
[![CI](https://github.com/syrokomskyi/dart_tiledmap/actions/workflows/dart-ci.yml/badge.svg)](https://github.com/syrokomskyi/dart_tiledmap/actions/workflows/dart-ci.yml)
[![Pub points](https://img.shields.io/pub/points/dart_tiledmap)](https://pub.dev/packages/dart_tiledmap/score)

[pub.dev](https://pub.dev/packages/dart_tiledmap) | [API reference](https://pub.dev/documentation/dart_tiledmap/latest/) | [Repository](https://github.com/syrokomskyi/dart_tiledmap) | [License](https://github.com/syrokomskyi/dart_tiledmap/blob/master/LICENSE)

## Quick start

### For coding agents

Copy a task into your coding agent.

**Integrate the package:**

```text
Add the Dart package `dart_tiledmap` to this project.

Inspect the installed package version and public API. Use `package:dart_tiledmap/dart_tiledmap.dart` to parse Tiled TMX or JSON content already available to the application instead of handwritten XML or JSON map parsing. Preserve existing behavior, keep file or asset I/O explicit, and use `FileTsxProvider` from `dart_tiledmap_io.dart` on the Dart VM or implement `TsxProvider` when external tilesets are required. Add a minimal working example and relevant tests.

Run static analysis and tests. Report the package version, changed files, and verification results.
```

**Inventory layers and tiles in a TMX map:**

```text
Parse a small Tiled TMX map with `dart_tiledmap` in a Dart application and print an inventory of its layers, tilesets, and non-empty tile global ids.

Use an embedded TMX fixture or a clearly declared fixture file. Inspect the installed package version and public API before changing code. Preserve existing behavior, handle malformed input deliberately, use `FileTsxProvider` or implement external tileset loading only if the fixture requires it, and make any required project changes. Keep the implementation self-contained, add or update a minimal working example and relevant tests, then run static analysis and tests. Report the package version, changed files, and verification results.
```

### Deterministic setup

Install the package:

```sh
dart pub add dart_tiledmap
```

Import it:

```dart
import 'package:dart_tiledmap/dart_tiledmap.dart';
```

Parse a self-contained TMX document:

```dart
const tmx = '''
<map version="1.10" orientation="orthogonal" renderorder="right-down" width="2" height="1" tilewidth="16" tileheight="16" infinite="0" nextlayerid="2" nextobjectid="1">
  <tileset firstgid="1" name="demo" tilewidth="16" tileheight="16" tilecount="1" columns="1">
    <image source="tile.png" width="16" height="16"/>
  </tileset>
  <layer id="1" name="Ground" width="2" height="1">
    <data encoding="csv">1,0</data>
  </layer>
</map>
''';

final map = TileMapParser.parseTmx(tmx);
print('${map.width}x${map.height}; layers=${map.layers.length}; tilesets=${map.tilesets.length}');
```

```text
2x1; layers=1; tilesets=1
```

## Capability map

The package parses Tiled map documents into a mutable object graph. Geometry and color value types come from the re-exported `pure_dart_ui` package, so the parser remains usable outside Flutter.

| Member | Kind | Description |
| --- | --- | --- |
| `TileMapParser.parseTmx` | static method | Parses TMX XML into a `TiledMap`; accepts external `TsxProvider` instances. |
| `TileMapParser.parseJson` | static method | Parses Tiled JSON into the same `TiledMap` object model. |
| `TiledMap` | class | Map dimensions, orientation, render order, tilesets, layers, properties, and lookup helpers such as `layerByName` and `tileByGid`. |
| `TiledMap.fromString` | constructor helper | Parses TMX after resolving external tileset references through a caller-provided provider function. |
| `TileLayer` / `ObjectGroup` / `ImageLayer` / `Group` | layer classes | Concrete layer models, including tile data, objects, images, nested groups, visibility, offsets, opacity, and parallax metadata. |
| `Tileset` / `Tile` / `TiledImage` | classes | Tileset metadata, per-tile properties, animation frames, images, terrain, grids, and Wang-set data. |
| `TiledObject` / `Text` | classes | Object-layer geometry and text objects. |
| `Property` / `CustomProperties` | classes | Typed custom properties parsed from Tiled map, layer, tileset, tile, and object nodes. |
| `Gid` / `Flips` | classes | Global tile identifiers plus horizontal, vertical, and diagonal flip flags. |
| `TsxProvider` | abstract class | Consumer-implemented source for external `.tsx` tileset data. |
| `FileTsxProvider` | class in `dart_tiledmap_io.dart` | Optional Dart VM file-backed `TsxProvider` with explicit base-path resolution. |
| `Parser` / `XmlParser` / `JsonParser` | parser adapters | Low-level format abstraction used by the object-model parsers. |

The package does not render maps. It supplies the parsed representation that a renderer or game engine can consume.

## Usage

The examples assume the import:

```dart
import 'package:dart_tiledmap/dart_tiledmap.dart';
```

### Parse TMX

Use `TileMapParser.parseTmx` for a TMX document already available as a string. The quick-start example is self-contained and prints the parsed dimensions and inventory.

### Parse Tiled JSON

Use `TileMapParser.parseJson` for a Tiled JSON document:

```dart
final map = TileMapParser.parseJson(jsonString);
print(map.layers.map((layer) => layer.name).join(', '));
```

Both formats produce the same `TiledMap` object model.

### Inspect layers and tiles

```dart
final ground = map.layerByName('Ground');
final tilesets = map.tilesets.map((tileset) => tileset.name).toList();
final tile = map.tileByGid(1);
```

`layerByName` searches nested groups recursively and throws `ArgumentError` when the layer is absent. `tileByGid` returns explicit tile metadata for a global id, or `null` when the owning tileset does not define that tile entry; gid `0` is the empty-tile placeholder.

### External tilesets

TMX files can reference external `.tsx` tilesets. The core library deliberately does not decide how files or assets are loaded. On the Dart VM, opt into the file-backed adapter:

```dart
import 'package:dart_tiledmap/dart_tiledmap_io.dart';

final map = await TiledMap.fromString(
  tmxString,
  (key) => FileTsxProvider.parse(key, basePath: 'assets/maps'),
);
```

`basePath` resolves where the file is read from; the original Tiled `source` key is still used to match the provider to the map. Omit `basePath` when keys are already correct relative to the process working directory, or pass absolute paths.

Flutter, web, test, and asset-driven applications can implement `TsxProvider` directly and pass any provider function to `TiledMap.fromString`:

```dart
final map = await TiledMap.fromString(
  tmxString,
  (key) async => loadTsxProviderFor(key),
);
```

`loadTsxProviderFor` is application-owned: it may read assets, files, network resources, or bundled test fixtures depending on the host application.

## Contracts and limitations

The core package is pure Dart and does not import Flutter or `dart:io`. Color, rectangle, size, and point types are re-exported from `pure_dart_ui`. The optional `dart_tiledmap_io.dart` entrypoint is the file-system adapter for Dart VM applications.

Parsing is synchronous for embedded tilesets. External tilesets require explicit I/O through `TsxProvider`; the static `TsxProvider.parse` method is retained only for source compatibility and throws an `UnsupportedError` that points to the explicit provider options.

The parser preserves Tiled data in mutable model objects rather than exposing an immutable canonical schema. Malformed required fields and malformed scalar values fail during parsing; unsupported consumer-specific normalization is outside the package scope.

Tile-layer data supports CSV and base64 encodings; base64 data may be uncompressed, zlib-compressed, gzip-compressed, or zstd-compressed.

Rendering, image decoding, asset bundling beyond the explicit VM adapter, and game-loop integration are deliberately out of scope.

## Verification

CI runs on Dart stable on Ubuntu. The workflow checks formatting, runs static analysis, and executes unit tests.

The workflow does not measure coverage, test the lower Dart SDK bound, or run matrix builds across operating systems.

See [Dart CI](https://github.com/syrokomskyi/dart_tiledmap/actions/workflows/dart-ci.yml) and the [test suite](https://github.com/syrokomskyi/dart_tiledmap/tree/master/test).

## Contributing

Read [CONTRIBUTING.md](https://github.com/syrokomskyi/dart_tiledmap/blob/master/CONTRIBUTING.md) before opening a pull request. Use [GitHub issues](https://github.com/syrokomskyi/dart_tiledmap/issues) for bug reports and feature proposals.

## Acknowledgements

Derived from the [`tiled`](https://pub.dev/packages/tiled) package by Blue Fire; the upstream implementation provided most of the original parser code. The upstream copyright is preserved in `LICENSE`.

## License and attribution

This package is distributed under the [MIT License](https://github.com/syrokomskyi/dart_tiledmap/blob/master/LICENSE).

Derived from the `tiled` package originally created by Blue Fire.
Originally created by Andrii Syrokomskyi as a pure-Dart derivative of that package.
Maintained by Warpgogol as part of Warpgogol Open Engineering.

Maintained using [fresher](https://github.com/syrokomskyi/fresher).

**Small tools. Serious engineering.**

Read the source. Run the tests. Decide for yourself.

[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/dart_tiledmap/master/images/warpgogol-mark.png) open engineering
