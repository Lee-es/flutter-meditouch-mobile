// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'base_health_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BaseHealthResponse<T> _$BaseHealthResponseFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => _BaseHealthResponse<T>(
  length: (json['length'] as num).toInt(),
  result: (json['result'] as List<dynamic>).map(fromJsonT).toList(),
);

Map<String, dynamic> _$BaseHealthResponseToJson<T>(
  _BaseHealthResponse<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  'length': instance.length,
  'result': instance.result.map(toJsonT).toList(),
};
