// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'refresh_token.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RefreshToken _$RefreshTokenFromJson(Map<String, dynamic> json) =>
    _RefreshToken(
      token: json['token'] as String,
      exp: (json['exp'] as num).toInt(),
    );

Map<String, dynamic> _$RefreshTokenToJson(_RefreshToken instance) =>
    <String, dynamic>{'token': instance.token, 'exp': instance.exp};
