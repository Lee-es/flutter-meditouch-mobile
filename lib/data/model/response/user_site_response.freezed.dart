// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_site_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserSiteResponse {

@JsonKey(name: 'site_name') String get siteName;@JsonKey(name: 'site_logo_url') String get siteLogoUrl;
/// Create a copy of UserSiteResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserSiteResponseCopyWith<UserSiteResponse> get copyWith => _$UserSiteResponseCopyWithImpl<UserSiteResponse>(this as UserSiteResponse, _$identity);

  /// Serializes this UserSiteResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserSiteResponse&&(identical(other.siteName, siteName) || other.siteName == siteName)&&(identical(other.siteLogoUrl, siteLogoUrl) || other.siteLogoUrl == siteLogoUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,siteName,siteLogoUrl);

@override
String toString() {
  return 'UserSiteResponse(siteName: $siteName, siteLogoUrl: $siteLogoUrl)';
}


}

/// @nodoc
abstract mixin class $UserSiteResponseCopyWith<$Res>  {
  factory $UserSiteResponseCopyWith(UserSiteResponse value, $Res Function(UserSiteResponse) _then) = _$UserSiteResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'site_name') String siteName,@JsonKey(name: 'site_logo_url') String siteLogoUrl
});




}
/// @nodoc
class _$UserSiteResponseCopyWithImpl<$Res>
    implements $UserSiteResponseCopyWith<$Res> {
  _$UserSiteResponseCopyWithImpl(this._self, this._then);

  final UserSiteResponse _self;
  final $Res Function(UserSiteResponse) _then;

/// Create a copy of UserSiteResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? siteName = null,Object? siteLogoUrl = null,}) {
  return _then(_self.copyWith(
siteName: null == siteName ? _self.siteName : siteName // ignore: cast_nullable_to_non_nullable
as String,siteLogoUrl: null == siteLogoUrl ? _self.siteLogoUrl : siteLogoUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UserSiteResponse].
extension UserSiteResponsePatterns on UserSiteResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserSiteResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserSiteResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserSiteResponse value)  $default,){
final _that = this;
switch (_that) {
case _UserSiteResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserSiteResponse value)?  $default,){
final _that = this;
switch (_that) {
case _UserSiteResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'site_name')  String siteName, @JsonKey(name: 'site_logo_url')  String siteLogoUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserSiteResponse() when $default != null:
return $default(_that.siteName,_that.siteLogoUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'site_name')  String siteName, @JsonKey(name: 'site_logo_url')  String siteLogoUrl)  $default,) {final _that = this;
switch (_that) {
case _UserSiteResponse():
return $default(_that.siteName,_that.siteLogoUrl);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'site_name')  String siteName, @JsonKey(name: 'site_logo_url')  String siteLogoUrl)?  $default,) {final _that = this;
switch (_that) {
case _UserSiteResponse() when $default != null:
return $default(_that.siteName,_that.siteLogoUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserSiteResponse implements UserSiteResponse {
  const _UserSiteResponse({@JsonKey(name: 'site_name') required this.siteName, @JsonKey(name: 'site_logo_url') required this.siteLogoUrl});
  factory _UserSiteResponse.fromJson(Map<String, dynamic> json) => _$UserSiteResponseFromJson(json);

@override@JsonKey(name: 'site_name') final  String siteName;
@override@JsonKey(name: 'site_logo_url') final  String siteLogoUrl;

/// Create a copy of UserSiteResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserSiteResponseCopyWith<_UserSiteResponse> get copyWith => __$UserSiteResponseCopyWithImpl<_UserSiteResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserSiteResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserSiteResponse&&(identical(other.siteName, siteName) || other.siteName == siteName)&&(identical(other.siteLogoUrl, siteLogoUrl) || other.siteLogoUrl == siteLogoUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,siteName,siteLogoUrl);

@override
String toString() {
  return 'UserSiteResponse(siteName: $siteName, siteLogoUrl: $siteLogoUrl)';
}


}

/// @nodoc
abstract mixin class _$UserSiteResponseCopyWith<$Res> implements $UserSiteResponseCopyWith<$Res> {
  factory _$UserSiteResponseCopyWith(_UserSiteResponse value, $Res Function(_UserSiteResponse) _then) = __$UserSiteResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'site_name') String siteName,@JsonKey(name: 'site_logo_url') String siteLogoUrl
});




}
/// @nodoc
class __$UserSiteResponseCopyWithImpl<$Res>
    implements _$UserSiteResponseCopyWith<$Res> {
  __$UserSiteResponseCopyWithImpl(this._self, this._then);

  final _UserSiteResponse _self;
  final $Res Function(_UserSiteResponse) _then;

/// Create a copy of UserSiteResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? siteName = null,Object? siteLogoUrl = null,}) {
  return _then(_UserSiteResponse(
siteName: null == siteName ? _self.siteName : siteName // ignore: cast_nullable_to_non_nullable
as String,siteLogoUrl: null == siteLogoUrl ? _self.siteLogoUrl : siteLogoUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
