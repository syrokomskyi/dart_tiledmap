import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:dart_tiledmap/dart_tiledmap.dart';
import 'package:test/test.dart';
import 'package:xml/xml.dart';

void main() {
  String zstdTmx(List<int> gids) {
    final bytes = Uint8List(gids.length * 4);
    final data = ByteData.view(bytes.buffer);
    for (var i = 0; i < gids.length; ++i) {
      data.setUint32(i * 4, gids[i], Endian.little);
    }

    final compressed = ZstdEncoder().encodeBytes(bytes);
    final encoded = base64.encode(compressed);

    return '''
<?xml version="1.0" encoding="UTF-8"?>
<map version="1.2" tiledversion="1.10.2" orientation="orthogonal" renderorder="right-down" width="2" height="2" tilewidth="32" tileheight="32" infinite="0" nextlayerid="2" nextobjectid="1">
 <layer id="1" name="Tile Layer 1" width="2" height="2">
  <data encoding="base64" compression="zstd">$encoded</data>
 </layer>
</map>
''';
  }

  test('parses zstd-compressed base64 tile data', () {
    final map = TileMapParser.parseTmx(zstdTmx(<int>[1, 0, 0, 2]));

    final layer = map.layers.whereType<TileLayer>().single;
    expect(layer.compression, Compression.zstd);
    expect(layer.data, <int>[1, 0, 0, 2]);
    expect(
      layer.tileData!.map((row) => row.map((gid) => gid.tile).toList()),
      <List<int>>[
        <int>[1, 0],
        <int>[0, 2],
      ],
    );
  });

  test(
    'converts zstd tile data through a parse-serialize-parse round trip',
    () {
      final source = zstdTmx(<int>[3, 4, 5, 6]);
      final map = TileMapParser.parseTmx(source);

      final document = TileMapConverter.convertToTmx(map);
      final data = document.findAllElements('data').single;
      expect(data.getAttribute('compression'), 'zstd');

      final reparsed = TileMapParser.parseTmx(document.toXmlString());
      final layer = reparsed.layers.whereType<TileLayer>().single;
      expect(layer.data, <int>[3, 4, 5, 6]);
    },
  );
}
