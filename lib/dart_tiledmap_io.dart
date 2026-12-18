/// Dart VM file-system adapters for `dart_tiledmap`.
///
/// Import this library only in applications or tools that run with `dart:io`.
/// The core `dart_tiledmap` library remains platform-neutral and does not
/// decide how external tileset content is loaded.
library dart_tiledmap_io;

import 'dart:io';

import 'package:dart_tiledmap/dart_tiledmap.dart';
import 'package:xml/xml.dart';

/// A file-backed [TsxProvider] for Dart VM applications.
///
/// The provider stores the original Tiled `source` key as [filename], because
/// `TiledMap` matches providers by that exact key. `basePath` only controls
/// where the file is read from; it does not rewrite the key.
final class FileTsxProvider extends TsxProvider {
  FileTsxProvider._(this.filename, this._source);

  /// Creates a provider from TSX XML already loaded by the caller.
  factory FileTsxProvider.fromString(String filename, String contents) {
    final document = XmlDocument.parse(contents);
    final root = document.rootElement;
    if (root.name.local != 'tileset') {
      throw FormatException(
        'External tileset XML must have a tileset root element.',
        contents,
      );
    }

    return FileTsxProvider._(filename, XmlParser(root));
  }

  /// Reads [key] as a TSX file and returns its provider.
  ///
  /// Relative paths are resolved against the current working directory unless
  /// [basePath] is supplied. [basePath] is useful because TMX `source` keys
  /// are commonly relative to the TMX file rather than the process working
  /// directory.
  static Future<FileTsxProvider> parse(String key, {String? basePath}) async {
    final path = resolvePath(key, basePath: basePath);
    final contents = await File(path).readAsString();
    return FileTsxProvider.fromString(key, contents);
  }

  /// Resolves a TSX key against [basePath] without changing the key itself.
  static String resolvePath(String key, {String? basePath}) {
    if (basePath == null || basePath.isEmpty || _isAbsolutePath(key)) {
      return key;
    }

    final separator = Platform.pathSeparator;
    final normalizedBase = basePath.endsWith(separator)
        ? basePath.substring(0, basePath.length - separator.length)
        : basePath;
    return '$normalizedBase$separator$key';
  }

  static bool _isAbsolutePath(String path) =>
      path.startsWith('/') ||
      path.startsWith(r'\') ||
      RegExp(r'^[a-zA-Z]:[\\/]').hasMatch(path);

  @override
  final String filename;

  final XmlParser _source;

  @override
  Parser getSource(String filename) => _source;

  @override
  Parser? getCachedSource() => _source;
}
