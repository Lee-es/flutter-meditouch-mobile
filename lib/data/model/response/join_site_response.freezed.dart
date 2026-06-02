// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'join_site_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$JoinSiteResponse {

@JsonKey(name: 'is_joined') bool get isJoined;@JsonKey(name: 'site_name') String? get siteName;@JsonKey(name: 'site_logo_url') String? get siteLogoUrl;
/// Create a copy of JoinSiteResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JoinSiteResponseCopyWith<JoinSiteResponse> get copyWith => _$JoinSiteResponseCopyWithImpl<JoinSiteResponse>(this as JoinSiteResponse, _$identity);

  /// Serializes this JoinSiteResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JoinSiteResponse&&(identical(other.isJoined, isJoined) || other.isJoined == isJoined)&&(identical(other.siteName, siteName) || other.siteName == siteName)&&(identical(other.siteLogoUrl, siteLogoUrl) || other.siteLogoUrl == siteLogoUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isJoined,siteName,siteLogoUrl);

@override
String toString() {
  return 'JoinSiteResponse(isJoined: $isJoined, siteName: $siteName, siteLogoUrl: $siteLogoUrl)';
}


}

/// @nodoc
abstract mixin class $JoinSiteResponseCopyWith<$Res>  {
  factory $JoinSiteResponseCopyWith(JoinSiteResponse value, $Res Function(JoinSiteResponse) _then) = _$JoinSiteResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'is_joined') bool isJoined,@JsonKey(name: 'site_name') String? siteName,@JsonKey(name: 'site_logo_url') String? siteLogoUrl
});




}
/// @nodoc
class _$JoinSiteResponseCopyWithImpl<$Res>
    implements $JoinSiteResponseCopyWith<$Res> {
  _$JoinSiteResponseCopyWithImpl(this._self, this._then);

  final JoinSiteResponse _self;
  final $Res Function(JoinSiteResponse) _then;

/// Create a copy of JoinSiteResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isJoined = null,Object? siteName = freezed,Object? siteLogoUrl = freezed,}) {
  return _then(_self.copyWith(
isJoined: null == isJoined ? _self.isJoined : isJoined // ignore: cast_nullable_to_non_nullable
as bool,siteName: freezed == siteName ? _self.siteName : siteName // ignore: cast_nullable_to_non_nullable
as String?,siteLogoUrl: freezed == siteLogoUrl ? _self.siteLogoUrl : siteLogoUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [JoinSiteResponse].
extension JoinSiteResponsePatterns on JoinSiteResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JoinSiteResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JoinSiteResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JoinSiteResponse value)  $default,){
final _that = this;
switch (_that) {
case _JoinSiteResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JoinSiteResponse value)?  $default,){
final _that = this;
switch (_that) {
case _JoinSiteResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'is_joined')  bool isJoined, @JsonKey(name: 'site_name')  String? siteName, @JsonKey(name: 'site_logo_url')  String? siteLogoUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JoinSiteResponse() when $default != null:
return $default(_that.isJoined,_that.siteName,_that.siteLogoUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'is_joined')  bool isJoined, @JsonKey(name: 'site_name')  String? siteName, @JsonKey(name: 'site_logo_url')  String? siteLogoUrl)  $default,) {final _that = this;
switch (_that) {
case _JoinSiteResponse():
return $default(_that.isJoined,_that.siteName,_that.siteLogoUrl);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'is_joined')  bool isJoined, @JsonKey(name: 'site_name')  String? siteName, @JsonKey(name: 'site_logo_url')  String? siteLogoUrl)?  $default,) {final _that = this;
switch (_that) {
case _JoinSiteResponse() when $default != null:
return $default(_that.isJoined,_that.siteName,_that.siteLogoUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _JoinSiteResponse implements JoinSiteResponse {
  const _JoinSiteResponse({@JsonKey(name: 'is_joined') required this.isJoined, @JsonKey(name: 'site_name') required this.siteName, @JsonKey(name: 'site_logo_url') required this.siteLogoUrl});
  factory _JoinSiteResponse.fromJson(Map<String, dynamic> json) => _$JoinSiteResponseFromJson(json);

@override@JsonKey(name: 'is_joined') final  bool isJoined;
@override@JsonKey(name: 'site_name') final  String? siteName;
@override@JsonKey(name: 'site_logo_url') final  String? siteLogoUrl;

/// Create a copy of JoinSiteResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JoinSiteResponseCopyWith<_JoinSiteResponse> get copyWith => __$JoinSiteResponseCopyWithImpl<_JoinSiteResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JoinSiteResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JoinSiteResponse&&(identical(other.isJoined, isJoined) || other.isJoined == isJoined)&&(identical(other.siteName, siteName) || other.siteName == siteName)&&(identical(other.siteLogoUrl, siteLogoUrl) || other.siteLogoUrl == siteLogoUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isJoined,siteName,siteLogoUrl);

@override
String toString() {
  return 'JoinSiteResponse(isJoined: $isJoined, siteName: $siteName, siteLogoUrl: $siteLogoUrl)';
}


}

/// @nodoc
abstract mixin class _$JoinSiteResponseCopyWith<$Res> implements $JoinSiteResponseCopyWith<$Res> {
  factory _$JoinSiteResponseCopyWith(_JoinSiteResponse value, $Res Function(_JoinSiteResponse) _then) = __$JoinSiteResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'is_joined') bool isJoined,@JsonKey(name: 'site_name') String? siteName,@JsonKey(name: 'site_logo_url') String? siteLogoUrl
});




}
/// @nodoc
class __$JoinSiteResponseCopyWithImpl<$Res>
    implements _$JoinSiteResponseCopyWith<$Res> {
  __$JoinSiteResponseCopyWithImpl(this._self, this._then);

  final _JoinSiteResponse _self;
  final $Res Function(_JoinSiteResponse) _then;

/// Create a copy of JoinSiteResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isJoined = null,Object? siteName = freezed,Object? siteLogoUrl = freezed,}) {
  return _then(_JoinSiteResponse(
isJoined: null == isJoined ? _self.isJoined : isJoined // ignore: cast_nullable_to_non_nullable
as bool,siteName: freezed == siteName ? _self.siteName : siteName // ignore: cast_nullable_to_non_nullable
as String?,siteLogoUrl: freezed == siteLogoUrl ? _self.siteLogoUrl : siteLogoUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
