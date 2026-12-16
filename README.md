# Dart TiledMap

A pure Dart [TiledMap](https://mapeditor.org) parser.

Thanks to [tiled](https://pub.dev/packages/tiled): 99% of the original code is theirs. The upstream Blue Fire copyright is preserved in [`LICENSE`](LICENSE), as required by the MIT license.
This package does the same things, but is completely independent of Flutter.

I created this package for projects where **pure Dart** is required.

## Install from Dart Pub Repository

To include the package as a dependency in your `pubspec.yaml`, run the following (or add it manually):

```sh
dart pub add dart_tiledmap
```

## Usage

Import the package like this:

```dart
import 'package:dart_tiledmap/dart_tiledmap.dart';
```

### Load TMX Files

Load a TMX file into a string by any means, and then pass the string to TileMapParser.parseTmx():

```dart
final String tmxBody = File('path/to.tmx').readAsStringSync();
final TiledMap mapTmx = TileMapParser.parseTmx(tmxBody);
```

If your tmx file includes a external tsx reference, you have to add a CustomParser:

```dart
class CustomTsxProvider extends TsxProvider {
  @override
  Parser getSource(String fileName) {
    final xml = File(fileName).readAsStringSync();
    final node = XmlDocument.parse(xml).rootElement;
    return XmlParser(node);
  }
}
```

And use it in the parseTmx method:

```dart
final String tmxBody = File('path/to.tmx').readAsStringSync();
final TiledMap mapTmx = TileMapParser.parseTmx(tmxBody, tsx: CustomTsxProvider());
```

### Load JSON Files

Alternatively load a JSON file:

```dart
final String jsonBody = File('path/to.json').readAsStringSync();
final TiledMap mapTmx = TileMapParser.parseJson(jsonBody);
```
