// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mtm_health_data_sync_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MtmHealthDataSyncRequest _$MtmHealthDataSyncRequestFromJson(
  Map<String, dynamic> json,
) => _MtmHealthDataSyncRequest(
  startDateTime: DateTime.parse(json['start_dt'] as String),
  endDateTime: DateTime.parse(json['end_dt'] as String),
);

Map<String, dynamic> _$MtmHealthDataSyncRequestToJson(
  _MtmHealthDataSyncRequest instance,
) => <String, dynamic>{
  'start_dt': instance.startDateTime.toIso8601String(),
  'end_dt': instance.endDateTime.toIso8601String(),
};
