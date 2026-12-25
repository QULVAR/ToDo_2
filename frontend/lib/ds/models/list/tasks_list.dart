import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../entity_color/entity_color.dart';

part 'tasks_list.freezed.dart';
part 'tasks_list.g.dart';

@freezed
abstract class TasksList with _$TasksList {
  // ignore: invalid_annotation_target
  @JsonSerializable(explicitToJson: true)
  const factory List({
    required int id,
    required String name,
    required int folderId,
    required EntityColor color
  }) = _TasksList;

  factory TasksList.fromJson(Map<String, Object?> json) => _$TasksListFromJson(json);
}