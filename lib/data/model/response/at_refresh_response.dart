import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:meditouch/data/model/access_token.dart';

part 'at_refresh_response.freezed.dart';
part 'at_refresh_response.g.dart';

@freezed
sealed class AtRefreshResponse with _$AtRefreshResponse {
  const factory AtRefreshResponse({
    @JsonKey(name: 'is_logout') required bool isLogout,
    @JsonKey(name: 'access_token') required AccessToken? accessToken,
  }) = _AtRefreshResponse;

  factory AtRefreshResponse.fromJson(Map<String, dynamic> json) =>
      _$AtRefreshResponseFromJson(json);
}
