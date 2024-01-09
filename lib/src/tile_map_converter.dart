part of tiled;

class TileMapConverter {
  static Map<String, dynamic> convertToJson(TiledMap map) {
    throw UnimplementedError();
  }

  static XmlDocument convertToTmx(TiledMap map) {
    final result = XmlDocument.parse('<map/>');
    map.convert(TmxConverter(result.rootElement));

    return result;
  }
}
