import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../entity_color/entity_color.dart';

part 'task.freezed.dart';
part 'task.g.dart';

@freezed
abstract class Task with _$Task {
  // ignore: invalid_annotation_target
  @JsonSerializable(explicitToJson: true)
  const factory Task({
    required int id,
    required String name,
    required int listId,
    required EntityColor color
  }) = _Task;

  factory Task.fromJson(Map<String, Object?> json) => _$TaskFromJson(json);
}