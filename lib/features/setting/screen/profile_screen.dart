import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:meditouch/core/base/base_consumer_screen.dart';
import 'package:meditouch/core/extension/user_response_ext.dart';
import 'package:meditouch/core/theme/app_theme.dart';
import 'package:meditouch/core/widget/default_app_bar.dart';
import 'package:meditouch/providers/user_notifier.dart';

class ProfileScreen extends BaseConsumerScreen {
  const ProfileScreen({super.key});

  @override
  BaseConsumerScreenState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends BaseConsumerScreenState<ProfileScreen> {
  @override
  void onInit() {}

  @override
  void onReady() {}

  @override
  void onDispose() {}

  @override
  PreferredSizeWidget? buildAppBar(BuildContext context) {
    return DefaultAppBar(
      titleText: '개인정보 설정',
      onBack: () => context.go('/my-page'),
    );
  }

  @override
  Widget buildBody(BuildContext context, WidgetRef ref) {
    final userData = ref.watch(userProvider);

    String name ='';
    String phone='';
    String gender='';
    String birth='';

    userData.when(
      data: (data){
        name = data.user?.userName ?? '홍길동';
        phone = data.user?.formattedPhone ?? '010-1111-1111';
        gender = data.user?.genderText ?? '남성';
        birth = data.user?.birthDate ?? '1996-02-23';
      },
      loading: (){},
      error: (_,_){},
    );


    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _ProfileTextField(label: '이름', value: name),
            const SizedBox(height: 15),
            _ProfileTextField(label: '휴대폰 번호', value: phone),
            const SizedBox(height: 15),
            _ProfileTextField(label: '성별', value: gender),
            const SizedBox(height: 15),
            _ProfileTextField(label: '생년월일', value: birth),
            const SizedBox(height: 15),
          ],
        ),

        const Spacer(),

        // 하단 로그아웃 / 회원탈퇴
        Padding(
          padding: const EdgeInsets.only(bottom: 40),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              GestureDetector(
                onTap: () {
                context.go('/logout');
                },
                child: Text(
                  '로그아웃',
                  style: AppTextStyles.termsTitle.copyWith(
                    fontSize: 16,
                    color: AppColors.backgroundGray,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  context.go('/withdraw');
                },
                child: Text(
                  '회원탈퇴',
                  style: AppTextStyles.termsTitle.copyWith(
                    fontSize: 16,
                    color: AppColors.backgroundGray,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ProfileTextField extends StatelessWidget {
  const _ProfileTextField({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 라벨
        Text(
          label,
          style: AppTextStyles.termsTitle.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.textBlack,
          ),
        ),
        const SizedBox(height: 30),

        Text(
          value,
          style: AppTextStyles.termsTitle.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 12),

        const Divider(height: 1, thickness: 1, color: AppColors.textGray),
        const SizedBox(height: 24),
      ],
    );
  }
}
