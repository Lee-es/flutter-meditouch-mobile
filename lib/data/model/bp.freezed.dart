// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bp.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Bp {

@JsonKey(name: 'data_dt') DateTime get dataDt; int get high; int get low; int get pulse; String get memo;@JsonKey(name: 'measurement_type') int get measurementType;
/// Create a copy of Bp
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BpCopyWith<Bp> get copyWith => _$BpCopyWithImpl<Bp>(this as Bp, _$identity);

  /// Serializes this Bp to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Bp&&(identical(other.dataDt, dataDt) || other.dataDt == dataDt)&&(identical(other.high, high) || other.high == high)&&(identical(other.low, low) || other.low == low)&&(identical(other.pulse, pulse) || other.pulse == pulse)&&(identical(other.memo, memo) || other.memo == memo)&&(identical(other.measurementType, measurementType) || other.measurementType == measurementType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dataDt,high,low,pulse,memo,measurementType);

@override
String toString() {
  return 'Bp(dataDt: $dataDt, high: $high, low: $low, pulse: $pulse, memo: $memo, measurementType: $measurementType)';
}


}

/// @nodoc
abstract mixin class $BpCopyWith<$Res>  {
  factory $BpCopyWith(Bp value, $Res Function(Bp) _then) = _$BpCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'data_dt') DateTime dataDt, int high, int low, int pulse, String memo,@JsonKey(name: 'measurement_type') int measurementType
});




}
/// @nodoc
class _$BpCopyWithImpl<$Res>
    implements $BpCopyWith<$Res> {
  _$BpCopyWithImpl(this._self, this._then);

  final Bp _self;
  final $Res Function(Bp) _then;

/// Create a copy of Bp
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dataDt = null,Object? high = null,Object? low = null,Object? pulse = null,Object? memo = null,Object? measurementType = null,}) {
  return _then(_self.copyWith(
dataDt: null == dataDt ? _self.dataDt : dataDt // ignore: cast_nullable_to_non_nullable
as DateTime,high: null == high ? _self.high : high // ignore: cast_nullable_to_non_nullable
as int,low: null == low ? _self.low : low // ignore: cast_nullable_to_non_nullable
as int,pulse: null == pulse ? _self.pulse : pulse // ignore: cast_nullable_to_non_nullable
as int,memo: null == memo ? _self.memo : memo // ignore: cast_nullable_to_non_nullable
as String,measurementType: null == measurementType ? _self.measurementType : measurementType // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Bp].
extension BpPatterns on Bp {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Bp value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Bp() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Bp value)  $default,){
final _that = this;
switch (_that) {
case _Bp():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Bp value)?  $default,){
final _that = this;
switch (_that) {
case _Bp() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'data_dt')  DateTime dataDt,  int high,  int low,  int pulse,  String memo, @JsonKey(name: 'measurement_type')  int measurementType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Bp() when $default != null:
return $default(_that.dataDt,_that.high,_that.low,_that.pulse,_that.memo,_that.measurementType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'data_dt')  DateTime dataDt,  int high,  int low,  int pulse,  String memo, @JsonKey(name: 'measurement_type')  int measurementType)  $default,) {final _that = this;
switch (_that) {
case _Bp():
return $default(_that.dataDt,_that.high,_that.low,_that.pulse,_that.memo,_that.measurementType);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'data_dt')  DateTime dataDt,  int high,  int low,  int pulse,  String memo, @JsonKey(name: 'measurement_type')  int measurementType)?  $default,) {final _that = this;
switch (_that) {
case _Bp() when $default != null:
return $default(_that.dataDt,_that.high,_that.low,_that.pulse,_that.memo,_that.measurementType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Bp extends Bp {
  const _Bp({@JsonKey(name: 'data_dt') required this.dataDt, required this.high, required this.low, required this.pulse, required this.memo, @JsonKey(name: 'measurement_type') required this.measurementType}): super._();
  factory _Bp.fromJson(Map<String, dynamic> json) => _$BpFromJson(json);

@override@JsonKey(name: 'data_dt') final  DateTime dataDt;
@override final  int high;
@override final  int low;
@override final  int pulse;
@override final  String memo;
@override@JsonKey(name: 'measurement_type') final  int measurementType;

/// Create a copy of Bp
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BpCopyWith<_Bp> get copyWith => __$BpCopyWithImpl<_Bp>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BpToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Bp&&(identical(other.dataDt, dataDt) || other.dataDt == dataDt)&&(identical(other.high, high) || other.high == high)&&(identical(other.low, low) || other.low == low)&&(identical(other.pulse, pulse) || other.pulse == pulse)&&(identical(other.memo, memo) || other.memo == memo)&&(identical(other.measurementType, measurementType) || other.measurementType == measurementType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dataDt,high,low,pulse,memo,measurementType);

@override
String toString() {
  return 'Bp(dataDt: $dataDt, high: $high, low: $low, pulse: $pulse, memo: $memo, measurementType: $measurementType)';
}


}

/// @nodoc
abstract mixin class _$BpCopyWith<$Res> implements $BpCopyWith<$Res> {
  factory _$BpCopyWith(_Bp value, $Res Function(_Bp) _then) = __$BpCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'data_dt') DateTime dataDt, int high, int low, int pulse, String memo,@JsonKey(name: 'measurement_type') int measurementType
});




}
/// @nodoc
class __$BpCopyWithImpl<$Res>
    implements _$BpCopyWith<$Res> {
  __$BpCopyWithImpl(this._self, this._then);

  final _Bp _self;
  final $Res Function(_Bp) _then;

/// Create a copy of Bp
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dataDt = null,Object? high = null,Object? low = null,Object? pulse = null,Object? memo = null,Object? measurementType = null,}) {
  return _then(_Bp(
dataDt: null == dataDt ? _self.dataDt : dataDt // ignore: cast_nullable_to_non_nullable
as DateTime,high: null == high ? _self.high : high // ignore: cast_nullable_to_non_nullable
as int,low: null == low ? _self.low : low // ignore: cast_nullable_to_non_nullable
as int,pulse: null == pulse ? _self.pulse : pulse // ignore: cast_nullable_to_non_nullable
as int,memo: null == memo ? _self.memo : memo // ignore: cast_nullable_to_non_nullable
as String,measurementType: null == measurementType ? _self.measurementType : measurementType // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
