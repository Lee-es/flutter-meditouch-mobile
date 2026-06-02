// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bp_graph_mode_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Riverpod 3 권장 방식: Notifier 기반 상태 관리
///
/// 사용 예:
///   final mode = ref.watch(bpGraphModeNotifierProvider);
///   ref.read(bpGraphModeNotifierProvider.notifier).setMode(BpGraphMode.weekly);
///

@ProviderFor(BpGraphModeNotifier)
final bpGraphModeProvider = BpGraphModeNotifierProvider._();

/// Riverpod 3 권장 방식: Notifier 기반 상태 관리
///
/// 사용 예:
///   final mode = ref.watch(bpGraphModeNotifierProvider);
///   ref.read(bpGraphModeNotifierProvider.notifier).setMode(BpGraphMode.weekly);
///
final class BpGraphModeNotifierProvider
    extends $NotifierProvider<BpGraphModeNotifier, BpGraphMode> {
  /// Riverpod 3 권장 방식: Notifier 기반 상태 관리
  ///
  /// 사용 예:
  ///   final mode = ref.watch(bpGraphModeNotifierProvider);
  ///   ref.read(bpGraphModeNotifierProvider.notifier).setMode(BpGraphMode.weekly);
  ///
  BpGraphModeNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'bpGraphModeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$bpGraphModeNotifierHash();

  @$internal
  @override
  BpGraphModeNotifier create() => BpGraphModeNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BpGraphMode value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BpGraphMode>(value),
    );
  }
}

String _$bpGraphModeNotifierHash() =>
    r'f844c6a4745dbf715123a99ceab6c47b2f93e891';

/// Riverpod 3 권장 방식: Notifier 기반 상태 관리
///
/// 사용 예:
///   final mode = ref.watch(bpGraphModeNotifierProvider);
///   ref.read(bpGraphModeNotifierProvider.notifier).setMode(BpGraphMode.weekly);
///

abstract class _$BpGraphModeNotifier extends $Notifier<BpGraphMode> {
  BpGraphMode build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<BpGraphMode, BpGraphMode>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<BpGraphMode, BpGraphMode>,
              BpGraphMode,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
