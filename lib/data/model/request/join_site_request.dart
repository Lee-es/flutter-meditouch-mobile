import 'package:freezed_annotation/freezed_annotation.dart';

part 'join_site_request.freezed.dart';
part 'join_site_request.g.dart';

@freezed
sealed class JoinSiteRequest with _$JoinSiteRequest {
  const factory JoinSiteRequest({
    @JsonKey(name: 'site_id') required String siteId,
  }) = _JoinSiteRequest;

  factory JoinSiteRequest.fromJson(Map<String, dynamic> json) =>
      _$JoinSiteRequestFromJson(json);
}
