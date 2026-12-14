import 'dart:io';

import 'package:dart_tiledmap/dart_tiledmap.dart';
import 'package:test/test.dart';

void main() {
  test('JSON tilesets and flattened images are parsed', () {
    final map = TileMapParser.parseJson(
      File('./test/fixtures/testcsv.json').readAsStringSync(),
    );

    expect(map.tilesets, hasLength(1));
    final tileset = map.tilesets.single;
    expect(tileset.name, 'basketball');
    expect(tileset.image?.source, 'icons.png');
    expect(tileset.image?.width, 32);
    expect(tileset.image?.height, 32);
    expect(tileset.tiles, hasLength(2));
  });

  test('JSON object groups parse objects and optional shape markers', () {
    final map = TileMapParser.parseJson(
      File('./test/fixtures/objectgroup.json').readAsStringSync(),
    );

    final group = map.layers.whereType<ObjectGroup>().first;
    expect(group.objects, hasLength(5));
    expect(group.objects[0].ellipse, isTrue);
    expect(group.objects[1].ellipse, isFalse);
    expect(group.objects[4].text?.text, 'Hello World');
  });

  test('JSON image layer reads the flattened image source', () {
    final map = TileMapParser.parseJson('''{
      "height": 1,
      "infinite": false,
      "layers": [
        {
          "id": 1,
          "image": "image1.png",
          "name": "Image Layer 1",
          "opacity": 1,
          "type": "imagelayer",
          "visible": true,
          "width": 1,
          "x": 0,
          "y": 0
        }
      ],
      "orientation": "orthogonal",
      "renderorder": "right-down",
      "tileheight": 32,
      "tilesets": [],
      "tilewidth": 32,
      "type": "map",
      "version": 1.2,
      "width": 1
    }''');

    final layer = map.layers.single as ImageLayer;
    expect(layer.image.source, 'image1.png');
  });
}
