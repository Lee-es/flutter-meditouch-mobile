import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meditouch/auth/auth_controller.dart';
import 'package:meditouch/config/config.dart';
import 'package:meditouch/core/base/base_consumer_screen.dart';
import 'package:meditouch/core/theme/app_theme.dart';
import 'package:meditouch/data/model/request/login_oauth_request.dart';
import 'package:meditouch/features/auth/component/login_button.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends BaseConsumerScreen {
  const LoginScreen({super.key});
  @override
  BaseConsumerScreenState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends BaseConsumerScreenState<LoginScreen> {
  final TextEditingController _phoneController = TextEditingController();

  @override
  void onInit() {}

  @override
  void onReady() {}

  @override
  void onDispose() {
    _phoneController.dispose();
    super.onDispose();
  }

  @override
  // TODO: implement useSafeArea
  bool get useSafeArea => true;

  @override
  PreferredSizeWidget? buildAppBar(BuildContext context) {
    // TODO: implement buildAppBar
    return null;
  }

  @override
  Widget? buildBottomNavigationBar(BuildContext context) {
    return null;
  }

  @override
  Widget buildBody(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authControllerProvider);

    final SOCIAL? lastSocial = authState.value?.lastLoginType; // 이름은 실제 AuthState에 맞게


    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: AppColors.backgroundWhite,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: Column(
        children: [
          SizedBox(height: 50.h),
          Center(
            child: SizedBox(
              width: 280.w,
              height: 388.h,
              child: Image.asset(AppAssets.imagesLoginMain),
            ),
          ),
          SizedBox(height: 36.h),
          Expanded(
            child: Column(
              children: [
                LoginButton(
                  social: SOCIAL.KAKAO,
                  onPressed: () async {
                    await _showPhoneLoginDialog(SOCIAL.KAKAO);
                  },
                  lastLoginType: lastSocial,
                ),
                SizedBox(height: 12.h),
                LoginButton(
                  social: SOCIAL.GOOGLE,
                  onPressed: () async {
                    await _showPhoneLoginDialog(SOCIAL.GOOGLE);
                  },
                  lastLoginType: lastSocial,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showPhoneLoginDialog(SOCIAL social) async {
    _phoneController.clear();

    await showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '휴대폰 번호로 로그인',
                  style: AppTextStyles.titleBlack,
                ),
                SizedBox(height: 12.h),
                Text(
                  '휴대폰 번호를 입력해 주세요.',
                  style: AppTextStyles.homeCardMeasureStatus(color: AppColors.backgroundCloudyGray),
                ),
                SizedBox(height: 8.h),
                TextField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  decoration: const InputDecoration(
                    hintText: '예) 01012345678',
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 20.h),
                SizedBox(
                  width: double.infinity,
                  height: 44,
                  child: ElevatedButton(
                    onPressed: () async {
                      final phone = _phoneController.text.trim();
                      if (phone.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('휴대폰 번호를 입력해 주세요.')),
                        );
                        return;
                      }

                      // 다이얼로그 먼저 닫기
                      Navigator.of(dialogContext).pop();

                      final provider = social.code;
                      final providerSub = phone;
                      final LoginOauthRequest req = LoginOauthRequest(provider: provider, providerSub: providerSub);
                      final isLoginSuccess = await ref.read(authControllerProvider.notifier).runLogin(data: req);


                      if (!mounted) return;

                      if (isLoginSuccess) {
                        debugPrint('===== go home =====');
                        context.go('/home');
                      } else {
                        debugPrint('===== go sign-up or stay =====');
                        context.go(
                          '/signup',
                          extra: {
                            'provider': provider,       // int
                            'providerSub': providerSub, // String
                          },
                        );
                      }
                    },
                    child: const Text('로그인'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
