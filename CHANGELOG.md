# Changelog

All notable changes to this project are documented here. Entries are grouped by type; repetitive documentation, CI, and dependency-only maintenance is summarized.

## Unreleased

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
