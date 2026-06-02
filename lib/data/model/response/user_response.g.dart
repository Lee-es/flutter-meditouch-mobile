// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserResponse _$UserResponseFromJson(Map<String, dynamic> json) =>
    _UserResponse(
      userName: json['user_name'] as String,
      phone: json['phone'] as String,
      gender: json['gender'] as bool,
      birthDate: json['birth_date'] as String,
      isSite: json['is_site'] as bool,
    );

Map<String, dynamic> _$UserResponseToJson(_UserResponse instance) =>
    <String, dynamic>{
      'user_name': instance.userName,
      'phone': instance.phone,
      'gender': instance.gender,
      'birth_date': instance.birthDate,
      'is_site': instance.isSite,
    };
