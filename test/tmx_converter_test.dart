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
      final newDoc = TileMapConverter.convertToTmx(map);
      final sNewDoc = newDoc.toXmlString(pretty: true);
      final newDocProperties = newDoc.findAllElements('property');

      final oldDoc = xml;
      final oldDocProperties = oldDoc.findAllElements('property');

      expect(newDocProperties.length, 8, reason: sNewDoc);
      expect(newDocProperties.length, oldDocProperties.length);

      final sOldDoc = oldDoc.toXmlString(pretty: true);
      for (final oldX in oldDocProperties) {
        final newX = newDocProperties.firstWhereOrNull(
          (nx) => nx.getAttribute('name') == oldX.getAttribute('name'),
        );
        expect(
          newX,
          isNotNull,
          reason: 'recovered\n$sNewDoc\n\noriginal\n$sOldDoc',
        );

        // TODO(sign): Respect a multiline string type.
        if (oldX.getAttribute('name') != 'map_multiline_string') {
          final type = oldX.getAttribute('type');
          expect(newX!.getAttribute('type'), type, reason: oldX.toString());

          // TODO(sign): Respect all types.
          final value = oldX.getAttribute('value');
          if (!['color'].contains(type)) {
            expect(newX.getAttribute('value'), value, reason: type);
          }
        }
      }
    });
  });

  group('TmxConverter ObjectGroup', () {
    setUp(() => load('./test/fixtures/objectgroup.tmx'));

    test('convert & check the top level of object groups', () {
      final newDoc = TileMapConverter.convertToTmx(map);
      final sNewDoc = newDoc.toXmlString(pretty: true);
      final newDocProperties = newDoc.findAllElements('objectgroup');

      final oldDoc = xml;
      final oldDocProperties = oldDoc.findAllElements('objectgroup');

      expect(newDocProperties.length, 2, reason: sNewDoc);
      expect(newDocProperties.length, oldDocProperties.length);
    });

    test('convert & check the objects into the object groups', () {
      final newDoc = TileMapConverter.convertToTmx(map);
      final sNewDoc = newDoc.toXmlString(pretty: true);
      final newDocProperties = newDoc.findAllElements('object');

      final oldDoc = xml;
      final sOldDoc = oldDoc.toXmlString(pretty: true);
      final oldDocProperties = oldDoc.findAllElements('object');

      expect(newDocProperties.length, 6, reason: sNewDoc);
      expect(newDocProperties.length, oldDocProperties.length);

      for (final oldX in oldDocProperties) {
        final newX = newDocProperties.firstWhereOrNull(
          (nx) => nx.getAttribute('id') == oldX.getAttribute('id'),
        );
        expect(
          newX,
          isNotNull,
          reason: 'recovered\n$sNewDoc\n\noriginal\n$sOldDoc',
        );

        // a special attention to a multiline text
        if (newX!.getAttribute('id') == '5') {
          final found = newX.findElements('text');
          expect(found.length, 1, reason: '$newX\n$oldX');
          expect(found.single.innerText, 'Hello World', reason: '$found');
        }

        const attributes = [
          'id',
          'gid',
          'name',
          'x',
          'y',
          'width',
          'height',
          'rotation',
          'visible',
          'type',
        ];
        for (final aname in attributes) {
          final newValue = newX.getAttribute(aname);
          final oldValue = oldX.getAttribute(aname);
          expect(newValue, oldValue, reason: '`$aname` for `$oldX`\n$sNewDoc');
        }
      }
    });
  });
}
