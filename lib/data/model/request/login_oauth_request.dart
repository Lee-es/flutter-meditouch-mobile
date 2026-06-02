import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_oauth_request.freezed.dart';
part 'login_oauth_request.g.dart';

@freezed
sealed class LoginOauthRequest with _$LoginOauthRequest {
  const factory LoginOauthRequest({
    required int provider,
    @JsonKey(name: 'provider_sub') required String providerSub,
  }) = _LoginOauthRequest;

  factory LoginOauthRequest.fromJson(Map<String, dynamic> json) =>
      _$LoginOauthRequestFromJson(json);
}
