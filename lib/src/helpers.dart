part of '../dart_tiledmap.dart';

extension NumStringExt on double {
  String get toStringWithouTrailingZeros =>
      floor() == this ? '${floor()}' : '$this';
}
