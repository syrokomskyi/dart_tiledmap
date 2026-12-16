// ignore_for_file: avoid_print

import 'package:dart_tiledmap/dart_tiledmap.dart';

void main() {
  const tmx = '''
<map version="1.10" orientation="orthogonal" renderorder="right-down" width="2" height="1" tilewidth="16" tileheight="16" infinite="0" nextlayerid="2" nextobjectid="1">
  <tileset firstgid="1" name="demo" tilewidth="16" tileheight="16" tilecount="1" columns="1">
    <image source="tile.png" width="16" height="16"/>
  </tileset>
  <layer id="1" name="Ground" width="2" height="1">
    <data encoding="csv">1,0</data>
  </layer>
</map>
''';

  final map = TileMapParser.parseTmx(tmx);
  print(
    '${map.width}x${map.height}; '
    'layers=${map.layers.length}; tilesets=${map.tilesets.length}',
  );
}
