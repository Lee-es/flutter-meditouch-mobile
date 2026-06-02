// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sms_cert_number_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SmsCertNumberRequest {

 String get phone;@JsonKey(name: 'cert_number') int get certNumber;
/// Create a copy of SmsCertNumberRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SmsCertNumberRequestCopyWith<SmsCertNumberRequest> get copyWith => _$SmsCertNumberRequestCopyWithImpl<SmsCertNumberRequest>(this as SmsCertNumberRequest, _$identity);

  /// Serializes this SmsCertNumberRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SmsCertNumberRequest&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.certNumber, certNumber) || other.certNumber == certNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,phone,certNumber);

@override
String toString() {
  return 'SmsCertNumberRequest(phone: $phone, certNumber: $certNumber)';
}


}

/// @nodoc
abstract mixin class $SmsCertNumberRequestCopyWith<$Res>  {
  factory $SmsCertNumberRequestCopyWith(SmsCertNumberRequest value, $Res Function(SmsCertNumberRequest) _then) = _$SmsCertNumberRequestCopyWithImpl;
@useResult
$Res call({
 String phone,@JsonKey(name: 'cert_number') int certNumber
});




}
/// @nodoc
class _$SmsCertNumberRequestCopyWithImpl<$Res>
    implements $SmsCertNumberRequestCopyWith<$Res> {
  _$SmsCertNumberRequestCopyWithImpl(this._self, this._then);

  final SmsCertNumberRequest _self;
  final $Res Function(SmsCertNumberRequest) _then;

/// Create a copy of SmsCertNumberRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phone = null,Object? certNumber = null,}) {
  return _then(_self.copyWith(
phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,certNumber: null == certNumber ? _self.certNumber : certNumber // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SmsCertNumberRequest].
extension SmsCertNumberRequestPatterns on SmsCertNumberRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SmsCertNumberRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SmsCertNumberRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SmsCertNumberRequest value)  $default,){
final _that = this;
switch (_that) {
case _SmsCertNumberRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SmsCertNumberRequest value)?  $default,){
final _that = this;
switch (_that) {
case _SmsCertNumberRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String phone, @JsonKey(name: 'cert_number')  int certNumber)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SmsCertNumberRequest() when $default != null:
return $default(_that.phone,_that.certNumber);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String phone, @JsonKey(name: 'cert_number')  int certNumber)  $default,) {final _that = this;
switch (_that) {
case _SmsCertNumberRequest():
return $default(_that.phone,_that.certNumber);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String phone, @JsonKey(name: 'cert_number')  int certNumber)?  $default,) {final _that = this;
switch (_that) {
case _SmsCertNumberRequest() when $default != null:
return $default(_that.phone,_that.certNumber);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SmsCertNumberRequest implements SmsCertNumberRequest {
  const _SmsCertNumberRequest({required this.phone, @JsonKey(name: 'cert_number') required this.certNumber});
  factory _SmsCertNumberRequest.fromJson(Map<String, dynamic> json) => _$SmsCertNumberRequestFromJson(json);

@override final  String phone;
@override@JsonKey(name: 'cert_number') final  int certNumber;

/// Create a copy of SmsCertNumberRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SmsCertNumberRequestCopyWith<_SmsCertNumberRequest> get copyWith => __$SmsCertNumberRequestCopyWithImpl<_SmsCertNumberRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SmsCertNumberRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SmsCertNumberRequest&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.certNumber, certNumber) || other.certNumber == certNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,phone,certNumber);

@override
String toString() {
  return 'SmsCertNumberRequest(phone: $phone, certNumber: $certNumber)';
}


}

/// @nodoc
abstract mixin class _$SmsCertNumberRequestCopyWith<$Res> implements $SmsCertNumberRequestCopyWith<$Res> {
  factory _$SmsCertNumberRequestCopyWith(_SmsCertNumberRequest value, $Res Function(_SmsCertNumberRequest) _then) = __$SmsCertNumberRequestCopyWithImpl;
@override @useResult
$Res call({
 String phone,@JsonKey(name: 'cert_number') int certNumber
});




}
/// @nodoc
class __$SmsCertNumberRequestCopyWithImpl<$Res>
    implements _$SmsCertNumberRequestCopyWith<$Res> {
  __$SmsCertNumberRequestCopyWithImpl(this._self, this._then);

  final _SmsCertNumberRequest _self;
  final $Res Function(_SmsCertNumberRequest) _then;

/// Create a copy of SmsCertNumberRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phone = null,Object? certNumber = null,}) {
  return _then(_SmsCertNumberRequest(
phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,certNumber: null == certNumber ? _self.certNumber : certNumber // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
