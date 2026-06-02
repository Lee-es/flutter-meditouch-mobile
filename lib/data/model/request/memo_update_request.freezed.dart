// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'memo_update_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MemoUpdateRequest {

@JsonKey(name: 'data_dt') DateTime get dataDt; String get memo;@JsonKey(name: 'health_data_type') int get healthDataType;
/// Create a copy of MemoUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemoUpdateRequestCopyWith<MemoUpdateRequest> get copyWith => _$MemoUpdateRequestCopyWithImpl<MemoUpdateRequest>(this as MemoUpdateRequest, _$identity);

  /// Serializes this MemoUpdateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemoUpdateRequest&&(identical(other.dataDt, dataDt) || other.dataDt == dataDt)&&(identical(other.memo, memo) || other.memo == memo)&&(identical(other.healthDataType, healthDataType) || other.healthDataType == healthDataType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dataDt,memo,healthDataType);

@override
String toString() {
  return 'MemoUpdateRequest(dataDt: $dataDt, memo: $memo, healthDataType: $healthDataType)';
}


}

/// @nodoc
abstract mixin class $MemoUpdateRequestCopyWith<$Res>  {
  factory $MemoUpdateRequestCopyWith(MemoUpdateRequest value, $Res Function(MemoUpdateRequest) _then) = _$MemoUpdateRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'data_dt') DateTime dataDt, String memo,@JsonKey(name: 'health_data_type') int healthDataType
});




}
/// @nodoc
class _$MemoUpdateRequestCopyWithImpl<$Res>
    implements $MemoUpdateRequestCopyWith<$Res> {
  _$MemoUpdateRequestCopyWithImpl(this._self, this._then);

  final MemoUpdateRequest _self;
  final $Res Function(MemoUpdateRequest) _then;

/// Create a copy of MemoUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dataDt = null,Object? memo = null,Object? healthDataType = null,}) {
  return _then(_self.copyWith(
dataDt: null == dataDt ? _self.dataDt : dataDt // ignore: cast_nullable_to_non_nullable
as DateTime,memo: null == memo ? _self.memo : memo // ignore: cast_nullable_to_non_nullable
as String,healthDataType: null == healthDataType ? _self.healthDataType : healthDataType // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MemoUpdateRequest].
extension MemoUpdateRequestPatterns on MemoUpdateRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemoUpdateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemoUpdateRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemoUpdateRequest value)  $default,){
final _that = this;
switch (_that) {
case _MemoUpdateRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemoUpdateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _MemoUpdateRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'data_dt')  DateTime dataDt,  String memo, @JsonKey(name: 'health_data_type')  int healthDataType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemoUpdateRequest() when $default != null:
return $default(_that.dataDt,_that.memo,_that.healthDataType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'data_dt')  DateTime dataDt,  String memo, @JsonKey(name: 'health_data_type')  int healthDataType)  $default,) {final _that = this;
switch (_that) {
case _MemoUpdateRequest():
return $default(_that.dataDt,_that.memo,_that.healthDataType);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'data_dt')  DateTime dataDt,  String memo, @JsonKey(name: 'health_data_type')  int healthDataType)?  $default,) {final _that = this;
switch (_that) {
case _MemoUpdateRequest() when $default != null:
return $default(_that.dataDt,_that.memo,_that.healthDataType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemoUpdateRequest implements MemoUpdateRequest {
  const _MemoUpdateRequest({@JsonKey(name: 'data_dt') required this.dataDt, required this.memo, @JsonKey(name: 'health_data_type') required this.healthDataType});
  factory _MemoUpdateRequest.fromJson(Map<String, dynamic> json) => _$MemoUpdateRequestFromJson(json);

@override@JsonKey(name: 'data_dt') final  DateTime dataDt;
@override final  String memo;
@override@JsonKey(name: 'health_data_type') final  int healthDataType;

/// Create a copy of MemoUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemoUpdateRequestCopyWith<_MemoUpdateRequest> get copyWith => __$MemoUpdateRequestCopyWithImpl<_MemoUpdateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemoUpdateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemoUpdateRequest&&(identical(other.dataDt, dataDt) || other.dataDt == dataDt)&&(identical(other.memo, memo) || other.memo == memo)&&(identical(other.healthDataType, healthDataType) || other.healthDataType == healthDataType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dataDt,memo,healthDataType);

@override
String toString() {
  return 'MemoUpdateRequest(dataDt: $dataDt, memo: $memo, healthDataType: $healthDataType)';
}


}

/// @nodoc
abstract mixin class _$MemoUpdateRequestCopyWith<$Res> implements $MemoUpdateRequestCopyWith<$Res> {
  factory _$MemoUpdateRequestCopyWith(_MemoUpdateRequest value, $Res Function(_MemoUpdateRequest) _then) = __$MemoUpdateRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'data_dt') DateTime dataDt, String memo,@JsonKey(name: 'health_data_type') int healthDataType
});




}
/// @nodoc
class __$MemoUpdateRequestCopyWithImpl<$Res>
    implements _$MemoUpdateRequestCopyWith<$Res> {
  __$MemoUpdateRequestCopyWithImpl(this._self, this._then);

  final _MemoUpdateRequest _self;
  final $Res Function(_MemoUpdateRequest) _then;

/// Create a copy of MemoUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dataDt = null,Object? memo = null,Object? healthDataType = null,}) {
  return _then(_MemoUpdateRequest(
dataDt: null == dataDt ? _self.dataDt : dataDt // ignore: cast_nullable_to_non_nullable
as DateTime,memo: null == memo ? _self.memo : memo // ignore: cast_nullable_to_non_nullable
as String,healthDataType: null == healthDataType ? _self.healthDataType : healthDataType // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
