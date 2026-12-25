import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'entity_color.freezed.dart';
part 'entity_color.g.dart';

@freezed
abstract class EntityColor with _$EntityColor {
  const factory EntityColor({
    required int red,
    required int green,
    required int blue,
    required double alpha,
  }) = _EntityColor;

  factory EntityColor.fromJson(Map<String, Object?> json) => _$EntityColorFromJson(json);

  const EntityColor._();

  Color toColor() {
    return Color.fromRGBO(red, green, blue, alpha);
  }
}