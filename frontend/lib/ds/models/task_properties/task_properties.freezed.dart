// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_properties.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TaskProperties implements DiagnosticableTreeMixin {

 int get id; int get taskId; String get description; int? get notificationTime;
/// Create a copy of TaskProperties
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskPropertiesCopyWith<TaskProperties> get copyWith => _$TaskPropertiesCopyWithImpl<TaskProperties>(this as TaskProperties, _$identity);

  /// Serializes this TaskProperties to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as TaskProperties;
  properties
    ..add(DiagnosticsProperty('type', 'TaskProperties'))
    ..add(DiagnosticsProperty('id', _this.id))..add(DiagnosticsProperty('taskId', _this.taskId))..add(DiagnosticsProperty('description', _this.description))..add(DiagnosticsProperty('notificationTime', _this.notificationTime));
}

@override
bool operator ==(Object other) {
  final _this = this as TaskProperties;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskProperties&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.taskId, _this.taskId) || other.taskId == _this.taskId)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.notificationTime, _this.notificationTime) || other.notificationTime == _this.notificationTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TaskProperties;
  return Object.hash(runtimeType,_this.id,_this.taskId,_this.description,_this.notificationTime);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as TaskProperties;
  return 'TaskProperties(id: ${_this.id}, taskId: ${_this.taskId}, description: ${_this.description}, notificationTime: ${_this.notificationTime})';
}


}

/// @nodoc
abstract mixin class $TaskPropertiesCopyWith<$Res>  {
  factory $TaskPropertiesCopyWith(TaskProperties value, $Res Function(TaskProperties) _then) = _$TaskPropertiesCopyWithImpl;
@useResult
$Res call({
 int id, int taskId, String description, int? notificationTime
});




}
/// @nodoc
class _$TaskPropertiesCopyWithImpl<$Res>
    implements $TaskPropertiesCopyWith<$Res> {
  _$TaskPropertiesCopyWithImpl(this._self, this._then);

  final TaskProperties _self;
  final $Res Function(TaskProperties) _then;

/// Create a copy of TaskProperties
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? taskId = null,Object? description = null,Object? notificationTime = freezed,}) {
  return _then(TaskProperties(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as int,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,notificationTime: freezed == notificationTime ? _self.notificationTime : notificationTime // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [TaskProperties].
extension TaskPropertiesPatterns on TaskProperties {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaskProperties value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaskProperties() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaskProperties value)  $default,){
final _that = this;
switch (_that) {
case _TaskProperties():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaskProperties value)?  $default,){
final _that = this;
switch (_that) {
case _TaskProperties() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int taskId,  String description,  int? notificationTime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaskProperties() when $default != null:
return $default(_that.id,_that.taskId,_that.description,_that.notificationTime);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int taskId,  String description,  int? notificationTime)  $default,) {final _that = this;
switch (_that) {
case _TaskProperties():
return $default(_that.id,_that.taskId,_that.description,_that.notificationTime);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int taskId,  String description,  int? notificationTime)?  $default,) {final _that = this;
switch (_that) {
case _TaskProperties() when $default != null:
return $default(_that.id,_that.taskId,_that.description,_that.notificationTime);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TaskProperties with DiagnosticableTreeMixin implements TaskProperties {
  const _TaskProperties({required this.id, required this.taskId, required this.description, required this.notificationTime});
  factory _TaskProperties.fromJson(Map<String, dynamic> json) => _$TaskPropertiesFromJson(json);

@override final  int id;
@override final  int taskId;
@override final  String description;
@override final  int? notificationTime;

/// Create a copy of TaskProperties
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskPropertiesCopyWith<_TaskProperties> get copyWith => __$TaskPropertiesCopyWithImpl<_TaskProperties>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TaskPropertiesToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'TaskProperties'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('taskId', taskId))..add(DiagnosticsProperty('description', description))..add(DiagnosticsProperty('notificationTime', notificationTime));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskProperties&&(identical(other.id, id) || other.id == id)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.description, description) || other.description == description)&&(identical(other.notificationTime, notificationTime) || other.notificationTime == notificationTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,taskId,description,notificationTime);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'TaskProperties(id: $id, taskId: $taskId, description: $description, notificationTime: $notificationTime)';
}


}

/// @nodoc
abstract mixin class _$TaskPropertiesCopyWith<$Res> implements $TaskPropertiesCopyWith<$Res> {
  factory _$TaskPropertiesCopyWith(_TaskProperties value, $Res Function(_TaskProperties) _then) = __$TaskPropertiesCopyWithImpl;
@override @useResult
$Res call({
 int id, int taskId, String description, int? notificationTime
});




}
/// @nodoc
class __$TaskPropertiesCopyWithImpl<$Res>
    implements _$TaskPropertiesCopyWith<$Res> {
  __$TaskPropertiesCopyWithImpl(this._self, this._then);

  final _TaskProperties _self;
  final $Res Function(_TaskProperties) _then;

/// Create a copy of TaskProperties
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? taskId = null,Object? description = null,Object? notificationTime = freezed,}) {
  return _then(_TaskProperties(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as int,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,notificationTime: freezed == notificationTime ? _self.notificationTime : notificationTime // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
