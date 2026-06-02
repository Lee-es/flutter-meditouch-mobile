import 'package:freezed_annotation/freezed_annotation.dart';

part 'at_refresh_request.freezed.dart';
part 'at_refresh_request.g.dart';

@freezed
sealed class AtRefreshRequest with _$AtRefreshRequest {
  const factory AtRefreshRequest({
    @JsonKey(name: 'refresh_token') required String refreshToken,
  }) = _AtRefreshRequest;

  factory AtRefreshRequest.fromJson(Map<String, dynamic> json) =>
      _$AtRefreshRequestFromJson(json);
}
