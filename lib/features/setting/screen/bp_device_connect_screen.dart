import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meditouch/core/widget/button_confirm.dart';
import 'package:meditouch/core/widget/show_modal_ble_card.dart';
import 'package:meditouch/providers/omron_bp_service_provider.dart';

import 'package:meditouch/core/base/base_consumer_screen.dart';

import 'package:meditouch/core/services/bluetooth_service.dart';
import 'package:meditouch/core/utils/permission_helper.dart';
import 'package:meditouch/core/widget/default_app_bar.dart';

class BpDeviceConnectScreen extends BaseConsumerScreen {
  const BpDeviceConnectScreen({super.key});

  @override
  BaseConsumerScreenState<BpDeviceConnectScreen> createState() =>
      _BpDeviceConnectScreenState();
}

class _BpDeviceConnectScreenState
    extends BaseConsumerScreenState<BpDeviceConnectScreen> {
  StreamSubscription? _statusSub;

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
  void onDispose() {
    _statusSub?.cancel();
    super.onDispose();
  }

  @override
  PreferredSizeWidget? buildAppBar(BuildContext context) {
    return DefaultAppBar(
      titleText: '연결 가이드',
      onBack: () => context.go('/my-page'),
    );
  }

  @override
  Widget buildBody(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                AspectRatio(
                  aspectRatio: 4 / 3,
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF4F4F4),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      '기기 이미지 영역',
                      style: TextStyle(color: Color(0xFF9E9E9E)),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // 제목
                const Text(
                  '자동전자혈압계 블루투스 활성화',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 12),

                // 설명
                const Text(
                  '기기 오른쪽 하단 [페어링 버튼]을 3초간 눌러\n'
                  '블루투스 모드를 활성화 시켜주세요.',
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.5,
                    color: Color(0xFF757575),
                  ),
                ),

                const SizedBox(height: 40),

                // 페이지 인디케이터 (고정 4개 예시)
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.center,
                //   children: List.generate(4, (index) {
                //     final selected = index == 1; // 두 번째 점 선택 예시
                //     return Container(
                //       margin: const EdgeInsets.symmetric(horizontal: 4),
                //       width: 6,
                //       height: 6,
                //       decoration: BoxDecoration(
                //         shape: BoxShape.circle,
                //         color: selected
                //             ? const Color(0xFF227EFF)
                //             : const Color(0xFFD3D3D3),
                //       ),
                //     );
                //   }),
                // ),
              ],
            ),
          ),
        ),

        ButtonConfirm(text: '연결하기', onPressed: () => _onConnectPressed(ref)),
        const SizedBox(height: 40),
      ],
    );
  }

  Future<void> _initialize() async {
    // 권한 요청
    await _requestPermissions();
  }

  Future<void> _requestPermissions() async {
    final granted = await PermissionHelper.requestBluetoothPermissions();

    if (!granted) {
      if (mounted) {
        _showSnackBar('블루투스 권한이 필요합니다');
      }
    }
  }

  void _showSnackBar(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _onConnectPressed(WidgetRef ref) async {
    final bleService = ref.read(omronBpServiceProvider);

    late final BluetoothDevice first;
    _statusSub?.cancel();

    _statusSub = bleService.connectionStatusStream.listen((status) async {
      if (!mounted) return;

      switch (status) {
        case BleConnectionStatus.connecting:
          debugPrint('=====Connecting=======');
          break;

        case BleConnectionStatus.connected:
          debugPrint('=====Connected=======');
          final device = bleService.connectedDevice; // 실제 프로퍼티 이름에 맞게
          if (device != null) {
            final remoteId = device.remoteId.str;
            final name = device.platformName;
            debugPrint('OmronDevice MAC: $remoteId');
            debugPrint('OmronDevice Name: $name');
            await bleService.setDevice(remoteId: remoteId, platformName: name);

            final BluetoothBondState? state = device.prevBondState;
            if (state != null) {
              try {
                switch (state) {
                  case BluetoothBondState.none:
                    debugPrint('Bonding state: None');
                    await device.createBond();
                  case BluetoothBondState.bonding:
                    debugPrint('Bonding state: Bonding');
                  case BluetoothBondState.bonded:
                    debugPrint('Bonding state: Bonded');
                }
              } catch (e) {
                debugPrint('Bonding skipped or already bonded: $e');
              }
            }
          }
          if(mounted) {
            Navigator.of(context).maybePop();
            _statusSub?.cancel();

            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text('혈압계가 연결되었습니다.')));
          }
          break;
        case BleConnectionStatus.disconnected:
          debugPrint('=====Disconnected=======');
          Navigator.of(context).maybePop();
          _statusSub?.cancel();
          bleService.dispose();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('페어링을 실패 했습니다.\n 다시 시도 해주세요.')),
          );

        case BleConnectionStatus.disconnecting:
          debugPrint('=====Disconnecting=======');
      }
    });

    // 2) 프로그레스 모달 먼저 띄우기 (이 모달은 UI만 담당)
    showModalBleScanCard(context);

    // 5) 실제 스캔 + 연결 시작
    try {
      final devices = await bleService.scanForOmronDevices();
      if (devices.isEmpty) {
        _showSnackBar('Omron 혈압계를 찾을 수 없습니다');
      }

      first = devices.first;
      final remoteId = first.remoteId.str;
      final name = first.platformName;
      debugPrint('OmronDevice MAC: $remoteId');
      debugPrint('OmronDevice Name: $name');
      await bleService.connectToDevice(first, autoConnect: false);
    } catch (e) {
      if (!mounted) return;
      Navigator.of(context).maybePop();
      _statusSub?.cancel();

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('장비 검색 중 오류가 발생했습니다. ($e)')));
    }
  }
}
