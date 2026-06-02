import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:meditouch/auth/auth_controller.dart';
import 'package:meditouch/core/base/base_consumer_screen.dart';
import 'package:meditouch/core/extension/l10n_ext.dart';
import 'package:meditouch/core/theme/app_theme.dart';
import 'package:meditouch/core/widget/button_cancel.dart';
import 'package:meditouch/core/widget/button_confirm.dart';
import 'package:meditouch/core/widget/default_app_bar.dart';

class WithdrawScreen extends BaseConsumerScreen {
  const WithdrawScreen({super.key});
  @override
  BaseConsumerScreenState<WithdrawScreen> createState() => _WithdrawScreenState();
}

class _WithdrawScreenState extends BaseConsumerScreenState<WithdrawScreen> {




  @override
  void onInit() {
    super.onInit();

  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  // TODO: implement bodyPadding
  EdgeInsetsGeometry get bodyPadding => super.bodyPadding;



  @override
  bool get resizeToAvoidBottomInset => true;

  @override
  PreferredSizeWidget? buildAppBar(BuildContext context) {
    return const DefaultAppBar(showBackButton: false);
  }

  @override
  Widget? buildBottomNavigationBar(BuildContext context) {
    return null;
  }

  @override
  Widget buildBody(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          SizedBox(height: 15.h),
          SizedBox(
            width: double.infinity,
            child: Text(
             '탈퇴하기 전 꼭 확인하세요!',
              textAlign: TextAlign.start,
              style: AppTextStyles.titleBlack,
            ),
          ),
          SizedBox(height: 25.h),
          SizedBox(
            width: 327.w,
            height: 22.h,
            child: Text(
              l10n.companyJoinSummaryOne,
              style: AppTextStyles.inputSiteSumaly,
            ),
          ),
          SizedBox(
            width: 327.w,
            height: 22.h,
            child: Text(
              l10n.companyJoinSummaryTwo,
              style: AppTextStyles.inputSiteSumaly,
            ),
          ),
          SizedBox(
            width: 327.w,
            height: 22.h,
            child: Text(
              l10n.companyJoinSummaryThree,
              style: AppTextStyles.inputSiteSumaly,
            ),
          ),
          const Spacer(),
          ButtonConfirm(text: '계속 이용하기',onPressed: ()=>context.go('/home')),
          SizedBox(height: 12.h,),
          ButtonCancel(text: '탈퇴하기',onPressed: () async {
            context.go('/home');
            await _withdraw();
          }),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
  Future<void> _withdraw() async{
    await ref.read(authControllerProvider.notifier).withdraw();
  }


}
