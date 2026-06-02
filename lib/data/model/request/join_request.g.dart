// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'join_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_JoinRequest _$JoinRequestFromJson(Map<String, dynamic> json) => _JoinRequest(
  provider: (json['provider'] as num).toInt(),
  providerSub: json['provider_sub'] as String,
  email: json['email'] as String?,
  user: UserResponse.fromJson(json['user'] as Map<String, dynamic>),
);

Map<String, dynamic> _$JoinRequestToJson(_JoinRequest instance) =>
    <String, dynamic>{
      'provider': instance.provider,
      'provider_sub': instance.providerSub,
      'email': instance.email,
      'user': instance.user,
    };
