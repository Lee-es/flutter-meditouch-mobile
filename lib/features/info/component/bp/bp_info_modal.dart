import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meditouch/features/info/component/bp/bp_info_card.dart';
import 'package:meditouch/features/info/component/memo_update_modal.dart';
import 'package:meditouch/providers/bp_notifier.dart';

import 'package:meditouch/core/widget/show_modal_bottom.dart';
import 'package:meditouch/data/model/bp.dart';

class BpInfoModal extends ConsumerStatefulWidget {
  const BpInfoModal({super.key, this.bp});

  final List<Bp>? bp;
  @override
  ConsumerState<BpInfoModal> createState() => _BpInfoModalState();
}

class _BpInfoModalState extends ConsumerState<BpInfoModal> {
  List<Bp>? get items => widget.bp;

  @override
  Widget build(BuildContext context) {
    final notifier = ref.read(bpProvider.notifier);
    return Container(
      width: 375,
      height: 812,
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        children: [
          SizedBox(height: 15.h),
          _buildHeader(context),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.only(
                bottom: 16.h, // 최소한 이 정도라도
              ),
              itemCount: items!.length,
              itemBuilder: (context, index) {
                final bp = items![index];
                return BpInfoCard(
                  data: bp,
                  onTapMemo: (ctx) async {
                    final newMemo = await showBottomModal(
                      context: context,
                      widget: MemoUpdateModal(initialMemo: bp.memo),
                    );

                    // 취소 or 변경 없음
                    if (newMemo == null || newMemo == bp.memo) return;
                    final Bp updateBp = bp.copyWith(memo: newMemo);

                    await notifier.updateMemo(data: updateBp);
                    setState(() {
                      items![index] = updateBp;
                    });
                    if (!mounted) return;

                  },
                );
              },
              separatorBuilder: (context, index) => SizedBox(height: 15.h),
            ),
          ),
          SizedBox(height: 80.h),
        ],
      ),
    );
  }
}

Widget _buildHeader(BuildContext context) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      IconButton(
        onPressed: () => Navigator.of(context).maybePop(),
        icon: const Icon(
          Icons.close,
          color: Color(0xFF227EFF), // 파란 X
        ),
      ),
      const Spacer(),
      const Expanded(
        child: Text(
          '혈압기록',
          style: TextStyle(
            color: Color(0xFF227EFF),
            fontSize: 20,
            fontFamily: 'Pretendard',
            fontWeight: FontWeight.w600,
            letterSpacing: -0.25,
          ),
          textAlign: TextAlign.center,
        ),
      ),
      const Spacer(),
      const SizedBox(width: 48)
    ],
  );
}
