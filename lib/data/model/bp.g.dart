// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Bp _$BpFromJson(Map<String, dynamic> json) => _Bp(
  dataDt: DateTime.parse(json['data_dt'] as String),
  high: (json['high'] as num).toInt(),
  low: (json['low'] as num).toInt(),
  pulse: (json['pulse'] as num).toInt(),
  memo: json['memo'] as String,
  measurementType: (json['measurement_type'] as num).toInt(),
);

Map<String, dynamic> _$BpToJson(_Bp instance) => <String, dynamic>{
  'data_dt': instance.dataDt.toIso8601String(),
  'high': instance.high,
  'low': instance.low,
  'pulse': instance.pulse,
  'memo': instance.memo,
  'measurement_type': instance.measurementType,
};
