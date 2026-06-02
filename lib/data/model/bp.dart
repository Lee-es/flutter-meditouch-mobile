import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:meditouch/config/config.dart';

part 'bp.freezed.dart';
part 'bp.g.dart';

@freezed
sealed class Bp with _$Bp {
  const Bp._();
  const factory Bp({
    @JsonKey(name: 'data_dt') required DateTime dataDt,
    required int high,
    required int low,
    required int pulse,
    required String memo,
    @JsonKey(name: 'measurement_type') required int measurementType,
  }) = _Bp;

  BP_STATUS get _status => BP_STATUS.fromValues(high: high, low: low);
  BP_STATUS get status => _status;

  factory Bp.fromJson(Map<String, dynamic> json) => _$BpFromJson(json);
}
