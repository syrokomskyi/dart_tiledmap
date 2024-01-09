import 'dart:io';

import 'package:dart_tiledmap/dart_tiledmap.dart';
import 'package:test/test.dart';
import 'package:xml/xml.dart';

void main() {
  late String source;
  late XmlDocument xml;
  late TiledMap map;

  void load(String pathToMap) {
    source = File(pathToMap).readAsStringSync();
    xml = XmlDocument.parse(source);
    map = TileMapParser.parseTmx(source);
  }

  group('TmxConverter ImageLayer', () {
    setUp(() => load('./test/fixtures/imagelayer.tmx'));

    test('convert & check ImageLayer', () {
      final doc = TileMapConverter.convertToTmx(map);
      expect(
        doc.findAllElements('imagelayer').length,
        xml.findAllElements('imagelayer').length,
        reason: doc.toXmlString(pretty: true),
      );
    });
  });

  group('TmxConverter Tileset & TilesetLayer', () {
    setUp(() => load('./test/fixtures/test.tmx'));

    test('convert & check Tileset', () {
      final doc = TileMapConverter.convertToTmx(map);
      expect(
        doc.findAllElements('tileset').length,
        xml.findAllElements('tileset').length,
        reason: doc.toXmlString(pretty: true),
      );
    });

    test('convert & check TilesetLayer', () {
      final doc = TileMapConverter.convertToTmx(map);
      expect(
        doc.findAllElements('layer').length,
        xml.findAllElements('layer').length,
        reason: doc.toXmlString(pretty: true),
      );
    });
  });
}
