import 'package:meditouch/data/model/response/user_response.dart';

extension UserResponseExt on UserResponse {
  String get formattedPhone {
    final digits = phone.replaceAll(RegExp(r'\D'), '');

    if (digits.length == 11) {
      final p1 = digits.substring(0, 3);
      final p2 = digits.substring(3, 7);
      final p3 = digits.substring(7, 11);
      return '$p1-$p2-$p3';
    }

    return phone;
  }

  String get genderText => gender ? '남성' : '여성';
}
