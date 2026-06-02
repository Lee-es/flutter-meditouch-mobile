import 'package:flutter/material.dart';
import 'package:meditouch/core/widget/input_text.dart';

import 'package:meditouch/config/config.dart';
import 'package:meditouch/core/theme/app_text_styles.dart';
import 'package:meditouch/data/model/bp.dart';
import 'package:meditouch/features/info/component/base_measurement_input.dart';

class BpMeasurementInputSheet extends BaseMeasurementInput<Bp> {
  const BpMeasurementInputSheet({
    super.key,
    super.initialDateTime,
    super.initialMemo,
    required super.onSubmit,
    super.onClose,
    this.initialSystolic,
    this.initialDiastolic,
    this.initialPulse,
  });

  final int? initialSystolic;
  final int? initialDiastolic;
  final int? initialPulse;

  @override
  BaseMeasurementInputState<BaseMeasurementInput<Bp>, Bp> createState() =>
      _BpMeasurementInputSheetState();
}

class _BpMeasurementInputSheetState
    extends BaseMeasurementInputState<BaseMeasurementInput<Bp>, Bp> {
  final _systolicController = TextEditingController();
  final _diastolicController = TextEditingController();
  final _pulseController = TextEditingController();

  String _systolicError = '';
  String _diastolicError = '';
  String _pulseError = '';

  @override
  void initState() {
    super.initState();
    final w = widget as BpMeasurementInputSheet;

    if (w.initialSystolic != null) {
      _systolicController.text = w.initialSystolic.toString();
    }
    if (w.initialDiastolic != null) {
      _diastolicController.text = w.initialDiastolic.toString();
    }
    if (w.initialPulse != null) {
      _pulseController.text = w.initialPulse.toString();
    }
  }

  @override
  void dispose() {
    _systolicController.dispose();
    _diastolicController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  String get titleText => '혈압입력';

  @override
  List<Widget> buildMeasurementFields(BuildContext context) {
    return [
      InputText(
        titleText: '수축기 혈압',
        titleTextStyle: AppTextStyles.inputValueTitle,
        controller: _systolicController,
        suffixText: 'mmHg',
        keyboardType: TextInputType.number,
        hintText: '100',
        errorText: _systolicError,
      ),
      const SizedBox(height: 12),
      InputText(
        titleText: '이완기 혈압',
        titleTextStyle: AppTextStyles.inputValueTitle,
        controller: _diastolicController,
        suffixText: 'mmHg',
        keyboardType: TextInputType.number,
        hintText: '100',
        errorText: _diastolicError,
      ),
      const SizedBox(height: 12),
      InputText(
        titleText: '맥박',
        titleTextStyle: AppTextStyles.inputValueTitle,
        controller: _pulseController,
        suffixText: 'bpm',
        keyboardType: TextInputType.number,
        hintText: '70',
        errorText: _pulseError,
      ),
    ];
  }

  @override
  Bp buildResult(DateTime measuredAt, String memo) {
    final sys = int.parse(_systolicController.text.trim());
    final dia = int.parse(_diastolicController.text.trim());
    final pul = int.parse(_pulseController.text.trim());

    return Bp(
      dataDt: measuredAt,
      high: sys,
      low: dia,
      pulse: pul,
      memo: memo,
      measurementType: MEASUREMENT_TYPE.WT.code,
    );
  }

  @override
  String? validateMeasurementFields() {
    final sysText = _systolicController.text.trim();
    final diaText = _diastolicController.text.trim();
    final pulText = _pulseController.text.trim();

    // 에러 초기화
    _systolicError = '';
    _diastolicError = '';
    _pulseError = '';

    bool hasError = false;

    // 1) 빈 값 체크
    if (sysText.isEmpty) {
      _systolicError = '수축기 혈압을 입력해 주세요.';
      hasError = true;
    }
    if (diaText.isEmpty) {
      _diastolicError = '이완기 혈압을 입력해 주세요.';
      hasError = true;
    }
    if (pulText.isEmpty) {
      _pulseError = '맥박을 입력해 주세요.';
      hasError = true;
    }

    // 2) 숫자 여부 체크 (비어 있지 않은 경우만)
    final sys = sysText.isNotEmpty ? int.tryParse(sysText) : null;
    final dia = diaText.isNotEmpty ? int.tryParse(diaText) : null;
    final pul = pulText.isNotEmpty ? int.tryParse(pulText) : null;

    if (sysText.isNotEmpty && sys == null) {
      _systolicError = '숫자만 입력해 주세요.';
      hasError = true;
    }
    if (diaText.isNotEmpty && dia == null) {
      _diastolicError = '숫자만 입력해 주세요.';
      hasError = true;
    }
    if (pulText.isNotEmpty && pul == null) {
      _pulseError = '숫자만 입력해 주세요.';
      hasError = true;
    }

    // 3) 범위 체크: 20 이상 199 이하만 허용
    bool outOfRange(int v) => v < 20 || v >= 200;

    if (sys != null && outOfRange(sys)) {
      _systolicError = '20 이상 200 이하로 입력해 주세요.';
      hasError = true;
    }
    if (dia != null && outOfRange(dia)) {
      _diastolicError = '20 이상 200 이하로 입력해 주세요.';
      hasError = true;
    }
    if (pul != null && outOfRange(pul)) {
      _pulseError = '20 이상 200 이하로 입력해 주세요.';
      hasError = true;
    }

    if (hasError) {
      // 에러 메시지 반영을 위해 다시 그리기
      setState(() {});
      // 상위에서 공통 토스트/스낵바에 쓸 수 있는 메시지 하나 리턴
      return '입력 값을 다시 확인해 주세요.';
    }

    return null;
  }
}
