import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:meditouch/core/base/base_consumer_screen.dart';
import 'package:meditouch/core/widget/bottom_bar.dart';
import 'package:meditouch/features/home/component/card/bp/bp_home_card.dart';
import 'package:meditouch/features/home/component/home_app_bar.dart';
import 'package:meditouch/providers/omron_bp_service_provider.dart';
import 'package:meditouch/core/utils/permission_helper.dart';
import 'package:meditouch/providers/bp_notifier.dart';
import 'package:meditouch/providers/user_notifier.dart';

class HomeScreen extends BaseConsumerScreen {
  const HomeScreen({super.key});
  @override
  BaseConsumerScreenState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends BaseConsumerScreenState<HomeScreen> {
  @override
  void onInit() {
    super.onInit();
  }


  @override
  void onReady() {
    super.onReady();
    _initialize();
  }

  @override
  PreferredSizeWidget? buildAppBar(BuildContext context) {
    return const HomeAppBar();
  }

  Future<void> _initialize() async {
    try {
      // 🔹 1) UserNotifier가 로딩을 끝낼 때까지 기다렸다가
      final userState = await ref.read(userProvider.future);

      // 🔹 2) isSite == true 인 경우에만 syncMtm() 호출
      if (userState.isSite) {
        ref.read(bpProvider.notifier).syncMtm();
      }

      // 🔹 3) 측정기록 공통 동기화
      ref.read(bpProvider.notifier).sync();

      // 🔹 4) BLE 권한 및 자동 연결
      await _requestPermissions(ref);
    } catch (e, _) {
      // 유저 정보 가져오는 데 실패해도 앱이 죽지 않도록
      // 그래도 로컬 sync() 와 BLE 연결은 시도
      ref.read(bpProvider.notifier).sync();
      await _requestPermissions(ref);
    }
  }


  @override
  Widget? buildBottomNavigationBar(BuildContext context) {
    return const BottomBar(location: 'home');
  }

  @override
  Widget buildBody(BuildContext context, WidgetRef ref) {
    final bpState = ref.watch(bpProvider);
    final pair = bpState.latestPairOrNull;
    return Column(
      children: [
        SizedBox(height: 15.h),
        Expanded(
          child: ListView(
            children: [
              BpHomeCard.buildCard(
                pair: pair,
                onPressed: () => context.go('/info/bp'),
              ),
              SizedBox(height: 15.h),
            ],
          ),
        ),
        SizedBox(height: 10.h),
      ],
    );
  }

  Future<void> _requestPermissions(WidgetRef ref) async {
    final granted = await PermissionHelper.requestBluetoothPermissions();

    if (!granted) {
      if (mounted) {
        _showSnackBar('블루투스 권한이 필요합니다');
      }
    } else {
      final bleService = ref.read(omronBpServiceProvider);
      ref.read(omronBpMeasurementListenerProvider);
      await bleService.tryConnectSavedDevice();
    }
  }

  void _showSnackBar(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
}
