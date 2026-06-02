// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_site_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserSiteResponse _$UserSiteResponseFromJson(Map<String, dynamic> json) =>
    _UserSiteResponse(
      siteName: json['site_name'] as String,
      siteLogoUrl: json['site_logo_url'] as String,
    );

Map<String, dynamic> _$UserSiteResponseToJson(_UserSiteResponse instance) =>
    <String, dynamic>{
      'site_name': instance.siteName,
      'site_logo_url': instance.siteLogoUrl,
    };
