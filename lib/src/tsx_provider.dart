part of '../dart_tiledmap.dart';

/// abstract class to be implemented for an external tileset data provider.
abstract class TsxProvider {
  /// Unique filename for the tileset to be loaded. This should match the
  /// 'source' property in the map.tmx file.
  String get filename;

  /// Retrieves the external tileset data given the tileset filename.
  Parser getSource(String filename);

  /// Used when provider implementations cache the data. Returns the cached
  /// data for the exernal tileset.
  Parser? getCachedSource();

  /// Placeholder retained for source compatibility.
  ///
  /// The platform-neutral core library cannot perform file, asset, or network
  /// I/O. Dart VM applications can use `FileTsxProvider.parse` from
  /// `package:dart_tiledmap/dart_tiledmap_io.dart`; other applications should
  /// implement [TsxProvider] for their asset system.
  static Future<TsxProvider> parse(String key) {
    throw UnsupportedError(
      'The pure-Dart core cannot perform tileset I/O. Use FileTsxProvider '
      'from package:dart_tiledmap/dart_tiledmap_io.dart or implement '
      'TsxProvider for the host asset system.',
    );
  }
}
