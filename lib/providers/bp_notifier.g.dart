// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bp_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 앱 전역에서 공유하는 혈압 스토어.
///
/// - Home / Info / Graph / Statistics 등 여러 화면에서 같은 상태를 공유.
/// - BpRepository 를 사용해 로컬 + 원격 동기화, 이전 데이터 로딩을 담당.
///
/// @Riverpod(keepAlive: true)
///  - 화면이 모두 사라져도 상태를 유지 (앱 살아있는 동안 캐싱 효과)

@ProviderFor(BpNotifier)
final bpProvider = BpNotifierProvider._();

/// 앱 전역에서 공유하는 혈압 스토어.
///
/// - Home / Info / Graph / Statistics 등 여러 화면에서 같은 상태를 공유.
/// - BpRepository 를 사용해 로컬 + 원격 동기화, 이전 데이터 로딩을 담당.
///
/// @Riverpod(keepAlive: true)
///  - 화면이 모두 사라져도 상태를 유지 (앱 살아있는 동안 캐싱 효과)
final class BpNotifierProvider extends $NotifierProvider<BpNotifier, BpState> {
  /// 앱 전역에서 공유하는 혈압 스토어.
  ///
  /// - Home / Info / Graph / Statistics 등 여러 화면에서 같은 상태를 공유.
  /// - BpRepository 를 사용해 로컬 + 원격 동기화, 이전 데이터 로딩을 담당.
  ///
  /// @Riverpod(keepAlive: true)
  ///  - 화면이 모두 사라져도 상태를 유지 (앱 살아있는 동안 캐싱 효과)
  BpNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'bpProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$bpNotifierHash();

  @$internal
  @override
  BpNotifier create() => BpNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BpState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BpState>(value),
    );
  }
}

String _$bpNotifierHash() => r'd6b77144e413e3a0bcdf3b09a15b85667e144e6c';

/// 앱 전역에서 공유하는 혈압 스토어.
///
/// - Home / Info / Graph / Statistics 등 여러 화면에서 같은 상태를 공유.
/// - BpRepository 를 사용해 로컬 + 원격 동기화, 이전 데이터 로딩을 담당.
///
/// @Riverpod(keepAlive: true)
///  - 화면이 모두 사라져도 상태를 유지 (앱 살아있는 동안 캐싱 효과)

abstract class _$BpNotifier extends $Notifier<BpState> {
  BpState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<BpState, BpState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<BpState, BpState>,
              BpState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
