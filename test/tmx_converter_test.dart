import 'dart:io';

import 'package:dart_tiledmap/dart_tiledmap.dart';
import 'package:test/test.dart';
import 'package:xml/xml.dart';

void main() {
  const pathToMap = './test/fixtures/test.tmx';
  late final String source;
  late final TiledMap map;

  setUp(() {
    source = File(pathToMap).readAsStringSync();
    map = TileMapParser.parseTmx(source);
  });

  test('TmxConverter convert a correct map', () {
    final doc = TileMapConverter.convertToTmx(map);
    expect(
      doc,
      XmlDocument.parse(source),
      reason: doc.toXmlString(pretty: true),
    );
  });
}
