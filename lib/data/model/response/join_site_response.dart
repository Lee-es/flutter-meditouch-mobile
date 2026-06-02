import 'package:freezed_annotation/freezed_annotation.dart';

part 'join_site_response.freezed.dart';
part 'join_site_response.g.dart';

@freezed
sealed class JoinSiteResponse with _$JoinSiteResponse {
  const factory JoinSiteResponse({
    @JsonKey(name: 'is_joined') required bool isJoined,
    @JsonKey(name: 'site_name') required String? siteName,
    @JsonKey(name: 'site_logo_url') required String? siteLogoUrl,
  }) = _JoinSiteResponse;

  factory JoinSiteResponse.fromJson(Map<String, dynamic> json) =>
      _$JoinSiteResponseFromJson(json);
}
