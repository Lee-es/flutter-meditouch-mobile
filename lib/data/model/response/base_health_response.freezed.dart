// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'base_health_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BaseHealthResponse<T> {

 int get length; List<T> get result;
/// Create a copy of BaseHealthResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BaseHealthResponseCopyWith<T, BaseHealthResponse<T>> get copyWith => _$BaseHealthResponseCopyWithImpl<T, BaseHealthResponse<T>>(this as BaseHealthResponse<T>, _$identity);

  /// Serializes this BaseHealthResponse to a JSON map.
  Map<String, dynamic> toJson(Object? Function(T) toJsonT);


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseHealthResponse<T>&&(identical(other.length, length) || other.length == length)&&const DeepCollectionEquality().equals(other.result, result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,length,const DeepCollectionEquality().hash(result));

@override
String toString() {
  return 'BaseHealthResponse<$T>(length: $length, result: $result)';
}


}

/// @nodoc
abstract mixin class $BaseHealthResponseCopyWith<T,$Res>  {
  factory $BaseHealthResponseCopyWith(BaseHealthResponse<T> value, $Res Function(BaseHealthResponse<T>) _then) = _$BaseHealthResponseCopyWithImpl;
@useResult
$Res call({
 int length, List<T> result
});




}
/// @nodoc
class _$BaseHealthResponseCopyWithImpl<T,$Res>
    implements $BaseHealthResponseCopyWith<T, $Res> {
  _$BaseHealthResponseCopyWithImpl(this._self, this._then);

  final BaseHealthResponse<T> _self;
  final $Res Function(BaseHealthResponse<T>) _then;

/// Create a copy of BaseHealthResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? length = null,Object? result = null,}) {
  return _then(_self.copyWith(
length: null == length ? _self.length : length // ignore: cast_nullable_to_non_nullable
as int,result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as List<T>,
  ));
}

}


/// Adds pattern-matching-related methods to [BaseHealthResponse].
extension BaseHealthResponsePatterns<T> on BaseHealthResponse<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BaseHealthResponse<T> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BaseHealthResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BaseHealthResponse<T> value)  $default,){
final _that = this;
switch (_that) {
case _BaseHealthResponse():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BaseHealthResponse<T> value)?  $default,){
final _that = this;
switch (_that) {
case _BaseHealthResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int length,  List<T> result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BaseHealthResponse() when $default != null:
return $default(_that.length,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int length,  List<T> result)  $default,) {final _that = this;
switch (_that) {
case _BaseHealthResponse():
return $default(_that.length,_that.result);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int length,  List<T> result)?  $default,) {final _that = this;
switch (_that) {
case _BaseHealthResponse() when $default != null:
return $default(_that.length,_that.result);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(genericArgumentFactories: true)

class _BaseHealthResponse<T> implements BaseHealthResponse<T> {
  const _BaseHealthResponse({required this.length, required final  List<T> result}): _result = result;
  factory _BaseHealthResponse.fromJson(Map<String, dynamic> json,T Function(Object?) fromJsonT) => _$BaseHealthResponseFromJson(json,fromJsonT);

@override final  int length;
 final  List<T> _result;
@override List<T> get result {
  if (_result is EqualUnmodifiableListView) return _result;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_result);
}


/// Create a copy of BaseHealthResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BaseHealthResponseCopyWith<T, _BaseHealthResponse<T>> get copyWith => __$BaseHealthResponseCopyWithImpl<T, _BaseHealthResponse<T>>(this, _$identity);

@override
Map<String, dynamic> toJson(Object? Function(T) toJsonT) {
  return _$BaseHealthResponseToJson<T>(this, toJsonT);
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BaseHealthResponse<T>&&(identical(other.length, length) || other.length == length)&&const DeepCollectionEquality().equals(other._result, _result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,length,const DeepCollectionEquality().hash(_result));

@override
String toString() {
  return 'BaseHealthResponse<$T>(length: $length, result: $result)';
}


}

/// @nodoc
abstract mixin class _$BaseHealthResponseCopyWith<T,$Res> implements $BaseHealthResponseCopyWith<T, $Res> {
  factory _$BaseHealthResponseCopyWith(_BaseHealthResponse<T> value, $Res Function(_BaseHealthResponse<T>) _then) = __$BaseHealthResponseCopyWithImpl;
@override @useResult
$Res call({
 int length, List<T> result
});




}
/// @nodoc
class __$BaseHealthResponseCopyWithImpl<T,$Res>
    implements _$BaseHealthResponseCopyWith<T, $Res> {
  __$BaseHealthResponseCopyWithImpl(this._self, this._then);

  final _BaseHealthResponse<T> _self;
  final $Res Function(_BaseHealthResponse<T>) _then;

/// Create a copy of BaseHealthResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? length = null,Object? result = null,}) {
  return _then(_BaseHealthResponse<T>(
length: null == length ? _self.length : length // ignore: cast_nullable_to_non_nullable
as int,result: null == result ? _self._result : result // ignore: cast_nullable_to_non_nullable
as List<T>,
  ));
}


}

// dart format on
