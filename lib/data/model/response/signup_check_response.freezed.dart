// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'signup_check_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SignupCheckResponse {

@JsonKey(name: 'is_signed_up') bool get isSingedUp;@JsonKey(name: 'provider_sub') String? get providerSub; TokenResponse? get token;
/// Create a copy of SignupCheckResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignupCheckResponseCopyWith<SignupCheckResponse> get copyWith => _$SignupCheckResponseCopyWithImpl<SignupCheckResponse>(this as SignupCheckResponse, _$identity);

  /// Serializes this SignupCheckResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignupCheckResponse&&(identical(other.isSingedUp, isSingedUp) || other.isSingedUp == isSingedUp)&&(identical(other.providerSub, providerSub) || other.providerSub == providerSub)&&(identical(other.token, token) || other.token == token));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isSingedUp,providerSub,token);

@override
String toString() {
  return 'SignupCheckResponse(isSingedUp: $isSingedUp, providerSub: $providerSub, token: $token)';
}


}

/// @nodoc
abstract mixin class $SignupCheckResponseCopyWith<$Res>  {
  factory $SignupCheckResponseCopyWith(SignupCheckResponse value, $Res Function(SignupCheckResponse) _then) = _$SignupCheckResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'is_signed_up') bool isSingedUp,@JsonKey(name: 'provider_sub') String? providerSub, TokenResponse? token
});


$TokenResponseCopyWith<$Res>? get token;

}
/// @nodoc
class _$SignupCheckResponseCopyWithImpl<$Res>
    implements $SignupCheckResponseCopyWith<$Res> {
  _$SignupCheckResponseCopyWithImpl(this._self, this._then);

  final SignupCheckResponse _self;
  final $Res Function(SignupCheckResponse) _then;

/// Create a copy of SignupCheckResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isSingedUp = null,Object? providerSub = freezed,Object? token = freezed,}) {
  return _then(_self.copyWith(
isSingedUp: null == isSingedUp ? _self.isSingedUp : isSingedUp // ignore: cast_nullable_to_non_nullable
as bool,providerSub: freezed == providerSub ? _self.providerSub : providerSub // ignore: cast_nullable_to_non_nullable
as String?,token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as TokenResponse?,
  ));
}
/// Create a copy of SignupCheckResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TokenResponseCopyWith<$Res>? get token {
    if (_self.token == null) {
    return null;
  }

  return $TokenResponseCopyWith<$Res>(_self.token!, (value) {
    return _then(_self.copyWith(token: value));
  });
}
}


/// Adds pattern-matching-related methods to [SignupCheckResponse].
extension SignupCheckResponsePatterns on SignupCheckResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SignupCheckResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SignupCheckResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SignupCheckResponse value)  $default,){
final _that = this;
switch (_that) {
case _SignupCheckResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SignupCheckResponse value)?  $default,){
final _that = this;
switch (_that) {
case _SignupCheckResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'is_signed_up')  bool isSingedUp, @JsonKey(name: 'provider_sub')  String? providerSub,  TokenResponse? token)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SignupCheckResponse() when $default != null:
return $default(_that.isSingedUp,_that.providerSub,_that.token);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'is_signed_up')  bool isSingedUp, @JsonKey(name: 'provider_sub')  String? providerSub,  TokenResponse? token)  $default,) {final _that = this;
switch (_that) {
case _SignupCheckResponse():
return $default(_that.isSingedUp,_that.providerSub,_that.token);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'is_signed_up')  bool isSingedUp, @JsonKey(name: 'provider_sub')  String? providerSub,  TokenResponse? token)?  $default,) {final _that = this;
switch (_that) {
case _SignupCheckResponse() when $default != null:
return $default(_that.isSingedUp,_that.providerSub,_that.token);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SignupCheckResponse implements SignupCheckResponse {
  const _SignupCheckResponse({@JsonKey(name: 'is_signed_up') required this.isSingedUp, @JsonKey(name: 'provider_sub') required this.providerSub, required this.token});
  factory _SignupCheckResponse.fromJson(Map<String, dynamic> json) => _$SignupCheckResponseFromJson(json);

@override@JsonKey(name: 'is_signed_up') final  bool isSingedUp;
@override@JsonKey(name: 'provider_sub') final  String? providerSub;
@override final  TokenResponse? token;

/// Create a copy of SignupCheckResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignupCheckResponseCopyWith<_SignupCheckResponse> get copyWith => __$SignupCheckResponseCopyWithImpl<_SignupCheckResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SignupCheckResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignupCheckResponse&&(identical(other.isSingedUp, isSingedUp) || other.isSingedUp == isSingedUp)&&(identical(other.providerSub, providerSub) || other.providerSub == providerSub)&&(identical(other.token, token) || other.token == token));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isSingedUp,providerSub,token);

@override
String toString() {
  return 'SignupCheckResponse(isSingedUp: $isSingedUp, providerSub: $providerSub, token: $token)';
}


}

/// @nodoc
abstract mixin class _$SignupCheckResponseCopyWith<$Res> implements $SignupCheckResponseCopyWith<$Res> {
  factory _$SignupCheckResponseCopyWith(_SignupCheckResponse value, $Res Function(_SignupCheckResponse) _then) = __$SignupCheckResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'is_signed_up') bool isSingedUp,@JsonKey(name: 'provider_sub') String? providerSub, TokenResponse? token
});


@override $TokenResponseCopyWith<$Res>? get token;

}
/// @nodoc
class __$SignupCheckResponseCopyWithImpl<$Res>
    implements _$SignupCheckResponseCopyWith<$Res> {
  __$SignupCheckResponseCopyWithImpl(this._self, this._then);

  final _SignupCheckResponse _self;
  final $Res Function(_SignupCheckResponse) _then;

/// Create a copy of SignupCheckResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isSingedUp = null,Object? providerSub = freezed,Object? token = freezed,}) {
  return _then(_SignupCheckResponse(
isSingedUp: null == isSingedUp ? _self.isSingedUp : isSingedUp // ignore: cast_nullable_to_non_nullable
as bool,providerSub: freezed == providerSub ? _self.providerSub : providerSub // ignore: cast_nullable_to_non_nullable
as String?,token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as TokenResponse?,
  ));
}

/// Create a copy of SignupCheckResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TokenResponseCopyWith<$Res>? get token {
    if (_self.token == null) {
    return null;
  }

  return $TokenResponseCopyWith<$Res>(_self.token!, (value) {
    return _then(_self.copyWith(token: value));
  });
}
}

// dart format on
