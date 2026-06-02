import 'package:freezed_annotation/freezed_annotation.dart';

part 'sms_cert_number_request.freezed.dart';
part 'sms_cert_number_request.g.dart';

@freezed
sealed class SmsCertNumberRequest with _$SmsCertNumberRequest {
  const factory SmsCertNumberRequest({
    required String phone,
    @JsonKey(name: 'cert_number') required int certNumber,
  }) = _SmsCertNumberRequest;

  factory SmsCertNumberRequest.fromJson(Map<String, dynamic> json) =>
      _$SmsCertNumberRequestFromJson(json);
}
