part of '../dart_tiledmap.dart';

class TileMapConverter {
  static XmlDocument convertToTmx(TiledMap map) {
    final converter = TmxConverter();
    map.convert(converter);

    return converter.document;
  }
}
