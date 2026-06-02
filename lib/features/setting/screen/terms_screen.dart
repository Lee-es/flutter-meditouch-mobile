import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:meditouch/core/base/base_consumer_screen.dart';
import 'package:meditouch/core/extension/l10n_ext.dart';
import 'package:meditouch/core/theme/app_theme.dart';
import 'package:meditouch/core/utils/terms_utils.dart';
import 'package:meditouch/core/widget/default_app_bar.dart';

enum TermsTab { service, privacy }

class TermsScreen extends BaseConsumerScreen {
  const TermsScreen({super.key});

  @override
  BaseConsumerScreenState<TermsScreen> createState() => _TermsScreenState();
}

class _TermsScreenState extends BaseConsumerScreenState<TermsScreen> {
  TermsTab _currentTab = TermsTab.service;

  @override
  void onInit() {}

  @override
  void onReady() {}

  @override
  void onDispose() {}

  @override
  PreferredSizeWidget? buildAppBar(BuildContext context) {
    final l10n = context.l10n;
    return DefaultAppBar(
      titleText: l10n.terms_title,
      onBack: () => context.go('/my-page'),
    );
  }

  @override
  Widget buildBody(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;

    final serviceSections = getServiceSections(context);

    final privacySections = getPrivacySections(context);

    return Column(
      children: [
        // ───────────────── 탭 영역 ─────────────────
        Container(
          color: Colors.white,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: 10.h),
              Row(
                children: [
                  _TermsTabItem(
                    text: l10n.terms_service_label,
                    isSelected: _currentTab == TermsTab.service,
                    onTap: () {
                      setState(() {
                        _currentTab = TermsTab.service;
                      });
                    },
                  ),
                  _TermsTabItem(
                    text: l10n.terms_privacy_label,
                    isSelected: _currentTab == TermsTab.privacy,
                    onTap: () {
                      setState(() {
                        _currentTab = TermsTab.privacy;
                      });
                    },
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              // 하단 인디케이터 라인
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 2,
                      color: _currentTab == TermsTab.service
                          ? AppColors.backgroundBlue
                          : const Color(0xFFE5E5E5),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 2,
                      color: _currentTab == TermsTab.privacy
                          ? AppColors.backgroundBlue
                          : const Color(0xFFE5E5E5),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 40.h),
        // ──────────────── 내용 스크롤 영역 ────────────────
        Expanded(
          child: Container(
            color: Colors.white,
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final section
                      in _currentTab == TermsTab.service
                          ? serviceSections
                          : privacySections) ...[
                    Text(section.title, style: AppTextStyles.termsTitle),
                    SizedBox(height: 8.h),

                    Text(section.body, style: AppTextStyles.termsBody),
                    SizedBox(height: 16.h),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// 상단 탭 하나
class _TermsTabItem extends StatelessWidget {
  const _TermsTabItem({
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? AppColors.textBlack : const Color(0xFF909090);

    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 40.h,
          child: Center(
            child: Text(
              text,
              style: AppTextStyles.inputValueTitle.copyWith(
                fontSize: 16,
                color: color,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
