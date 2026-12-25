// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_properties.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TaskProperties _$TaskPropertiesFromJson(Map<String, dynamic> json) =>
    _TaskProperties(
      id: (json['id'] as num).toInt(),
      taskId: (json['taskId'] as num).toInt(),
      description: json['description'] as String,
      notificationTime: (json['notificationTime'] as num?)?.toInt(),
    );

Map<String, dynamic> _$TaskPropertiesToJson(_TaskProperties instance) =>
    <String, dynamic>{
      'id': instance.id,
      'taskId': instance.taskId,
      'description': instance.description,
      'notificationTime': instance.notificationTime,
    };
