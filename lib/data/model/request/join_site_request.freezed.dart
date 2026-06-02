// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'join_site_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$JoinSiteRequest {

@JsonKey(name: 'site_id') String get siteId;
/// Create a copy of JoinSiteRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JoinSiteRequestCopyWith<JoinSiteRequest> get copyWith => _$JoinSiteRequestCopyWithImpl<JoinSiteRequest>(this as JoinSiteRequest, _$identity);

  /// Serializes this JoinSiteRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JoinSiteRequest&&(identical(other.siteId, siteId) || other.siteId == siteId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,siteId);

@override
String toString() {
  return 'JoinSiteRequest(siteId: $siteId)';
}


}

/// @nodoc
abstract mixin class $JoinSiteRequestCopyWith<$Res>  {
  factory $JoinSiteRequestCopyWith(JoinSiteRequest value, $Res Function(JoinSiteRequest) _then) = _$JoinSiteRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'site_id') String siteId
});




}
/// @nodoc
class _$JoinSiteRequestCopyWithImpl<$Res>
    implements $JoinSiteRequestCopyWith<$Res> {
  _$JoinSiteRequestCopyWithImpl(this._self, this._then);

  final JoinSiteRequest _self;
  final $Res Function(JoinSiteRequest) _then;

/// Create a copy of JoinSiteRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? siteId = null,}) {
  return _then(_self.copyWith(
siteId: null == siteId ? _self.siteId : siteId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [JoinSiteRequest].
extension JoinSiteRequestPatterns on JoinSiteRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JoinSiteRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JoinSiteRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JoinSiteRequest value)  $default,){
final _that = this;
switch (_that) {
case _JoinSiteRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JoinSiteRequest value)?  $default,){
final _that = this;
switch (_that) {
case _JoinSiteRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'site_id')  String siteId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JoinSiteRequest() when $default != null:
return $default(_that.siteId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'site_id')  String siteId)  $default,) {final _that = this;
switch (_that) {
case _JoinSiteRequest():
return $default(_that.siteId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'site_id')  String siteId)?  $default,) {final _that = this;
switch (_that) {
case _JoinSiteRequest() when $default != null:
return $default(_that.siteId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _JoinSiteRequest implements JoinSiteRequest {
  const _JoinSiteRequest({@JsonKey(name: 'site_id') required this.siteId});
  factory _JoinSiteRequest.fromJson(Map<String, dynamic> json) => _$JoinSiteRequestFromJson(json);

@override@JsonKey(name: 'site_id') final  String siteId;

/// Create a copy of JoinSiteRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JoinSiteRequestCopyWith<_JoinSiteRequest> get copyWith => __$JoinSiteRequestCopyWithImpl<_JoinSiteRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JoinSiteRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JoinSiteRequest&&(identical(other.siteId, siteId) || other.siteId == siteId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,siteId);

@override
String toString() {
  return 'JoinSiteRequest(siteId: $siteId)';
}


}

/// @nodoc
abstract mixin class _$JoinSiteRequestCopyWith<$Res> implements $JoinSiteRequestCopyWith<$Res> {
  factory _$JoinSiteRequestCopyWith(_JoinSiteRequest value, $Res Function(_JoinSiteRequest) _then) = __$JoinSiteRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'site_id') String siteId
});




}
/// @nodoc
class __$JoinSiteRequestCopyWithImpl<$Res>
    implements _$JoinSiteRequestCopyWith<$Res> {
  __$JoinSiteRequestCopyWithImpl(this._self, this._then);

  final _JoinSiteRequest _self;
  final $Res Function(_JoinSiteRequest) _then;

/// Create a copy of JoinSiteRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? siteId = null,}) {
  return _then(_JoinSiteRequest(
siteId: null == siteId ? _self.siteId : siteId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
