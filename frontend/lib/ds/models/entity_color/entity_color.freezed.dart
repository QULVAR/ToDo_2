// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'entity_color.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EntityColor implements DiagnosticableTreeMixin {

 int get red; int get green; int get blue; double get alpha;
/// Create a copy of EntityColor
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EntityColorCopyWith<EntityColor> get copyWith => _$EntityColorCopyWithImpl<EntityColor>(this as EntityColor, _$identity);

  /// Serializes this EntityColor to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as EntityColor;
  properties
    ..add(DiagnosticsProperty('type', 'EntityColor'))
    ..add(DiagnosticsProperty('red', _this.red))..add(DiagnosticsProperty('green', _this.green))..add(DiagnosticsProperty('blue', _this.blue))..add(DiagnosticsProperty('alpha', _this.alpha));
}

@override
bool operator ==(Object other) {
  final _this = this as EntityColor;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EntityColor&&(identical(other.red, _this.red) || other.red == _this.red)&&(identical(other.green, _this.green) || other.green == _this.green)&&(identical(other.blue, _this.blue) || other.blue == _this.blue)&&(identical(other.alpha, _this.alpha) || other.alpha == _this.alpha));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EntityColor;
  return Object.hash(runtimeType,_this.red,_this.green,_this.blue,_this.alpha);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as EntityColor;
  return 'EntityColor(red: ${_this.red}, green: ${_this.green}, blue: ${_this.blue}, alpha: ${_this.alpha})';
}


}

/// @nodoc
abstract mixin class $EntityColorCopyWith<$Res>  {
  factory $EntityColorCopyWith(EntityColor value, $Res Function(EntityColor) _then) = _$EntityColorCopyWithImpl;
@useResult
$Res call({
 int red, int green, int blue, double alpha
});




}
/// @nodoc
class _$EntityColorCopyWithImpl<$Res>
    implements $EntityColorCopyWith<$Res> {
  _$EntityColorCopyWithImpl(this._self, this._then);

  final EntityColor _self;
  final $Res Function(EntityColor) _then;

/// Create a copy of EntityColor
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? red = null,Object? green = null,Object? blue = null,Object? alpha = null,}) {
  return _then(EntityColor(
red: null == red ? _self.red : red // ignore: cast_nullable_to_non_nullable
as int,green: null == green ? _self.green : green // ignore: cast_nullable_to_non_nullable
as int,blue: null == blue ? _self.blue : blue // ignore: cast_nullable_to_non_nullable
as int,alpha: null == alpha ? _self.alpha : alpha // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [EntityColor].
extension EntityColorPatterns on EntityColor {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EntityColor value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EntityColor() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EntityColor value)  $default,){
final _that = this;
switch (_that) {
case _EntityColor():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EntityColor value)?  $default,){
final _that = this;
switch (_that) {
case _EntityColor() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int red,  int green,  int blue,  double alpha)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EntityColor() when $default != null:
return $default(_that.red,_that.green,_that.blue,_that.alpha);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int red,  int green,  int blue,  double alpha)  $default,) {final _that = this;
switch (_that) {
case _EntityColor():
return $default(_that.red,_that.green,_that.blue,_that.alpha);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int red,  int green,  int blue,  double alpha)?  $default,) {final _that = this;
switch (_that) {
case _EntityColor() when $default != null:
return $default(_that.red,_that.green,_that.blue,_that.alpha);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EntityColor extends EntityColor with DiagnosticableTreeMixin {
  const _EntityColor({required this.red, required this.green, required this.blue, required this.alpha}): super._();
  factory _EntityColor.fromJson(Map<String, dynamic> json) => _$EntityColorFromJson(json);

@override final  int red;
@override final  int green;
@override final  int blue;
@override final  double alpha;

/// Create a copy of EntityColor
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EntityColorCopyWith<_EntityColor> get copyWith => __$EntityColorCopyWithImpl<_EntityColor>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EntityColorToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'EntityColor'))
    ..add(DiagnosticsProperty('red', red))..add(DiagnosticsProperty('green', green))..add(DiagnosticsProperty('blue', blue))..add(DiagnosticsProperty('alpha', alpha));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EntityColor&&(identical(other.red, red) || other.red == red)&&(identical(other.green, green) || other.green == green)&&(identical(other.blue, blue) || other.blue == blue)&&(identical(other.alpha, alpha) || other.alpha == alpha));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,red,green,blue,alpha);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'EntityColor(red: $red, green: $green, blue: $blue, alpha: $alpha)';
}


}

/// @nodoc
abstract mixin class _$EntityColorCopyWith<$Res> implements $EntityColorCopyWith<$Res> {
  factory _$EntityColorCopyWith(_EntityColor value, $Res Function(_EntityColor) _then) = __$EntityColorCopyWithImpl;
@override @useResult
$Res call({
 int red, int green, int blue, double alpha
});




}
/// @nodoc
class __$EntityColorCopyWithImpl<$Res>
    implements _$EntityColorCopyWith<$Res> {
  __$EntityColorCopyWithImpl(this._self, this._then);

  final _EntityColor _self;
  final $Res Function(_EntityColor) _then;

/// Create a copy of EntityColor
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? red = null,Object? green = null,Object? blue = null,Object? alpha = null,}) {
  return _then(_EntityColor(
red: null == red ? _self.red : red // ignore: cast_nullable_to_non_nullable
as int,green: null == green ? _self.green : green // ignore: cast_nullable_to_non_nullable
as int,blue: null == blue ? _self.blue : blue // ignore: cast_nullable_to_non_nullable
as int,alpha: null == alpha ? _self.alpha : alpha // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
