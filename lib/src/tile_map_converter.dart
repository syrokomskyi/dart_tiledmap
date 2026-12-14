part of '../dart_tiledmap.dart';

class TileMapConverter {
  static Map<String, dynamic> convertToJson(TiledMap map) {
    throw UnimplementedError();
  }

  static XmlDocument convertToTmx(TiledMap map) {
    final converter = TmxConverter();
    map.convert(converter);

    return converter.document;
  }
}
