// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'join_site_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_JoinSiteResponse _$JoinSiteResponseFromJson(Map<String, dynamic> json) =>
    _JoinSiteResponse(
      isJoined: json['is_joined'] as bool,
      siteName: json['site_name'] as String?,
      siteLogoUrl: json['site_logo_url'] as String?,
    );

Map<String, dynamic> _$JoinSiteResponseToJson(_JoinSiteResponse instance) =>
    <String, dynamic>{
      'is_joined': instance.isJoined,
      'site_name': instance.siteName,
      'site_logo_url': instance.siteLogoUrl,
    };
