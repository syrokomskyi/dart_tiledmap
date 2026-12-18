# Changelog

All notable changes to this project are documented here. Entries are grouped by type; repetitive documentation, CI, and dependency-only maintenance is summarized.

## Unreleased

## 1.2.0

### Added

- Added zstd decompression and serialization support for base64-encoded Tiled tile-layer data through the `archive` codec.
- Added the opt-in `dart_tiledmap_io.dart` entrypoint with `FileTsxProvider`, including explicit base-path resolution for VM applications loading external `.tsx` tilesets.

### Changed

- Replaced the bare `TsxProvider.parse` placeholder failure with a documented `UnsupportedError` that directs callers to the explicit file or application-owned provider contracts.

## 1.1.1

### Added

- Added a self-contained runnable `example/main.dart` that parses an embedded TMX document.

### Changed

- Rebuilt the README and supporting documentation through `dart_flutter_fresher` according to the Warpgogol documentation standard, including a real API fingerprint, deterministic quick start, capability map, external-tileset contract, verification boundary, and package-specific agent prompts.
- Corrected the pubspec description so it reflects both TMX and JSON parsing without overclaiming rendering behavior.
- Added the generated Dart CI workflow with a tracked-file formatting gate.

### Fixed

- Preserved the upstream Blue Fire copyright notice while projecting the license through Fresher.

## 1.1.0

### Changed

- Raised the minimum Dart SDK constraint to `>=3.14.0 <4.0.0` for the current runtime dependency line.
- Updated runtime dependency constraints to the maximum resolvable line: `collection` `^1.19.1`, `meta` `^1.19.0`, `xml` `^7.2.0`.
- Updated fleet-internal dependency constraints to the new published line: `pure_dart_ui` `^1.0.1`.
- Updated development dependency constraints: `dartdoc` `^10.0.0`, `flame_lint` `^1.4.4`, `test` `^1.34.0`.

## 1.0.0

### Breaking

- Removed the unsupported `TileMapConverter.convertToJson` placeholder instead of exposing a permanently throwing API.

### Changed

- Advanced the package to the 1.x stabilization baseline as part of the fleet-wide major version reset.
- Narrowed the `pure_dart_ui` constraint to the 1.x stabilization line for publication because the dependency API is re-exported.

### Fixed

- Fixed Tiled JSON tileset, object, and image parsing.
- Fixed group layer typing and recursive serialization.
- Fixed object shape and property serialization.
- Fixed canonical text attributes and CSV data serialization.
- Corrected repository metadata.
- Preserved the upstream Blue Fire copyright notice for the derived Tiled codebase in the distributed license.

## 0.12.0

### Changed

- Modernized the package for the stricter lint set and refreshed the dependency resolution for modern Dart.

### Fixed

- Fixed type parameter shadowing, part-of URIs, doc-comment references, long lines, and widened the XML constraint.

## 0.1.0

### Added

- Initial release.
