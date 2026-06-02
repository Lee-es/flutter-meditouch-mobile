// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'at_refresh_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AtRefreshResponse _$AtRefreshResponseFromJson(Map<String, dynamic> json) =>
    _AtRefreshResponse(
      isLogout: json['is_logout'] as bool,
      accessToken: json['access_token'] == null
          ? null
          : AccessToken.fromJson(json['access_token'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AtRefreshResponseToJson(_AtRefreshResponse instance) =>
    <String, dynamic>{
      'is_logout': instance.isLogout,
      'access_token': instance.accessToken,
    };
