import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:meditouch/data/model/response/token_response.dart';

part 'signup_check_response.freezed.dart';
part 'signup_check_response.g.dart';

@freezed
sealed class SignupCheckResponse with _$SignupCheckResponse {
  const factory SignupCheckResponse({
    @JsonKey(name: 'is_signed_up') required bool isSingedUp,
    @JsonKey(name: 'provider_sub') required String? providerSub,
    required TokenResponse? token,
  }) = _SignupCheckResponse;

  factory SignupCheckResponse.fromJson(Map<String, dynamic> json) =>
      _$SignupCheckResponseFromJson(json);
}
