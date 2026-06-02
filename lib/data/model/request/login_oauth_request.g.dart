// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_oauth_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LoginOauthRequest _$LoginOauthRequestFromJson(Map<String, dynamic> json) =>
    _LoginOauthRequest(
      provider: (json['provider'] as num).toInt(),
      providerSub: json['provider_sub'] as String,
    );

Map<String, dynamic> _$LoginOauthRequestToJson(_LoginOauthRequest instance) =>
    <String, dynamic>{
      'provider': instance.provider,
      'provider_sub': instance.providerSub,
    };
