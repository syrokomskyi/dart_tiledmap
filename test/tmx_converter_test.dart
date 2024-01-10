import 'dart:io';

import 'package:collection/collection.dart';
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
      final docOg = doc.findAllElements('imagelayer');
      final xmlOg = xml.findAllElements('imagelayer');
      expect(
        docOg.length,
        2,
        reason: doc.toXmlString(pretty: true),
      );
      expect(docOg.length, xmlOg.length);
    });
  });

  group('TmxConverter ObjectGroup & Object', () {
    setUp(() => load('./test/fixtures/objectgroup.tmx'));

    test('convert & check ObjectGroup', () {
      final doc = TileMapConverter.convertToTmx(map);
      final docOg = doc.findAllElements('objectgroup');
      final xmlOg = xml.findAllElements('objectgroup');
      expect(
        docOg.length,
        2,
        reason: doc.toXmlString(pretty: true),
      );
      expect(docOg.length, xmlOg.length);
    });

    test('convert & check Object', () {
      final doc = TileMapConverter.convertToTmx(map);
      final docOg = doc.findAllElements('object');
      final xmlOg = xml.findAllElements('object');
      expect(
        docOg.length,
        6,
        reason: doc.toXmlString(pretty: true),
      );
      expect(docOg.length, xmlOg.length);
    });
  });

  group('TmxConverter Tileset & TilesetLayer', () {
    setUp(() => load('./test/fixtures/test.tmx'));

    test('convert & check Tileset', () {
      final doc = TileMapConverter.convertToTmx(map);
      final docOg = doc.findAllElements('tileset');
      final xmlOg = xml.findAllElements('tileset');
      expect(
        docOg.length,
        1,
        reason: doc.toXmlString(pretty: true),
      );
      expect(docOg.length, xmlOg.length);

      final tileset = docOg.single;
      final image = tileset.findElements('image');
      expect(
        image.length,
        1,
        reason: tileset.toXmlString(pretty: true),
      );
    });

    test('convert & check TilesetLayer', () {
      final doc = TileMapConverter.convertToTmx(map);
      final docOg = doc.findAllElements('layer');
      final xmlOg = xml.findAllElements('layer');
      expect(
        docOg.length,
        1,
        reason: doc.toXmlString(pretty: true),
      );
      expect(docOg.length, xmlOg.length);
    });
  });

  group('TmxConverter Custom Properties', () {
    setUp(() => load('./test/fixtures/test_custom_properties.tmx'));

    test('convert & check custom properties for map', () {
      final doc = TileMapConverter.convertToTmx(map);
      final docProperties = doc.findAllElements('property');
      final xmlProperties = xml.findAllElements('property');
      final sdoc = doc.toXmlString(pretty: true);
      expect(docProperties.length, 8, reason: sdoc);
      expect(docProperties.length, xmlProperties.length);

      final sxml = xml.toXmlString(pretty: true);
      for (final x in xmlProperties) {
        final p = docProperties.firstWhereOrNull(
          (e) => e.getAttribute('name') == x.getAttribute('name'),
        );
        expect(p, isNotNull, reason: 'recovered\n$sdoc\n\noriginal\n$sxml');
        final type = p!.getAttribute('type');
        expect(p.getAttribute('type'), type);
        final value = x.getAttribute('value');
        // TODO(sign): Respect all types.
        if (!['color'].contains(type) && value != null) {
          expect(p.getAttribute('value'), value, reason: type);
        }
      }
    });
  });
}
