// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Task _$TaskFromJson(Map<String, dynamic> json) => _Task(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  listId: (json['listId'] as num).toInt(),
  color: EntityColor.fromJson(json['color'] as Map<String, dynamic>),
);

Map<String, dynamic> _$TaskToJson(_Task instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'listId': instance.listId,
  'color': instance.color.toJson(),
};
