import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:meditouch/core/base/base_consumer_screen.dart';
import 'package:meditouch/core/extension/l10n_ext.dart';
import 'package:meditouch/core/widget/button_confirm.dart';
import 'package:meditouch/core/widget/default_app_bar.dart';
import 'package:meditouch/core/widget/input_text.dart';
import 'package:meditouch/core/widget/shake_animation.dart';

import 'package:meditouch/core/theme/app_theme.dart';
import 'package:meditouch/data/model/request/join_site_request.dart';
import 'package:meditouch/providers/user_notifier.dart';

class CompanyScreen extends BaseConsumerScreen {
  const CompanyScreen({super.key});
  @override
  BaseConsumerScreenState<CompanyScreen> createState() => _CompanyScreenState();
}

class _CompanyScreenState extends BaseConsumerScreenState<CompanyScreen> {
  late final TextEditingController _companyIdController;
  String _errorText = '';

  final _shakeKey = GlobalKey<ShakeAnimationState>();
  @override
  void onInit() {
    super.onInit();
    _companyIdController = TextEditingController();

  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  // TODO: implement bodyPadding
  EdgeInsetsGeometry get bodyPadding => super.bodyPadding;

  @override
  void dispose() {
    _companyIdController.dispose();
    super.dispose();
  }

  @override
  bool get resizeToAvoidBottomInset => true;

  @override
  PreferredSizeWidget? buildAppBar(BuildContext context) {
    return DefaultAppBar(onBack: () => context.go('/home'));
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
              l10n.companyJoinTitle,
              textAlign: TextAlign.start,
              style: AppTextStyles.titleBlack,
            ),
          ),
          SizedBox(height: 50.h),
          ShakeAnimation(
            key: _shakeKey,
            child: InputText(
              titleText: l10n.id,
              titleTextStyle: AppTextStyles.inputSiteIdTitle,
              controller: _companyIdController,
              suffixText: '',
              keyboardType: TextInputType.name,
              errorText: _errorText,
              hintText: l10n.hintCompanyID,
            ),
          ),
          SizedBox(height: 14.h),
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
          ButtonConfirm(
            text: l10n.login,
            onPressed: () async {
              final id = _companyIdController.text.trim();

              if (id.isEmpty) {
                setState(() {
                  _errorText = '회사 ID를 입력해 주세요.';
                });
                _shakeKey.currentState?.shake();
                return;
              }

              final msg = await _joinSite(id);
              debugPrint('[CompanyScreen] $msg');
              if(msg.isEmpty){
                setState(() {
                  context.go('/home');
                });
              }else{
                setState(() {
                  _errorText = msg;
                });
                _shakeKey.currentState?.shake();
              }
            },
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Future<String> _joinSite(final String id) async{
    final JoinSiteRequest req = JoinSiteRequest(siteId: id);
    final msg = await ref.read(userProvider.notifier).joinSite(req);
    return msg;
  }

}
