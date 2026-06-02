import 'package:flutter/material.dart';

import 'package:meditouch/core/theme/app_theme.dart';

class MemoUpdateModal extends StatefulWidget {
  const MemoUpdateModal({
    super.key,
    required this.initialMemo,
    this.maxLength = 50,
  });
  final String? initialMemo;
  final int maxLength;

  @override
  State<StatefulWidget> createState() => _MemoUpdateModalState();
}

class _MemoUpdateModalState extends State<MemoUpdateModal> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialMemo ?? '');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHeader(context, _controller),
            const SizedBox(height: 16),
            _buildMemoField(_controller),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

Widget _buildHeader(BuildContext context, TextEditingController controller) {
  return Row(
    children: [
      IconButton(
        onPressed: () => Navigator.of(context).pop(),
        icon: const Icon(
          Icons.close,
          color: Color(0xFF227EFF), // 파란 X
        ),
      ),
      const Spacer(),
      const Text(
        '메모 입력',
        style: TextStyle(
          color: Color(0xFF227EFF),
          fontSize: 20,
          fontFamily: 'Pretendard',
          fontWeight: FontWeight.w600,
          letterSpacing: -0.25,
        ),
      ),
      const Spacer(),
      TextButton(
        onPressed: () {
          Navigator.of(context).pop<String>(controller.text.trim());
        },
        child: const Text(
          '저장',
          style: TextStyle(
            color: Color(0xFF227EFF),
            fontSize: 20,
            fontFamily: 'Pretendard',
            fontWeight: FontWeight.w600,
            letterSpacing: -0.25,
          ),
        ),
      ),
    ],
  );
}

Widget _buildMemoField(TextEditingController controller) {
  final memo = controller.text;
  final length = memo.characters.length;

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          const Text('메모', style: AppTextStyles.inputValueTitle),
          const Spacer(),
          Text(
            '$length/50',
            style: const TextStyle(fontSize: 12, color: Color(0xFF9E9E9E)),
          ),
        ],
      ),
      const SizedBox(height: 8),
      TextField(
        controller: controller,
        maxLines: 4,
        maxLength: 50,
        decoration: InputDecoration(
          hintText: '메모를 입력해 주세요.',
          hintStyle: AppTextStyles.inputHint,
          counterText: '',
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 12,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: AppColors.textGray, width: 0.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: AppColors.textBlue, width: 1.0),
          ),
        ),
      ),
    ],
  );
}
