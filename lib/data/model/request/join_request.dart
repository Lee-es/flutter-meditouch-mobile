import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:meditouch/data/model/response/user_response.dart';

part 'join_request.freezed.dart';
part 'join_request.g.dart';

@freezed
sealed class JoinRequest with _$JoinRequest {
  const factory JoinRequest({
    required int provider,
    @JsonKey(name: 'provider_sub') required String providerSub,
    required String? email,
    required UserResponse user,
  }) = _JoinRequest;

  factory JoinRequest.fromJson(Map<String, dynamic> json) =>
      _$JoinRequestFromJson(json);
}
