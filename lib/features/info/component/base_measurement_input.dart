import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:meditouch/core/theme/app_theme.dart';

abstract class BaseMeasurementInput<R> extends StatefulWidget {
  const BaseMeasurementInput({
    super.key,
    this.initialDateTime,
    this.initialMemo,
    required this.onSubmit,
    this.onClose,
  });

  /// 최초 진입 시 기본 측정 일시 (수정모드에서 기존값 등)
  final DateTime? initialDateTime;

  /// 최초 메모 값
  final String? initialMemo;

  /// 저장 성공 시 결과 전달 콜백
  final ValueChanged<R> onSubmit;

  /// 닫기(X) 눌렀을 때 콜백 (선택)
  final VoidCallback? onClose;

  @override
  BaseMeasurementInputState<BaseMeasurementInput<R>, R> createState();
}

abstract class BaseMeasurementInputState<W extends BaseMeasurementInput<R>, R>
    extends State<W> {
  late DateTime _date; // 날짜만 사용
  late TimeOfDay _time;
  late TextEditingController _memoController;

  @override
  void initState() {
    super.initState();
    final now = widget.initialDateTime ?? DateTime.now();

    _date = DateTime(now.year, now.month, now.day);
    _time = TimeOfDay(hour: now.hour, minute: now.minute);
    _memoController = TextEditingController(text: widget.initialMemo ?? '');
  }

  @override
  void dispose() {
    _memoController.dispose();
    super.dispose();
  }

  /// ───────────── 서브클래스가 구현해야 하는 부분 ─────────────

  /// 헤더 가운데에 들어갈 타이틀 (예: '혈압입력')
  String get titleText;

  /// 측정 타입별 필드들을 빌드 (수축기/이완기/맥박 등)
  List<Widget> buildMeasurementFields(BuildContext context);

  /// 측정 필드 유효성 검사 (문제 없으면 null, 문제 있으면 에러 메시지 반환)
  String? validateMeasurementFields();

  R buildResult(DateTime measuredAt, String memo);

  /// ───────────── 공용 헬퍼들 ─────────────

  DateTime get measuredDateTime {
    return DateTime(
      _date.year,
      _date.month,
      _date.day,
      _time.hour,
      _time.minute,
    );
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2000, 1, 1),
      lastDate: DateTime(2100, 12, 31),
      initialEntryMode: DatePickerEntryMode.calendarOnly,
    );
    if (picked != null) {
      setState(() {
        _date = DateTime(picked.year, picked.month, picked.day);
      });
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(context: context, initialTime: _time);
    if (picked != null) {
      setState(() {
        _time = picked;
      });
    }
  }

  void _handleClose() {
    widget.onClose?.call();
    Navigator.of(context).maybePop();
  }

  void _handleSave() {
    final error = validateMeasurementFields();
    if (error != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error)));
      return;
    }

    late final R result;
    try {
      result = buildResult(measuredDateTime, _memoController.text.trim());
    } catch (e, s) {
      // 로그 찍고
      debugPrint('buildResult error: $e\n$s');
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('입력값을 다시 확인해 주세요.')));
      return;
    }

    widget.onSubmit(result);
  }

  /// 날짜 텍스트
  String get _dateText => DateFormat('yyyy.MM.dd').format(_date);

  /// 시간 텍스트 (AM/PM hh:mm)
  String get _timeText =>
      DateFormat('a hh:mm', 'ko_KR').format(measuredDateTime);

  /// ───────────── 공용 UI 빌드 ─────────────

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHeader(),
            const SizedBox(height: 16),
            _buildDateTimeRow(),
            const SizedBox(height: 12),
            ...buildMeasurementFields(context),
            const SizedBox(height: 12),
            _buildMemoField(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        IconButton(
          onPressed: _handleClose,
          icon: const Icon(
            Icons.close,
            color: Color(0xFF227EFF), // 파란 X
          ),
        ),
        const Spacer(),
        Expanded(
          child: Text(
            titleText,
            style: const TextStyle(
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
        TextButton(
          onPressed: _handleSave,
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

  Widget _buildDateTimeRow() {
    return Row(
      children: [
        Expanded(
          child: _DateTimeCard(
            label: '측정 일자',
            icon: Icons.calendar_today_outlined,
            text: _dateText,
            onTap: _pickDate,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _DateTimeCard(
            label: '측정 시간',
            icon: Icons.access_time,
            text: _timeText,
            onTap: _pickTime,
          ),
        ),
      ],
    );
  }

  Widget _buildMemoField() {
    final memo = _memoController.text;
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
          controller: _memoController,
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
          onChanged: (_) => setState(() {}),
        ),
      ],
    );
  }
}

/// 날짜/시간 카드 공용 위젯
class _DateTimeCard extends StatelessWidget {
  const _DateTimeCard({
    required this.label,
    required this.icon,
    required this.text,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 95,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 25,
            child: Text(label, style: AppTextStyles.inputValueTitle),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 60,
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(16),
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.textGray, width: 0.5),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    Icon(icon, size: 20, color: const Color(0xFFB0B0B0)),
                    const SizedBox(width: 8),
                    Text(
                      text,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF333333),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
