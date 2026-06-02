import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_response.freezed.dart';
part 'user_response.g.dart';

@freezed
sealed class UserResponse with _$UserResponse {
  const factory UserResponse({
    @JsonKey(name: 'user_name') required String userName,
    required String phone,
    required bool gender,
    @JsonKey(name: 'birth_date') required String birthDate,
    @JsonKey(name: 'is_site') required bool isSite,
  }) = _UserResponse;

  factory UserResponse.fromJson(Map<String, dynamic> json) =>
      _$UserResponseFromJson(json);
}
