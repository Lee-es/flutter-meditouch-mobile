import 'package:flutter/material.dart';
import 'package:meditouch/config/service_locator.dart';
import 'package:meditouch/core/utils/network_utils.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:meditouch/data/model/bp.dart';
import 'package:meditouch/data/repository/bp_repository.dart';

part 'bp_notifier.g.dart';

/// 앱 전체에서 공유할 혈압 상태 모델.
///
/// - items: 최신순(data_dt DESC) 리스트
/// - isSyncing: 초기 동기화(로컬+원격) 중인지 여부
/// - isLoadingMore: 이전 데이터 추가 로딩 중 여부
/// - errorMessage: UI에서 표시할 에러 메시지
class BpState {
  final List<Bp> items;
  final bool isSyncing;
  final bool isLoadingMore;
  final String? errorMessage;
  // ── 그래프용 추가 데이터 ──
  final List<Bp> weeklyAverages; // 주 평균 리스트
  final List<Bp> monthlyAverages; // 월 평균 리스트

  final bool isWeeklyLoading; // 주 평균 로딩 중
  final bool isMonthlyLoading;

  const BpState({
    this.items = const [],
    this.isSyncing = false,
    this.isLoadingMore = false,
    this.errorMessage,
    this.weeklyAverages = const [],
    this.monthlyAverages = const [],
    this.isMonthlyLoading = false,
    this.isWeeklyLoading = false,
  });

  BpState copyWith({
    List<Bp>? items,
    bool? isSyncing,
    bool? isLoadingMore,
    String? errorMessage,
    List<Bp>? weeklyAverages,
    List<Bp>? monthlyAverages,
    bool? isWeeklyLoading,
    bool? isMonthlyLoading,
  }) {
    return BpState(
      items: items ?? this.items,
      isSyncing: isSyncing ?? this.isSyncing,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      errorMessage: errorMessage,
      weeklyAverages: weeklyAverages ?? this.weeklyAverages,
      monthlyAverages: monthlyAverages ?? this.monthlyAverages,
      isWeeklyLoading: isWeeklyLoading ?? this.isWeeklyLoading,
      isMonthlyLoading: isMonthlyLoading ?? this.isMonthlyLoading,
    );
  }

  BpLatestPair? get latestPairOrNull {
    if (items.isEmpty) return null;
    if (items.length == 1) {
      return BpLatestPair(prev: items[0], curr: items[0]);
    }
    return BpLatestPair(prev: items[1], curr: items[0]);
  }

  static const BpState initial = BpState();
}

/// 홈 카드 등에서 사용할 prev/curr 페어.
///
/// - items.isEmpty      → null 반환
/// - items.length == 1  → prev, curr 둘 다 동일한 item
/// - items.length >= 2  → curr = items[0], prev = items[1]
class BpLatestPair {
  final Bp prev;
  final Bp curr;

  const BpLatestPair({required this.prev, required this.curr});
}

/// 앱 전역에서 공유하는 혈압 스토어.
///
/// - Home / Info / Graph / Statistics 등 여러 화면에서 같은 상태를 공유.
/// - BpRepository 를 사용해 로컬 + 원격 동기화, 이전 데이터 로딩을 담당.
///
/// @Riverpod(keepAlive: true)
///  - 화면이 모두 사라져도 상태를 유지 (앱 살아있는 동안 캐싱 효과)
@Riverpod(keepAlive: true)
class BpNotifier extends _$BpNotifier {
  late final BpRepository _repository;

  @override
  BpState build() {
    // Provider DI
    _repository = ServiceLocator().bpRepository;
    // 초기 상태
    return BpState.initial;
  }

  /// 초기 동기화 혹은 화면에서 "새로고침" 시 호출.
  ///
  /// - 로컬 DB에서 우선 읽고
  /// - 그 다음 원격 데이터를 가져와 동기화
  /// - 결과를 상태에 반영
  Future<void> sync() async {
    if (state.isSyncing) return;

    state = state.copyWith(isSyncing: true, errorMessage: null);

    try {
      final hasNetwork = await NetworkUtils.hasNetworkConnection();
      final List<Bp> list;
      if (!hasNetwork) {
        // 네트워크 없음 → 로컬 DB만 사용
        list = await _repository.getLatestFromLocal();
      } else {
        // 네트워크 있음 → loadLatestAndSync() 시도
        list = await _repository.loadLatestAndSync();
      }

      state = state.copyWith(items: list, isSyncing: false, errorMessage: null);
    } catch (e, st) {
      debugPrint('[BpNotifier] sync error: $e');
      debugPrint('$st');
      state = state.copyWith(
        isSyncing: false,
        errorMessage: '혈압 데이터를 동기화하는 중 오류가 발생했습니다.',
      );
    }
  }

  /// "이전 데이터 더보기" 시 사용 (그래프/리스트 등에서 과거 데이터 추가 로딩).
  Future<void> loadMoreBefore() async {
    if (state.isLoadingMore) return;

    state = state.copyWith(isLoadingMore: true, errorMessage: null);

    try {
      final list = await _repository.loadMoreBefore();
      state = state.copyWith(
        items: list,
        isLoadingMore: false,
        errorMessage: null,
      );
    } catch (e, st) {
      debugPrint('[BpNotifier] loadMoreBefore error: $e');
      debugPrint('$st');
      state = state.copyWith(
        isLoadingMore: false,
        errorMessage: '이전 혈압 데이터를 불러오는 중 오류가 발생했습니다.',
      );
    }
  }

  Future<void> loadWeek({int limit = 500}) async {
    try {
      if (state.isWeeklyLoading) return;
      state = state.copyWith(isWeeklyLoading: true);
      final list = await _repository.getWeekly();
      state = state.copyWith(isWeeklyLoading: false, weeklyAverages: list);
    } catch (e, st) {
      debugPrint('[BpNotifier] loadFromLocalOnly error: $e');
      debugPrint('$st');
    }
  }

  Future<void> loadMonth({int limit = 500}) async {
    try {
      if (state.isMonthlyLoading) return;
      state = state.copyWith(isMonthlyLoading: true);
      final list = await _repository.getMonthly();
      state = state.copyWith(isMonthlyLoading: false, monthlyAverages: list);
    } catch (e, st) {
      debugPrint('[BpNotifier] loadFromLocalOnly error: $e');
      debugPrint('$st');
    }
  }

  Future<String> create({required Bp data}) async {
    try {
      final String msg = await _repository.create(data);
      await sync();
      debugPrint('원격 저장 확인: $msg');
      return msg;
    } catch (e, st) {
      debugPrint('[BpNotifier] loadFromLocalOnly error: $e');
      debugPrint('$st');
      return '잠시 후 다시 시도해주세요';
    }
  }

  Future<String> updateMemo({required Bp data}) async {
    try {
      final String msg = await _repository.updateMemo(data);
      await sync();
      return msg;
    } catch (e, st) {
      debugPrint('[BpNotifier] loadFromLocalOnly error: $e');
      debugPrint('$st');
      return '잠시 후 다시 시도해주세요';
    }
  }

  Future<String> syncMtm() async {
    final String msg = await _repository.syncMtmData();
    return msg;
  }
}
