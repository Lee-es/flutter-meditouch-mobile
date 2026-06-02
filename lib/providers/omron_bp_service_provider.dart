import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meditouch/providers/bp_notifier.dart';
import 'package:meditouch/services/omron_bp_bluetooth_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

@Riverpod(keepAlive: true)
final omronBpServiceProvider = Provider<OmronBpBluetoothService>((ref) {
  final service = OmronBpBluetoothService();
  ref.onDispose(service.dispose);
  return service;
});

final omronBpMeasurementListenerProvider = Provider<void>((ref) {
  final service = ref.watch(omronBpServiceProvider);
  final bpNotifier = ref.read(bpProvider.notifier);

  final sub = service.bloodPressureDataStream.listen((bp) async {
    final data = bp;
    debugPrint('=============BP DEVIE DATA IS LISTEN================');
    final msg = await bpNotifier.create(data: data);
    debugPrint('BLE 데이터 저장: $msg');
  });

  ref.onDispose(() {
    sub.cancel();
  });
});
