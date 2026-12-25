// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tasks_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TasksList _$TasksListFromJson(Map<String, dynamic> json) => _TasksList(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  folderId: (json['folderId'] as num).toInt(),
  color: EntityColor.fromJson(json['color'] as Map<String, dynamic>),
);

Map<String, dynamic> _$TasksListToJson(_TasksList instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'folderId': instance.folderId,
      'color': instance.color.toJson(),
    };
