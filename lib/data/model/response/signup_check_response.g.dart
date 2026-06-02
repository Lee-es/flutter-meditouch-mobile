// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signup_check_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SignupCheckResponse _$SignupCheckResponseFromJson(Map<String, dynamic> json) =>
    _SignupCheckResponse(
      isSingedUp: json['is_signed_up'] as bool,
      providerSub: json['provider_sub'] as String?,
      token: json['token'] == null
          ? null
          : TokenResponse.fromJson(json['token'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SignupCheckResponseToJson(
  _SignupCheckResponse instance,
) => <String, dynamic>{
  'is_signed_up': instance.isSingedUp,
  'provider_sub': instance.providerSub,
  'token': instance.token,
};
