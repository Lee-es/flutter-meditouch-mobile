import 'package:freezed_annotation/freezed_annotation.dart';

part 'base_health_response.freezed.dart';
part 'base_health_response.g.dart';

@Freezed(genericArgumentFactories: true)
sealed class BaseHealthResponse<T> with _$BaseHealthResponse<T> {
  const factory BaseHealthResponse({
    required int length,
    required List<T> result,
  }) = _BaseHealthResponse<T>;

  factory BaseHealthResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$BaseHealthResponseFromJson(json, fromJsonT);
}
