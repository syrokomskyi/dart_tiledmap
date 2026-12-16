import 'dart:io';

import 'package:dart_tiledmap/dart_tiledmap.dart';
import 'package:test/test.dart';
import 'package:xml/xml.dart';

void main() {
  test('parsed group layers keep the group layer type', () {
    final map = TileMapParser.parseTmx(
      File('./test/fixtures/complexmap_infinite.tmx').readAsStringSync(),
    );

    final group = map.layerByName('group_layer');
    expect(group, isA<Group>());
    expect(group.type, LayerType.group);
  });

  test('group layers serialize recursively', () {
    final map = TiledMap(
      width: 1,
      height: 1,
      tileWidth: 32,
      tileHeight: 32,
      layers: [
        Group(
          name: 'group',
          layers: [
            TileLayer(
              name: 'tile layer',
              width: 1,
              height: 1,
              data: [1],
            ),
          ],
        ),
      ],
    );

    final document = TileMapConverter.convertToTmx(map);
    final group = document.findAllElements('group').single;
    expect(group.getAttribute('name'), 'group');
    expect(group.findElements('layer'), hasLength(1));
  });

  test('infinite layer chunks survive TMX serialization', () {
    final source = File('./test/fixtures/complexmap_infinite.tmx')
        .readAsStringSync();
    final inputCount = XmlDocument.parse(source)
        .findAllElements('chunk')
        .length;
    final map = TileMapParser.parseTmx(source);

    final document = TileMapConverter.convertToTmx(map);

    expect(inputCount, greaterThan(0));
    expect(document.findAllElements('chunk'), hasLength(inputCount));

    final roundTripped = TileMapParser.parseTmx(
      document.toXmlString(pretty: true),
    );
    final inputChunks = map.layers.whereType<TileLayer>().first.chunks!;
    final outputChunks = roundTripped.layers
        .whereType<TileLayer>()
        .first
        .chunks!;
    expect(outputChunks.first.data, inputChunks.first.data);
  });

  test('object shape markers, points, and properties serialize', () {
    final object = TiledObject(
      id: 7,
      ellipse: true,
      polygon: [Point(x: 0, y: 0), Point(x: 1.5, y: 2)],
      properties: CustomProperties({
        'hitpoints': IntProperty(name: 'hitpoints', value: 3),
      }),
    );
    final converter = TmxConverter(XmlElement(XmlName('object')));

    object.convert(converter);

    expect(converter.result.findElements('ellipse'), hasLength(1));
    final polygon = converter.result.findElements('polygon').single;
    expect(polygon.getAttribute('points'), '0,0 1.5,2');
    final property = converter.result
        .findElements('properties')
        .single
        .findElements('property')
        .single;
    expect(property.getAttribute('name'), 'hitpoints');
    expect(property.getAttribute('value'), '3');
  });

  test('object group default color is canonical hex', () {
    expect(ObjectGroup.defaultColorHex, '#a0a0a4');
  });

  test('text formatting uses canonical lowercase TMX attributes', () {
    final element = XmlDocument.parse('''<object id="1">
      <text fontfamily="serif" pixelsize="24" halign="center" valign="bottom">Hello</text>
    </object>''').rootElement;

    final object = TiledObject.parse(XmlParser(element));

    expect(object.text?.fontFamily, 'serif');
    expect(object.text?.pixelSize, 24);
    expect(object.text?.hAlign, HAlign.center);
    expect(object.text?.vAlign, VAlign.bottom);

    final converter = TmxConverter(XmlElement(XmlName('object')));
    object.convert(converter);
    final text = converter.result.findElements('text').single;
    expect(text.getAttribute('fontfamily'), 'serif');
    expect(text.getAttribute('pixelsize'), '24');
    expect(text.getAttribute('halign'), 'center');
    expect(text.getAttribute('valign'), 'bottom');
  });
}
