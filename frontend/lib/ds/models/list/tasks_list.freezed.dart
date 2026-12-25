// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tasks_list.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TasksList implements DiagnosticableTreeMixin {

 int get id; String get name; int get folderId; EntityColor get color;
/// Create a copy of TasksList
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TasksListCopyWith<TasksList> get copyWith => _$TasksListCopyWithImpl<TasksList>(this as TasksList, _$identity);

  /// Serializes this TasksList to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as TasksList;
  properties
    ..add(DiagnosticsProperty('type', 'TasksList'))
    ..add(DiagnosticsProperty('id', _this.id))..add(DiagnosticsProperty('name', _this.name))..add(DiagnosticsProperty('folderId', _this.folderId))..add(DiagnosticsProperty('color', _this.color));
}

@override
bool operator ==(Object other) {
  final _this = this as TasksList;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TasksList&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.folderId, _this.folderId) || other.folderId == _this.folderId)&&(identical(other.color, _this.color) || other.color == _this.color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TasksList;
  return Object.hash(runtimeType,_this.id,_this.name,_this.folderId,_this.color);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as TasksList;
  return 'TasksList(id: ${_this.id}, name: ${_this.name}, folderId: ${_this.folderId}, color: ${_this.color})';
}


}

/// @nodoc
abstract mixin class $TasksListCopyWith<$Res>  {
  factory $TasksListCopyWith(TasksList value, $Res Function(TasksList) _then) = _$TasksListCopyWithImpl;
@useResult
$Res call({
 int id, String name, int folderId, EntityColor color
});


$EntityColorCopyWith<$Res> get color;

}
/// @nodoc
class _$TasksListCopyWithImpl<$Res>
    implements $TasksListCopyWith<$Res> {
  _$TasksListCopyWithImpl(this._self, this._then);

  final TasksList _self;
  final $Res Function(TasksList) _then;

/// Create a copy of TasksList
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? folderId = null,Object? color = null,}) {
  return _then(TasksList.List(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,folderId: null == folderId ? _self.folderId : folderId // ignore: cast_nullable_to_non_nullable
as int,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as EntityColor,
  ));
}
/// Create a copy of TasksList
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EntityColorCopyWith<$Res> get color {
  
  return $EntityColorCopyWith<$Res>(_self.color, (value) {
    return _then(_self.copyWith(color: value));
  });
}
}


/// Adds pattern-matching-related methods to [TasksList].
extension TasksListPatterns on TasksList {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _TasksList value)?  List,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TasksList() when List != null:
return List(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _TasksList value)  List,}){
final _that = this;
switch (_that) {
case _TasksList():
return List(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _TasksList value)?  List,}){
final _that = this;
switch (_that) {
case _TasksList() when List != null:
return List(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int id,  String name,  int folderId,  EntityColor color)?  List,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TasksList() when List != null:
return List(_that.id,_that.name,_that.folderId,_that.color);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int id,  String name,  int folderId,  EntityColor color)  List,}) {final _that = this;
switch (_that) {
case _TasksList():
return List(_that.id,_that.name,_that.folderId,_that.color);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int id,  String name,  int folderId,  EntityColor color)?  List,}) {final _that = this;
switch (_that) {
case _TasksList() when List != null:
return List(_that.id,_that.name,_that.folderId,_that.color);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _TasksList with DiagnosticableTreeMixin implements TasksList {
  const _TasksList({required this.id, required this.name, required this.folderId, required this.color});
  factory _TasksList.fromJson(Map<String, dynamic> json) => _$TasksListFromJson(json);

@override final  int id;
@override final  String name;
@override final  int folderId;
@override final  EntityColor color;

/// Create a copy of TasksList
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TasksListCopyWith<_TasksList> get copyWith => __$TasksListCopyWithImpl<_TasksList>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TasksListToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'TasksList.List'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('name', name))..add(DiagnosticsProperty('folderId', folderId))..add(DiagnosticsProperty('color', color));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TasksList&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.folderId, folderId) || other.folderId == folderId)&&(identical(other.color, color) || other.color == color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,folderId,color);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'TasksList.List(id: $id, name: $name, folderId: $folderId, color: $color)';
}


}

/// @nodoc
abstract mixin class _$TasksListCopyWith<$Res> implements $TasksListCopyWith<$Res> {
  factory _$TasksListCopyWith(_TasksList value, $Res Function(_TasksList) _then) = __$TasksListCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, int folderId, EntityColor color
});


@override $EntityColorCopyWith<$Res> get color;

}
/// @nodoc
class __$TasksListCopyWithImpl<$Res>
    implements _$TasksListCopyWith<$Res> {
  __$TasksListCopyWithImpl(this._self, this._then);

  final _TasksList _self;
  final $Res Function(_TasksList) _then;

/// Create a copy of TasksList
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? folderId = null,Object? color = null,}) {
  return _then(_TasksList(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,folderId: null == folderId ? _self.folderId : folderId // ignore: cast_nullable_to_non_nullable
as int,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as EntityColor,
  ));
}

/// Create a copy of TasksList
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EntityColorCopyWith<$Res> get color {
  
  return $EntityColorCopyWith<$Res>(_self.color, (value) {
    return _then(_self.copyWith(color: value));
  });
}
}

// dart format on
