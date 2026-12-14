# Changelog

All notable changes to the project `DartTiledmap` will be documented in this file.
See [Conventional Commits](https://conventionalcommits.org) for commit guidelines.

## Unreleased

- Fixed Tiled JSON tileset/object/image parsing, group layer typing and recursive serialization, object shape/property serialization, canonical text attributes, CSV data serialization, and repository metadata.
- Removed the unsupported `TileMapConverter.convertToJson` placeholder instead of exposing a permanently throwing API.

## 0.12.0

- Fixed type parameter shadowing, wrapped long lines and widened the xml constraint.
- Modernized for the stricter lint set: part-of URIs, backticked xml tags in doc comments, wrapped long lines; refreshed the resolution so the test runner works on modern Dart.

## 0.1.0

- Initial release.
