// lib/providers/notifier/bp_graph_mode_notifier.dart
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'bp_graph_mode_notifier.g.dart';

/// BP 그래프 모드
/// - day    : RAW 개별 측정 (최근 데이터 기준)
/// - weekly : 주 평균 (dataDt = 해당 주의 시작일)
/// - monthly: 월 평균 (dataDt = 해당 월 1일)
enum BpGraphMode { day, weekly, monthly }

/// Riverpod 3 권장 방식: Notifier 기반 상태 관리
///
/// 사용 예:
///   final mode = ref.watch(bpGraphModeNotifierProvider);
///   ref.read(bpGraphModeNotifierProvider.notifier).setMode(BpGraphMode.weekly);
///
@riverpod
class BpGraphModeNotifier extends _$BpGraphModeNotifier {
  /// 초기 모드: 일(최근 RAW)
  @override
  BpGraphMode build() => BpGraphMode.day;

  /// 특정 모드로 변경
  void setMode(BpGraphMode mode) {
    state = mode;
  }

  /// 편의 메서드: 일/주/월로 바로 전환
  void setDay() => state = BpGraphMode.day;
  void setWeekly() => state = BpGraphMode.weekly;
  void setMonthly() => state = BpGraphMode.monthly;
}
