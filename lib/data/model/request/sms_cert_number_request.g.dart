// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sms_cert_number_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SmsCertNumberRequest _$SmsCertNumberRequestFromJson(
  Map<String, dynamic> json,
) => _SmsCertNumberRequest(
  phone: json['phone'] as String,
  certNumber: (json['cert_number'] as num).toInt(),
);

Map<String, dynamic> _$SmsCertNumberRequestToJson(
  _SmsCertNumberRequest instance,
) => <String, dynamic>{
  'phone': instance.phone,
  'cert_number': instance.certNumber,
};
