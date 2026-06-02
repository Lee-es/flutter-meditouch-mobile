import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:meditouch/auth/auth_controller.dart';
import 'package:meditouch/core/base/base_consumer_screen.dart';
import 'package:meditouch/core/widget/default_app_bar.dart';
import 'package:meditouch/data/model/request/join_request.dart';

import 'package:meditouch/data/model/request/sms_cert_number_request.dart';
import 'package:meditouch/data/model/response/user_response.dart';



/// 성별
enum Gender { male, female }

/// 회원가입 화면
class SignUpScreen extends BaseConsumerScreen {

  const SignUpScreen({
    super.key,
    required this.provider,     // ★ 필수 인자
    required this.providerSub,  // ★ 필수 인자
  });

  final int provider;

  final String providerSub;
  @override
  BaseConsumerScreenState<SignUpScreen> createState() =>
      _SignUpScreenState();
}

class _SignUpScreenState extends BaseConsumerScreenState<SignUpScreen> {
  // ───────── controllers ─────────
  final _nameController = TextEditingController();
  final _birthController = TextEditingController(); // "YYYY.MM.DD"
  final _phoneController = TextEditingController(); // "010-"
  final _codeController = TextEditingController();  // 6자리

  Gender? _gender;

  // 인증번호 관련 상태
  bool _isCodeSent = false;
  static const _initialDuration = Duration(minutes: 3);
  Duration _remain = _initialDuration;
  Timer? _timer;

  // 로컬에서 생성한 6자리 인증번호
  String? _generatedCode;

  @override
  void onInit() {
    // 필요하면 초기화 로직
  }

  @override
  void onDispose() {
    _timer?.cancel();
    _nameController.dispose();
    _birthController.dispose();
    _phoneController.dispose();
    _codeController.dispose();
  }

  @override
  bool get resizeToAvoidBottomInset => true;

  @override
  PreferredSizeWidget? buildAppBar(BuildContext context) {
    return DefaultAppBar(
      titleText: '회원가입',
      onBack: () => context.go('/login')
    );
  }

  @override
  Widget? buildBottomNavigationBar(BuildContext context) => null;

  // ─────────────────────────────────
  // UI
  // ─────────────────────────────────
  @override
  Widget buildBody(BuildContext context, WidgetRef ref) {
    // final l10n = context.l10n;  // 프로젝트 l10n 쓰면 여기서 가져와서 사용

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 타이틀
            Text(
              '간단한 정보를 알려주세요.',
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 32.h),

            // 이름
            _buildLabel('이름'),
            SizedBox(height: 8.h),
            _buildTextField(
              controller: _nameController,
              hint: '홍길동',
              keyboardType: TextInputType.name,
            ),
            SizedBox(height: 24.h),

            // 생년월일 / 성별
            _buildLabel('생년월일 / 성별'),
            SizedBox(height: 8.h),
            Row(
              children: [
                // 생년월일
                Expanded(
                  flex: 2,
                  child: _buildBirthField(),
                ),
                SizedBox(width: 8.w),
                // 남자
                Expanded(
                  child: _buildGenderChip(Gender.male, '남자'),
                ),
                SizedBox(width: 8.w),
                // 여자
                Expanded(
                  child: _buildGenderChip(Gender.female, '여자'),
                ),
              ],
            ),
            SizedBox(height: 24.h),

            // 휴대폰 번호 + 인증번호 전송 버튼
            _buildLabel('휴대폰 번호'),
            SizedBox(height: 8.h),
          Row(
            children: [
              Expanded(
                flex: 3, // ㄴ 기존 2 → 3 (조금 줄이고)
                child: _buildTextField(
                  controller: _phoneController,
                  hint: '010-',
                  keyboardType: TextInputType.phone,
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                flex: 2, // ㄴ 버튼 영역 넓혀주기
                child: SizedBox(
                  height: 48.h,
                  child: ElevatedButton(
                    onPressed: _onSendCodePressed,
                    child: FittedBox(
                      fit: BoxFit.scaleDown, // 폭 부족하면 살짝 줄어들게
                      child: Text(
                        _isCodeSent ? '재전송' : '인증번호 전송',
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
            if (_isCodeSent) ...[
              SizedBox(height: 8.h),
              Text(
                '인증번호가 카카오톡으로 발송되었습니다.',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.grey[600],
                ),
              ),
            ],
            SizedBox(height: 24.h),

            // 인증번호 입력
            if (_isCodeSent) ...[
              _buildLabel('인증번호'),
              SizedBox(height: 8.h),
              Stack(
                alignment: Alignment.centerRight,
                children: [
                  _buildTextField(
                    controller: _codeController,
                    hint: '인증번호 6자리 입력',
                    keyboardType: TextInputType.number,
                  ),
                  if (_remain > Duration.zero)
                    Padding(
                      padding: EdgeInsets.only(right: 12.w),
                      child: Text(
                        _formatDuration(_remain),
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: Colors.blue,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
              SizedBox(height: 32.h),
            ] else
              SizedBox(height: 40.h),

            // 확인 버튼
            SizedBox(
              width: double.infinity,
              height: 52.h,
              child: ElevatedButton(
                onPressed: _onSubmit,
                child: const Text('확인'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────
  // 개별 UI 빌더
  // ─────────────────────────────────
  Widget _buildLabel(String text) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w600,
        color: Colors.black87,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    TextInputType? keyboardType,
    bool readOnly = false,
    VoidCallback? onTap,
  }) {
    return SizedBox(
      height: 48.h,
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        readOnly: readOnly,
        onTap: onTap,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          hintText: hint,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: const BorderSide(color: Color(0xFFCCCCCC)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: const BorderSide(color: Color(0xFFCCCCCC)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: const BorderSide(color: Color(0xFF227EFF)),
          ),
        ),
      ),
    );
  }

  Widget _buildBirthField() {
    // 로컬 context를 얻기 위해 Builder로 감싸기
    return Builder(
      builder: (localContext) {
        return _buildTextField(
          controller: _birthController,
          hint: 'YYYY-MM-DD',
          readOnly: true,
          onTap: () async {
            FocusScope.of(localContext).unfocus();

            final now = DateTime.now();
            final tenYearsAgo = DateTime(now.year - 10, now.month, now.day);

            final picked = await showDatePicker(
              context: localContext,
              initialDate: tenYearsAgo,
              firstDate: DateTime(1900),
              lastDate: now,
              helpText: '생년월일 선택',
              initialEntryMode: DatePickerEntryMode.calendarOnly,
            );

            if (picked != null) {
              final y = picked.year.toString().padLeft(4, '0');
              final m = picked.month.toString().padLeft(2, '0');
              final d = picked.day.toString().padLeft(2, '0');
              _birthController.text = '$y-$m-$d';
            }
          },
        );
      },
    );
  }

  Widget _buildGenderChip(Gender g, String label) {
    final selected = _gender == g;
    return GestureDetector(
      onTap: () {
        setState(() => _gender = g);
      },
      child: Container(
        height: 48.h,
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF227EFF) : Colors.white,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(
            color: selected ? const Color(0xFF227EFF) : const Color(0xFFCCCCCC),
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: selected ? Colors.white : Colors.black87,
            ),
          ),
        ),
      ),
    );
  }

  // ─────────────────────────────────
  // 로직: 인증번호 생성/전송/검증
  // ─────────────────────────────────

  /// 6자리 코드 생성
  String _generate6DigitCode() {
    final r = Random();
    final n = r.nextInt(900000) + 100000; // 100000~999999
    return n.toString();
  }

  /// "인증번호 전송" / "재전송" 버튼
  void _onSendCodePressed() async {

    FocusScope.of(context ).unfocus();
    final phone = _phoneController.text.trim();
    if (phone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('휴대폰 번호를 입력해 주세요.')),
      );
      return;
    }

    // 1) 로컬에서 코드 생성
    final code = _generate6DigitCode();
    final int? certNumber = int.tryParse(code);
    if (certNumber == null) {
      // 극히 드문 케이스지만, 방어 코드
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('인증번호 생성에 실패했습니다. 다시 시도해주세요.')),
      );
      return;
    }
    debugPrint('[SignUp] generated sms code = $code');

    setState(() {
      _generatedCode = code;
      _isCodeSent = true;
      _remain = _initialDuration;
    });

    // 2) 서버에 "이 번호로 이 코드를 카카오톡으로 보내줘" 요청
    try {
      final SmsCertNumberRequest data = SmsCertNumberRequest(phone: phone, certNumber: certNumber);
      final check= await ref.read(authControllerProvider.notifier).sendCertNumber(data: data);
      if(!check){
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('인증번호 발송에 실패했습니다. 다시 시도해주세요.')),
        );
      }

    } catch (e, st) {
      debugPrint('[SignUp] sendSmsCode error: $e\n$st');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('인증번호 발송에 실패했습니다. 다시 시도해주세요.')),
      );
      return;
    }

    // 3) 타이머 시작
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      if (_remain.inSeconds <= 1) {
        timer.cancel();
        setState(() {
          _remain = Duration.zero;
        });
      } else {
        setState(() {
          _remain = _remain - const Duration(seconds: 1);
        });
      }
    });
  }

  /// 확인 버튼
  /// 확인 버튼
  Future<void> _onSubmit() async {
    final name = _nameController.text.trim();
    final birth = _birthController.text.trim();
    final phone = _phoneController.text.trim();
    final codeInput = _codeController.text.trim();

    if (name.isEmpty || birth.isEmpty || _gender == null || phone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('이름, 생년월일, 성별, 휴대폰 번호를 모두 입력해주세요.')),
      );
      return;
    }

    if (!_isCodeSent) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('먼저 인증번호를 전송해 주세요.')),
      );
      return;
    }

    if (_remain == Duration.zero) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('인증번호 유효시간이 만료되었습니다. 재전송 해주세요.')),
      );
      return;
    }

    // 로컬 코드 검증
    if (_generatedCode == null || codeInput != _generatedCode) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('인증번호가 일치하지 않습니다.')),
      );
      return;
    }

    final bool genderBool = _gender == Gender.male;

    // 1) 유저 정보 모델 구성
    final UserResponse user = UserResponse(
      userName: name,
      phone: phone,
      gender: genderBool,      // true = 남성, false = 여성
      birthDate: birth,
      isSite: false,
    );

    // 2) JoinRequest 구성 (provider / providerSub 은 생성자에서 받은 값 사용)
    final JoinRequest req = JoinRequest(
      provider: widget.provider,
      providerSub: widget.providerSub,
      email: 'test@test.com', // 이메일 별도 받으면 이 부분 교체
      user: user,
    );

    // 3) 실제 회원가입 API 호출
    final authNotifier = ref.read(authControllerProvider.notifier);
    final bool success = await authNotifier.join(data: req);

    if (!mounted) return;

    if (success) {

      _timer?.cancel();
      _isCodeSent = false;
      _generatedCode = null;

      context.go('/home');
    } else {
      // 실패 시 AuthController 상태를 읽어서 에러 메시지 표시
      final authState = ref.read(authControllerProvider).value;
      final msg = authState?.errorMessage ?? '회원가입에 실패했습니다. 잠시 후 다시 시도해 주세요.';

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(msg)),
      );
    }
  }

  String _formatDuration(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }
}