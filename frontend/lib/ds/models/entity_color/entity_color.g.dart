// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'entity_color.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EntityColor _$EntityColorFromJson(Map<String, dynamic> json) => _EntityColor(
  red: (json['red'] as num).toInt(),
  green: (json['green'] as num).toInt(),
  blue: (json['blue'] as num).toInt(),
  alpha: (json['alpha'] as num).toDouble(),
);

Map<String, dynamic> _$EntityColorToJson(_EntityColor instance) =>
    <String, dynamic>{
      'red': instance.red,
      'green': instance.green,
      'blue': instance.blue,
      'alpha': instance.alpha,
    };
