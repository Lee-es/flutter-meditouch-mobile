// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mtm_health_data_sync_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MtmHealthDataSyncRequest {

@JsonKey(name: 'start_dt') DateTime get startDateTime;@JsonKey(name: 'end_dt') DateTime get endDateTime;
/// Create a copy of MtmHealthDataSyncRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MtmHealthDataSyncRequestCopyWith<MtmHealthDataSyncRequest> get copyWith => _$MtmHealthDataSyncRequestCopyWithImpl<MtmHealthDataSyncRequest>(this as MtmHealthDataSyncRequest, _$identity);

  /// Serializes this MtmHealthDataSyncRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MtmHealthDataSyncRequest&&(identical(other.startDateTime, startDateTime) || other.startDateTime == startDateTime)&&(identical(other.endDateTime, endDateTime) || other.endDateTime == endDateTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,startDateTime,endDateTime);

@override
String toString() {
  return 'MtmHealthDataSyncRequest(startDateTime: $startDateTime, endDateTime: $endDateTime)';
}


}

/// @nodoc
abstract mixin class $MtmHealthDataSyncRequestCopyWith<$Res>  {
  factory $MtmHealthDataSyncRequestCopyWith(MtmHealthDataSyncRequest value, $Res Function(MtmHealthDataSyncRequest) _then) = _$MtmHealthDataSyncRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'start_dt') DateTime startDateTime,@JsonKey(name: 'end_dt') DateTime endDateTime
});




}
/// @nodoc
class _$MtmHealthDataSyncRequestCopyWithImpl<$Res>
    implements $MtmHealthDataSyncRequestCopyWith<$Res> {
  _$MtmHealthDataSyncRequestCopyWithImpl(this._self, this._then);

  final MtmHealthDataSyncRequest _self;
  final $Res Function(MtmHealthDataSyncRequest) _then;

/// Create a copy of MtmHealthDataSyncRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? startDateTime = null,Object? endDateTime = null,}) {
  return _then(_self.copyWith(
startDateTime: null == startDateTime ? _self.startDateTime : startDateTime // ignore: cast_nullable_to_non_nullable
as DateTime,endDateTime: null == endDateTime ? _self.endDateTime : endDateTime // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [MtmHealthDataSyncRequest].
extension MtmHealthDataSyncRequestPatterns on MtmHealthDataSyncRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MtmHealthDataSyncRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MtmHealthDataSyncRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MtmHealthDataSyncRequest value)  $default,){
final _that = this;
switch (_that) {
case _MtmHealthDataSyncRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MtmHealthDataSyncRequest value)?  $default,){
final _that = this;
switch (_that) {
case _MtmHealthDataSyncRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'start_dt')  DateTime startDateTime, @JsonKey(name: 'end_dt')  DateTime endDateTime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MtmHealthDataSyncRequest() when $default != null:
return $default(_that.startDateTime,_that.endDateTime);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'start_dt')  DateTime startDateTime, @JsonKey(name: 'end_dt')  DateTime endDateTime)  $default,) {final _that = this;
switch (_that) {
case _MtmHealthDataSyncRequest():
return $default(_that.startDateTime,_that.endDateTime);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'start_dt')  DateTime startDateTime, @JsonKey(name: 'end_dt')  DateTime endDateTime)?  $default,) {final _that = this;
switch (_that) {
case _MtmHealthDataSyncRequest() when $default != null:
return $default(_that.startDateTime,_that.endDateTime);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MtmHealthDataSyncRequest implements MtmHealthDataSyncRequest {
  const _MtmHealthDataSyncRequest({@JsonKey(name: 'start_dt') required this.startDateTime, @JsonKey(name: 'end_dt') required this.endDateTime});
  factory _MtmHealthDataSyncRequest.fromJson(Map<String, dynamic> json) => _$MtmHealthDataSyncRequestFromJson(json);

@override@JsonKey(name: 'start_dt') final  DateTime startDateTime;
@override@JsonKey(name: 'end_dt') final  DateTime endDateTime;

/// Create a copy of MtmHealthDataSyncRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MtmHealthDataSyncRequestCopyWith<_MtmHealthDataSyncRequest> get copyWith => __$MtmHealthDataSyncRequestCopyWithImpl<_MtmHealthDataSyncRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MtmHealthDataSyncRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MtmHealthDataSyncRequest&&(identical(other.startDateTime, startDateTime) || other.startDateTime == startDateTime)&&(identical(other.endDateTime, endDateTime) || other.endDateTime == endDateTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,startDateTime,endDateTime);

@override
String toString() {
  return 'MtmHealthDataSyncRequest(startDateTime: $startDateTime, endDateTime: $endDateTime)';
}


}

/// @nodoc
abstract mixin class _$MtmHealthDataSyncRequestCopyWith<$Res> implements $MtmHealthDataSyncRequestCopyWith<$Res> {
  factory _$MtmHealthDataSyncRequestCopyWith(_MtmHealthDataSyncRequest value, $Res Function(_MtmHealthDataSyncRequest) _then) = __$MtmHealthDataSyncRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'start_dt') DateTime startDateTime,@JsonKey(name: 'end_dt') DateTime endDateTime
});




}
/// @nodoc
class __$MtmHealthDataSyncRequestCopyWithImpl<$Res>
    implements _$MtmHealthDataSyncRequestCopyWith<$Res> {
  __$MtmHealthDataSyncRequestCopyWithImpl(this._self, this._then);

  final _MtmHealthDataSyncRequest _self;
  final $Res Function(_MtmHealthDataSyncRequest) _then;

/// Create a copy of MtmHealthDataSyncRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? startDateTime = null,Object? endDateTime = null,}) {
  return _then(_MtmHealthDataSyncRequest(
startDateTime: null == startDateTime ? _self.startDateTime : startDateTime // ignore: cast_nullable_to_non_nullable
as DateTime,endDateTime: null == endDateTime ? _self.endDateTime : endDateTime // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
