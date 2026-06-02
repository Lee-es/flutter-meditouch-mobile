import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_site_response.freezed.dart';
part 'user_site_response.g.dart';

@freezed
sealed class UserSiteResponse with _$UserSiteResponse {
  const factory UserSiteResponse({
    @JsonKey(name: 'site_name') required String siteName,
    @JsonKey(name: 'site_logo_url') required String siteLogoUrl,
  }) = _UserSiteResponse;

  factory UserSiteResponse.fromJson(Map<String, dynamic> json) =>
      _$UserSiteResponseFromJson(json);
}
