part of '../dart_tiledmap.dart';

class TmxConverter extends Converter<XmlElement> {
  TmxConverter([super.result]);

  XmlDocument get document {
    final declaration = XmlDeclaration()
      ..version = '1.0'
      ..encoding = 'UTF-8';

    return XmlDocument([declaration, result]);
  }

  @override
  XmlElement constructEmptyResult() => XmlElement(XmlName('map'));

  /// Rename an element if [name] presents.
  @override
  void setChildren(String name, XmlElement value) {
    if (name.isNotEmpty && name != value.name.local) {
      final newValue = XmlElement(XmlName(name), [], value.children);
      value.replace(newValue);
    }
    result.children.add(value);
  }

  @override
  Converter<XmlElement> constructConverter(String name) =>
      TmxConverter(XmlElement(XmlName(name)));

  @override
  void setStringDataOrNothing(String name, String data) {
    final element = name.isEmpty ? result : result.findAllElements(name).last;
    element.innerText = data;
  }

  @override
  void setInnerTextOrNothing(String text) => result.innerText = text;

  @override
  void setValueOrNothing<V>(
    String name,
    V? value, {
    V? defaults,
  }) {
    if (value != defaults) {
      final v = value ?? defaults;
      if (_notEmpty(v)) {
        result.setAttribute(name, v.toString());
      }
    }
  }
}

abstract class Converter<T> {
  Converter(T? result) {
    this.result = result ?? constructEmptyResult();
  }

  late final T result;

  T constructEmptyResult();

  void setChildren(String name, T value);

  void setChildrenAs<V>(
    String name,
    List<V> values,
    T Function(Converter<T> converter, V value) convert,
  ) {
    for (final value in values) {
      final converter = constructConverter(name);
      final r = convert(converter, value);
      setChildren(name, r);
    }
  }

  Converter<T> constructConverter(String name);

  void setBoolOrNothing(
    String name,
    // ignore: avoid_positional_boolean_parameters
    bool? value, {
    bool? defaults,
  }) =>
      setValueOrNothing(
        name,
        (value ?? defaults ?? false) ? 1 : 0,
        defaults: (defaults ?? false) ? 1 : 0,
      );

  /// Fill data a last added element.
  void setDataOrNothing(
    String name,
    List<int> data,
    FileEncoding encoding,
    Compression? compression, {
    int level = 9,
  }) {
    if (data.isEmpty) {
      return;
    }

    if (encoding == FileEncoding.csv) {
      if (compression != null) {
        throw UnsupportedError('CSV data cannot be compressed.');
      }
      setStringDataOrNothing(name, data.join(','));
      return;
    }

    final bytes = <int>[];
    for (final value in data) {
      bytes
        ..add(value & 0xFF)
        ..add((value >> 8) & 0xFF)
        ..add((value >> 16) & 0xFF)
        ..add((value >> 24) & 0xFF);
    }

    late final List<int> compressed;
    switch (compression) {
      case Compression.zlib:
        compressed = const ZLibEncoder().encode(bytes, level: level);
      case Compression.gzip:
        compressed = const GZipEncoder().encode(bytes, level: level);
      case Compression.zstd:
        throw UnsupportedError('zstd is an unsupported compression.');
      default:
        compressed = bytes;
    }

    final encoded = base64.encode(compressed);
    setStringDataOrNothing(name, encoded);
  }

  void setStringDataOrNothing(String name, String data);

  void setInnerTextOrNothing(String text);

  void setCompressionOrNothing(
    String name,
    Compression? value, {
    Compression? defaults,
  }) =>
      setValueOrNothing(name, value?.name, defaults: defaults?.name);

  void setDoubleOrNothing(
    String name,
    double? value, {
    double? defaults,
  }) =>
      setStringOrNothing(
        name,
        value?.toStringWithouTrailingZeros,
        defaults: defaults?.toStringWithouTrailingZeros,
      );

  void setFileEncodingOrNothing(
    String name,
    FileEncoding? value, {
    FileEncoding? defaults,
  }) =>
      setValueOrNothing(name, value?.name, defaults: defaults?.name);

  void setHAlignOrNothing(
    String name,
    HAlign? value, {
    HAlign? defaults,
  }) =>
      setValueOrNothing(name, value?.name, defaults: defaults?.name);

  void setIntOrNothing(
    String name,
    int? value, {
    int? defaults,
  }) =>
      setValueOrNothing(name, value, defaults: defaults);

  void setMapOrientationOrNothing(
    String name,
    MapOrientation? value, {
    MapOrientation? defaults,
  }) =>
      setValueOrNothing(name, value?.name, defaults: defaults?.name);

  void setRenderOrderOrNothing(
    String name,
    RenderOrder? value, {
    RenderOrder? defaults,
  }) =>
      setValueOrNothing(name, value?.name, defaults: defaults?.name);

  void setStaggerAxisOrNothing(
    String name,
    StaggerAxis? value, {
    StaggerAxis? defaults,
  }) =>
      setValueOrNothing(name, value?.name, defaults: defaults?.name);

  void setStaggerIndexOrNothing(
    String name,
    StaggerIndex? value, {
    StaggerIndex? defaults,
  }) =>
      setValueOrNothing(name, value?.name, defaults: defaults?.name);

  void setStringOrNothing(
    String name,
    String? value, {
    String? defaults,
  }) =>
      setValueOrNothing(name, value, defaults: defaults);

  void setTileMapTypeOrNothing(
    String name,
    TileMapType? value, {
    TileMapType? defaults,
  }) =>
      setValueOrNothing(name, value?.name, defaults: defaults?.name);

  void setTilesetTypeOrNothing(
    String name,
    TilesetType? value, {
    TilesetType? defaults,
  }) =>
      setValueOrNothing(name, value?.name, defaults: defaults?.name);

  void setVAlignOrNothing(
    String name,
    VAlign? value, {
    VAlign? defaults,
  }) =>
      setValueOrNothing(name, value?.name, defaults: defaults?.name);

  void setValueOrNothing<V>(
    String name,
    V? value, {
    V? defaults,
  });
}

bool _notEmpty(dynamic v) => !_empty(v);

bool _empty(dynamic v) {
  if (v == null) {
    return true;
  }

  if (v is bool) {
    return v == false;
  }

  if (v is String) {
    return v.isEmpty;
  }

  return false;
}
