// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'at_refresh_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AtRefreshResponse {

@JsonKey(name: 'is_logout') bool get isLogout;@JsonKey(name: 'access_token') AccessToken? get accessToken;
/// Create a copy of AtRefreshResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AtRefreshResponseCopyWith<AtRefreshResponse> get copyWith => _$AtRefreshResponseCopyWithImpl<AtRefreshResponse>(this as AtRefreshResponse, _$identity);

  /// Serializes this AtRefreshResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AtRefreshResponse&&(identical(other.isLogout, isLogout) || other.isLogout == isLogout)&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isLogout,accessToken);

@override
String toString() {
  return 'AtRefreshResponse(isLogout: $isLogout, accessToken: $accessToken)';
}


}

/// @nodoc
abstract mixin class $AtRefreshResponseCopyWith<$Res>  {
  factory $AtRefreshResponseCopyWith(AtRefreshResponse value, $Res Function(AtRefreshResponse) _then) = _$AtRefreshResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'is_logout') bool isLogout,@JsonKey(name: 'access_token') AccessToken? accessToken
});


$AccessTokenCopyWith<$Res>? get accessToken;

}
/// @nodoc
class _$AtRefreshResponseCopyWithImpl<$Res>
    implements $AtRefreshResponseCopyWith<$Res> {
  _$AtRefreshResponseCopyWithImpl(this._self, this._then);

  final AtRefreshResponse _self;
  final $Res Function(AtRefreshResponse) _then;

/// Create a copy of AtRefreshResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLogout = null,Object? accessToken = freezed,}) {
  return _then(_self.copyWith(
isLogout: null == isLogout ? _self.isLogout : isLogout // ignore: cast_nullable_to_non_nullable
as bool,accessToken: freezed == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as AccessToken?,
  ));
}
/// Create a copy of AtRefreshResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AccessTokenCopyWith<$Res>? get accessToken {
    if (_self.accessToken == null) {
    return null;
  }

  return $AccessTokenCopyWith<$Res>(_self.accessToken!, (value) {
    return _then(_self.copyWith(accessToken: value));
  });
}
}


/// Adds pattern-matching-related methods to [AtRefreshResponse].
extension AtRefreshResponsePatterns on AtRefreshResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AtRefreshResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AtRefreshResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AtRefreshResponse value)  $default,){
final _that = this;
switch (_that) {
case _AtRefreshResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AtRefreshResponse value)?  $default,){
final _that = this;
switch (_that) {
case _AtRefreshResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'is_logout')  bool isLogout, @JsonKey(name: 'access_token')  AccessToken? accessToken)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AtRefreshResponse() when $default != null:
return $default(_that.isLogout,_that.accessToken);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'is_logout')  bool isLogout, @JsonKey(name: 'access_token')  AccessToken? accessToken)  $default,) {final _that = this;
switch (_that) {
case _AtRefreshResponse():
return $default(_that.isLogout,_that.accessToken);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'is_logout')  bool isLogout, @JsonKey(name: 'access_token')  AccessToken? accessToken)?  $default,) {final _that = this;
switch (_that) {
case _AtRefreshResponse() when $default != null:
return $default(_that.isLogout,_that.accessToken);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AtRefreshResponse implements AtRefreshResponse {
  const _AtRefreshResponse({@JsonKey(name: 'is_logout') required this.isLogout, @JsonKey(name: 'access_token') required this.accessToken});
  factory _AtRefreshResponse.fromJson(Map<String, dynamic> json) => _$AtRefreshResponseFromJson(json);

@override@JsonKey(name: 'is_logout') final  bool isLogout;
@override@JsonKey(name: 'access_token') final  AccessToken? accessToken;

/// Create a copy of AtRefreshResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AtRefreshResponseCopyWith<_AtRefreshResponse> get copyWith => __$AtRefreshResponseCopyWithImpl<_AtRefreshResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AtRefreshResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AtRefreshResponse&&(identical(other.isLogout, isLogout) || other.isLogout == isLogout)&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isLogout,accessToken);

@override
String toString() {
  return 'AtRefreshResponse(isLogout: $isLogout, accessToken: $accessToken)';
}


}

/// @nodoc
abstract mixin class _$AtRefreshResponseCopyWith<$Res> implements $AtRefreshResponseCopyWith<$Res> {
  factory _$AtRefreshResponseCopyWith(_AtRefreshResponse value, $Res Function(_AtRefreshResponse) _then) = __$AtRefreshResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'is_logout') bool isLogout,@JsonKey(name: 'access_token') AccessToken? accessToken
});


@override $AccessTokenCopyWith<$Res>? get accessToken;

}
/// @nodoc
class __$AtRefreshResponseCopyWithImpl<$Res>
    implements _$AtRefreshResponseCopyWith<$Res> {
  __$AtRefreshResponseCopyWithImpl(this._self, this._then);

  final _AtRefreshResponse _self;
  final $Res Function(_AtRefreshResponse) _then;

/// Create a copy of AtRefreshResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLogout = null,Object? accessToken = freezed,}) {
  return _then(_AtRefreshResponse(
isLogout: null == isLogout ? _self.isLogout : isLogout // ignore: cast_nullable_to_non_nullable
as bool,accessToken: freezed == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as AccessToken?,
  ));
}

/// Create a copy of AtRefreshResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AccessTokenCopyWith<$Res>? get accessToken {
    if (_self.accessToken == null) {
    return null;
  }

  return $AccessTokenCopyWith<$Res>(_self.accessToken!, (value) {
    return _then(_self.copyWith(accessToken: value));
  });
}
}

// dart format on
