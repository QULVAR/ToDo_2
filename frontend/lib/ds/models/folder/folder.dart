import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../entity_color/entity_color.dart';

part 'folder.freezed.dart';
part 'folder.g.dart';

@freezed
abstract class Folder with _$Folder {
  // ignore: invalid_annotation_target
  @JsonSerializable(explicitToJson: true)
  const factory Folder({
    required int id,
    required String name,
    required int userId,
    required EntityColor color
  }) = _Folder;

  factory Folder.fromJson(Map<String, Object?> json) => _$FolderFromJson(json);
}