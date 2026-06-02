import 'package:freezed_annotation/freezed_annotation.dart';

part 'mtm_health_data_sync_request.freezed.dart';
part 'mtm_health_data_sync_request.g.dart';

@freezed
sealed class MtmHealthDataSyncRequest with _$MtmHealthDataSyncRequest {
  const factory MtmHealthDataSyncRequest({
    @JsonKey(name: 'start_dt') required DateTime startDateTime,
    @JsonKey(name: 'end_dt') required DateTime endDateTime,
  }) = _MtmHealthDataSyncRequest;

  factory MtmHealthDataSyncRequest.fromJson(Map<String, dynamic> json) =>
      _$MtmHealthDataSyncRequestFromJson(json);
}
