import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meditouch/core/theme/app_theme.dart';

/**
 *  mta 공용  InputText
 * **/

class InputText extends StatefulWidget {
  const InputText({
    super.key,
    required this.titleText,
    required this.titleTextStyle,
    required this.hintText,
    required this.controller,
    this.suffixText = '',
    required this.keyboardType,
    this.errorText = '',
  });

  final String titleText;
  final TextStyle titleTextStyle;
  final TextEditingController controller;
  final String hintText;
  final String suffixText;
  final TextInputType keyboardType;
  final String? errorText;

  @override
  State<InputText> createState() => _InputText();
}

class _InputText extends State<InputText> {
  late final FocusNode _focusNode;
  bool _hasFocus = false;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(_handleFocusChange);
  }

  void _handleFocusChange() {
    if (!mounted) return;
    setState(() {
      _hasFocus = _focusNode.hasFocus;
    });
  }

  @override
  void dispose() {
    _focusNode
      ..removeListener(_handleFocusChange)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.titleText, style: widget.titleTextStyle),
        SizedBox(height: 8.h),
        _buildInputField(),
        if (widget.errorText != null && widget.errorText!.isNotEmpty)
          SizedBox(height: 8.h),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 5.0),
          child: Text(
            widget.errorText!,
            style: AppTextStyles.inputErrorText,
            textAlign: TextAlign.start,
          ),
        ),
      ],
    );
  }

  Widget _buildInputField() {
    final hasError = widget.errorText != null && widget.errorText!.isNotEmpty;
    return TextField(
      focusNode: _focusNode,
      controller: widget.controller,
      keyboardType: widget.keyboardType,
      decoration: InputDecoration(
        filled: _hasFocus,
        fillColor: hasError
            ? AppColors.backgroundInputRed
            : AppColors.backgroundInputBlue,
        hintText: _hasFocus ? '' : widget.hintText,
        hintStyle: AppTextStyles.inputHint,
        contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: hasError ? AppColors.textRed : AppColors.textGray,
            width: 0.5,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: hasError ? AppColors.textRed : AppColors.textBlue,
            width: 1.0,
          ),
        ),
        suffixIcon: Padding(
          padding: const EdgeInsets.only(right: 16),
          child: Align(
            alignment: Alignment.centerRight,
            widthFactor: 1,
            child: Text(widget.suffixText, style: AppTextStyles.inputValueUnit),
          ),
        ),
        suffixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
      ),
      style: AppTextStyles.inputFiled,
    );
  }
}
