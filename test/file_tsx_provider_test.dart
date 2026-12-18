import 'dart:io';

import 'package:dart_tiledmap/dart_tiledmap.dart';
import 'package:dart_tiledmap/dart_tiledmap_io.dart';
import 'package:test/test.dart';

void main() {
  test('loads an external tileset from a file with a base path', () async {
    final tmx = File(
      './test/fixtures/external_tileset_map.tmx',
    ).readAsStringSync();

    final map = await TiledMap.fromString(
      tmx,
      (key) => FileTsxProvider.parse(key, basePath: './test/fixtures'),
    );

    final tileset = map.tilesets.single;
    expect(tileset.name, 'external');
    expect(tileset.tileWidth, 16);
    expect(tileset.tileHeight, 16);
    expect(tileset.image?.source, 'level1.png');
    expect(
      tileset.tiles.any(
        (tile) => tile.localId == 0 && tile.type == 'first_tile',
      ),
      isTrue,
    );
  });

  test('rejects malformed tileset XML as a format error', () async {
    final directory = await Directory.systemTemp.createTemp(
      'dart_tiledmap_tsx_test_',
    );
    addTearDown(() => directory.delete(recursive: true));

    final file = File('${directory.path}/broken.tsx');
    await file.writeAsString('<map></map>');

    await expectLater(
      FileTsxProvider.parse(file.path),
      throwsA(
        isA<FormatException>().having(
          (error) => error.message,
          'message',
          contains('tileset'),
        ),
      ),
    );
  });

  test('core TsxProvider.parse explains why it cannot perform I/O', () {
    expect(
      () => TsxProvider.parse('tileset.tsx'),
      throwsA(
        isA<UnsupportedError>().having(
          (error) => error.message,
          'message',
          contains('dart_tiledmap_io.dart'),
        ),
      ),
    );
  });
}
