import 'package:intl/intl.dart';

class Cast {
  static final DateFormat _dateInfoFormat = DateFormat('yyyy.MM.dd HH:mm');
  static final DateFormat _dateFormat = DateFormat('yyyy.MM.dd');
  static final DateFormat _dateRemoteFormat = DateFormat('yyyy-MM-dd HH:mm:ss');

  static String formatInfoDateTime(DateTime? dt) {
    if (dt == null) return '-'; // ← null 이면 "-" 반환
    return _dateInfoFormat.format(dt);
  }

  static String formatDateTime(DateTime? dt) {
    if (dt == null) return '-'; // ← null 이면 "-" 반환
    return _dateFormat.format(dt);
  }

  static String formatRemoteDateTime(DateTime? dt) {
    if (dt == null) return '-'; // ← null 이면 "-" 반환
    return _dateRemoteFormat.format(dt);
  }

  static String numOrDash(num? v) {
    return v?.toString() ?? '-';
  }

  /// 서버에서 주 평균 데이터는 월요일 데이터 기준으로 계산
  static String formatWeekOfMonthLabel(DateTime date) {
    final monthStr = DateFormat('MM').format(date);
    final firstDayOfMonth = DateTime(date.year, date.month, 1);
    final firstWeekday = firstDayOfMonth.weekday; // 1=월
    final dayOffset = (date.day + (firstWeekday - DateTime.monday)) - 1;
    final weekIndex = (dayOffset ~/ 7) + 1;
    return '$monthStr월 $weekIndex주';
  }
}
