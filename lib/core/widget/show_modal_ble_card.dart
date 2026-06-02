import 'dart:async';

import 'package:flutter/material.dart';

Future<void> showModalBleScanCard(BuildContext context) {
  return showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: false,
    isDismissible: true, // 바깥 탭으로 닫기 허용
    builder: (_) => const _BleSearchingSheet(),
  );
}

class _BleSearchingSheet extends StatefulWidget {
  const _BleSearchingSheet();

  @override
  State<_BleSearchingSheet> createState() => _BleSearchingSheetState();
}

class _BleSearchingSheetState extends State<_BleSearchingSheet> {
  Timer? _timer;
  Timer? _progressTimer;
  double _progress = 0.0;

  static const _totalDuration = Duration(minutes: 1);
  static const _tick = Duration(milliseconds: 200);

  @override
  void initState() {
    super.initState();

    _timer = Timer(_totalDuration, () {
      if (mounted) Navigator.of(context).maybePop();
    });

    int elapsedMs = 0;
    _progressTimer = Timer.periodic(_tick, (t) {
      elapsedMs += _tick.inMilliseconds;
      final ratio = elapsedMs / _totalDuration.inMilliseconds;
      setState(() {
        _progress = ratio.clamp(0.0, 1.0);
      });
      if (elapsedMs >= _totalDuration.inMilliseconds) {
        t.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _progressTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // ⬇️ 핵심: mainAxisSize: min 으로 카드 높이만큼만 bottom sheet 차지
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Material(
              borderRadius: BorderRadius.circular(20),
              color: Colors.white,
              elevation: 8,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.bluetooth,
                      size: 40,
                      color: Color(0xFF227EFF),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      '장비를 찾고 있습니다',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      '최대 1분 정도 소요될 수 있습니다.',
                      style: TextStyle(fontSize: 13, color: Color(0xFF757575)),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 4,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(2),
                        child: LinearProgressIndicator(
                          value: _progress,
                          backgroundColor: const Color(0xFFE0E0E0),
                          valueColor: const AlwaysStoppedAnimation(
                            Color(0xFF227EFF),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
