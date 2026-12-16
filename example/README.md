# Example

This example demonstrates `dart_tiledmap` with a self-contained TMX string: no external map file, image asset, or tileset fixture is required.

## Prerequisites

- A Dart SDK matching the package constraint in `pubspec.yaml`.
- Package dependencies installed in the repository root.

## Run

From the package repository root:

```sh
dart pub get
dart run example/main.dart
```

Expected output:

```text
2x1; layers=1; tilesets=1
```
