// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_oauth_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LoginOauthRequest {

 int get provider;@JsonKey(name: 'provider_sub') String get providerSub;
/// Create a copy of LoginOauthRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginOauthRequestCopyWith<LoginOauthRequest> get copyWith => _$LoginOauthRequestCopyWithImpl<LoginOauthRequest>(this as LoginOauthRequest, _$identity);

  /// Serializes this LoginOauthRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginOauthRequest&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.providerSub, providerSub) || other.providerSub == providerSub));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,provider,providerSub);

@override
String toString() {
  return 'LoginOauthRequest(provider: $provider, providerSub: $providerSub)';
}


}

/// @nodoc
abstract mixin class $LoginOauthRequestCopyWith<$Res>  {
  factory $LoginOauthRequestCopyWith(LoginOauthRequest value, $Res Function(LoginOauthRequest) _then) = _$LoginOauthRequestCopyWithImpl;
@useResult
$Res call({
 int provider,@JsonKey(name: 'provider_sub') String providerSub
});




}
/// @nodoc
class _$LoginOauthRequestCopyWithImpl<$Res>
    implements $LoginOauthRequestCopyWith<$Res> {
  _$LoginOauthRequestCopyWithImpl(this._self, this._then);

  final LoginOauthRequest _self;
  final $Res Function(LoginOauthRequest) _then;

/// Create a copy of LoginOauthRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? provider = null,Object? providerSub = null,}) {
  return _then(_self.copyWith(
provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as int,providerSub: null == providerSub ? _self.providerSub : providerSub // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LoginOauthRequest].
extension LoginOauthRequestPatterns on LoginOauthRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoginOauthRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoginOauthRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoginOauthRequest value)  $default,){
final _that = this;
switch (_that) {
case _LoginOauthRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoginOauthRequest value)?  $default,){
final _that = this;
switch (_that) {
case _LoginOauthRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int provider, @JsonKey(name: 'provider_sub')  String providerSub)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoginOauthRequest() when $default != null:
return $default(_that.provider,_that.providerSub);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int provider, @JsonKey(name: 'provider_sub')  String providerSub)  $default,) {final _that = this;
switch (_that) {
case _LoginOauthRequest():
return $default(_that.provider,_that.providerSub);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int provider, @JsonKey(name: 'provider_sub')  String providerSub)?  $default,) {final _that = this;
switch (_that) {
case _LoginOauthRequest() when $default != null:
return $default(_that.provider,_that.providerSub);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LoginOauthRequest implements LoginOauthRequest {
  const _LoginOauthRequest({required this.provider, @JsonKey(name: 'provider_sub') required this.providerSub});
  factory _LoginOauthRequest.fromJson(Map<String, dynamic> json) => _$LoginOauthRequestFromJson(json);

@override final  int provider;
@override@JsonKey(name: 'provider_sub') final  String providerSub;

/// Create a copy of LoginOauthRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginOauthRequestCopyWith<_LoginOauthRequest> get copyWith => __$LoginOauthRequestCopyWithImpl<_LoginOauthRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LoginOauthRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginOauthRequest&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.providerSub, providerSub) || other.providerSub == providerSub));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,provider,providerSub);

@override
String toString() {
  return 'LoginOauthRequest(provider: $provider, providerSub: $providerSub)';
}


}

/// @nodoc
abstract mixin class _$LoginOauthRequestCopyWith<$Res> implements $LoginOauthRequestCopyWith<$Res> {
  factory _$LoginOauthRequestCopyWith(_LoginOauthRequest value, $Res Function(_LoginOauthRequest) _then) = __$LoginOauthRequestCopyWithImpl;
@override @useResult
$Res call({
 int provider,@JsonKey(name: 'provider_sub') String providerSub
});




}
/// @nodoc
class __$LoginOauthRequestCopyWithImpl<$Res>
    implements _$LoginOauthRequestCopyWith<$Res> {
  __$LoginOauthRequestCopyWithImpl(this._self, this._then);

  final _LoginOauthRequest _self;
  final $Res Function(_LoginOauthRequest) _then;

/// Create a copy of LoginOauthRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? provider = null,Object? providerSub = null,}) {
  return _then(_LoginOauthRequest(
provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as int,providerSub: null == providerSub ? _self.providerSub : providerSub // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
