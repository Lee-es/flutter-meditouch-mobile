import 'package:freezed_annotation/freezed_annotation.dart';

part 'memo_update_request.freezed.dart';
part 'memo_update_request.g.dart';

@freezed
sealed class MemoUpdateRequest with _$MemoUpdateRequest {
  const factory MemoUpdateRequest({
    @JsonKey(name: 'data_dt') required DateTime dataDt,
    required String memo,
    @JsonKey(name: 'health_data_type') required int healthDataType,
  }) = _MemoUpdateRequest;

  factory MemoUpdateRequest.fromJson(Map<String, dynamic> json) =>
      _$MemoUpdateRequestFromJson(json);
}
