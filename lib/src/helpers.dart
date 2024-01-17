part of dart_tiledmap;

extension NumStringExt on double {
  String get toStringWithouTrailingZeros =>
      floor() == this ? '${floor()}' : '$this';
}
