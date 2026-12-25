import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'task_properties.freezed.dart';
part 'task_properties.g.dart';

@freezed
abstract class TaskProperties with _$TaskProperties {
  const factory TaskProperties({
    required int id,
    required int taskId,
    required String description,
    required int? notificationTime
  }) = _TaskProperties;

  factory TaskProperties.fromJson(Map<String, Object?> json) => _$TaskPropertiesFromJson(json);
}