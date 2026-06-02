// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'memo_update_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MemoUpdateRequest _$MemoUpdateRequestFromJson(Map<String, dynamic> json) =>
    _MemoUpdateRequest(
      dataDt: DateTime.parse(json['data_dt'] as String),
      memo: json['memo'] as String,
      healthDataType: (json['health_data_type'] as num).toInt(),
    );

Map<String, dynamic> _$MemoUpdateRequestToJson(_MemoUpdateRequest instance) =>
    <String, dynamic>{
      'data_dt': instance.dataDt.toIso8601String(),
      'memo': instance.memo,
      'health_data_type': instance.healthDataType,
    };
