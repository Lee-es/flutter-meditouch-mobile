// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Meditouch';

  @override
  String get homeWelcomeMessage => '메디터치에 오신 걸 환영합니다.\n스마트하게 건강 관리하세요!';

  @override
  String get id => '아이디';

  @override
  String get bp => '혈압';

  @override
  String bpHighLow(int high, int low) {
    return '$high/$low';
  }

  @override
  String get bpInputTitle => '혈압입력';

  @override
  String get bpUnit => 'mmHg';

  @override
  String get bpHigh => '수축기혈압';

  @override
  String get bpLow => '이완기혈압';

  @override
  String get pulse => '맥박';

  @override
  String get pulseUnit => 'bpm';

  @override
  String get login => '로그인';

  @override
  String get companyJoinTitle => '기업 정보를 입력해주세요';

  @override
  String get btnCompanyJoin => '기업회원 전환';

  @override
  String get hintCompanyID => '매니저 아이디를 입력해 주세요.';

  @override
  String get companyJoinSummaryOne => '·  측정 결과가 자동으로 MTM 관리자 페이지에 저장됩니다.';

  @override
  String get companyJoinSummaryTwo => '·  홈화면에서 기업 공지사항을 바로 확인할 수 있습니다';

  @override
  String get companyJoinSummaryThree => '·  MTA 홈화면 상단에 기업 로고 및 명칭이 표시됩니다.';

  @override
  String get btnCompanyQuit => '기업회원 해지';

  @override
  String get btncCntinue => '계속이용하기';

  @override
  String get btnCompanyQuitCancel => '해지하기';

  @override
  String get companyQuitTitle => '해지하기 전 전 꼭 확인하세요!';

  @override
  String get companyQuitSummaryOne => '·  측정 결과가 자동으로 MTM 관리자 페이지에 저장됩니다.';

  @override
  String get companyQuitSummaryTwo => '·  홈화면에서 기업 공지사항을 바로 확인할 수 있습니다';

  @override
  String get companyQuitSummaryThree => '·  MTA 홈화면 상단에 기업 로고 및 명칭이 표시됩니다.';

  @override
  String get memo => '메모';

  @override
  String memoUnit(int count) {
    return '$count/50';
  }

  @override
  String get btn_save => '저장';

  @override
  String get inputDay => '측정 일자';

  @override
  String get inputTime => '측정 시간';

  @override
  String get bpGuideOne => '정상 혈압 범위는 ';

  @override
  String get bpGuideTwo => '120/180';

  @override
  String get bpGuideThree => 'mmHg 미만입니다.';

  @override
  String get bpGuideFour => '혈압은 ';

  @override
  String get bpGuideFive => ' 입니다.';

  @override
  String get termsServiceOneTitle => '제 1조 (목적)';

  @override
  String get termsServiceOneBody =>
      '이 약관은 주식회사 노블링크(이하 \"회사\")가 제공하는 메디터치 (이하\"본 서비스\") 이용에 관하여 이용기관과 이용자가 본 서비스를 이용조건과 절차 등 제반 사항에 관해 규정하는 것을 목적으로 합니다.';

  @override
  String get termsServiceTwoTitle => '제 2조 (용어의 정의)';

  @override
  String get termsServiceTwoBody =>
      '1. \"본 서비스\"라 함은 이용기관에서 이용자의 건강관리를 위해 건강측정 및 기록관리를 제공하는 서비스를 말합니다.\n2. \"이용기관\"이라 함은 회사와 체결된 본 서비스를 제공하는 기관을 말합니다.\n3. \"이용자\"라 함은 본 서비스를 이용하기 위하여 이 약관에 동의하고 이용하는 자를 말합니다.';

  @override
  String get termsServiceThreeTitle => '제3조 (약관의 게시와 개정)';

  @override
  String get termsServiceThreeBody =>
      '1. 회사는 이용자가 약관의 내용을 쉽게 알 수 있도록 본 서비스 회원가입 초기 화면에 게시합니다.\n2. 회사는 약관의 규제에 관한 법률, 정보통신망 이용촉진 및 정보 보호 등에 관한 법률 및 전자서명법 등 관련 법령을 위배하지 않는 범위에서 이 약관을 개정할 수 있습니다.\n3. 회사가 약관을 개정할 경우에는 적용일자 및 개정사유를 명시하여 현행약관과 함께 제1항의 방식에 따라 그 개정약관의 적용일자 15일 전부터 적용일자 전일까지 공지합니다. 다만, 이용자에게 불리한 사항의 약관 변경의 경우 30일 전부터 공지합니다.\n4. 회사가 전항에 따라 개정약관을 공지하면서 이용자에게 변경 약관의 적용일까지 명시적으로 거부의사를 표시하지 아니하면 동의의 의사표시가 표명된 것으로 본다는 뜻을 명확하게 공지하였음에도 이용자가 명시적으로 거부의 의사를 표시하지 아니한 경우, 회사는 이용자가 개정약관에 동의한 것으로 봅니다.\n5. 이용자가 개정약관의 적용에 동의하지 않는 경우 회사는 개정약관의 내용을 해당 이용자에게 적용할 수 없으며, 이용자는 이용계약을 해지할 수 있습니다. 다만, 기존 약관을 적용할 수 없는 특별한 사정이 있는 경우 회사는 이용계약을 해지할 수 있습니다.';

  @override
  String get termsPrivacyOneTitle => '제 1조 (목적)_개인';

  @override
  String get termsPrivacyOneBody =>
      '이 약관은 주식회사 노블링크(이하 \"회사\")가 제공하는 메디터치 (이하\"본 서비스\") 이용에 관하여 이용기관과 이용자가 본 서비스를 이용조건과 절차 등 제반 사항에 관해 규정하는 것을 목적으로 합니다.';

  @override
  String get termsPrivacyTwoTitle => '제 2조 (용어의 정의)_개인';

  @override
  String get termsPrivacyTwoBody =>
      '1. \"본 서비스\"라 함은 이용기관에서 이용자의 건강관리를 위해 건강측정 및 기록관리를 제공하는 서비스를 말합니다.\n2. \"이용기관\"이라 함은 회사와 체결된 본 서비스를 제공하는 기관을 말합니다.\n3. \"이용자\"라 함은 본 서비스를 이용하기 위하여 이 약관에 동의하고 이용하는 자를 말합니다.';

  @override
  String get termsPrivacyThreeTitle => '제3조 (약관의 게시와 개정)_개인';

  @override
  String get termsPrivacyThreeBody =>
      '1. 회사는 이용자가 약관의 내용을 쉽게 알 수 있도록 본 서비스 회원가입 초기 화면에 게시합니다.\n2. 회사는 약관의 규제에 관한 법률, 정보통신망 이용촉진 및 정보 보호 등에 관한 법률 및 전자서명법 등 관련 법령을 위배하지 않는 범위에서 이 약관을 개정할 수 있습니다.\n3. 회사가 약관을 개정할 경우에는 적용일자 및 개정사유를 명시하여 현행약관과 함께 제1항의 방식에 따라 그 개정약관의 적용일자 15일 전부터 적용일자 전일까지 공지합니다. 다만, 이용자에게 불리한 사항의 약관 변경의 경우 30일 전부터 공지합니다.\n4. 회사가 전항에 따라 개정약관을 공지하면서 이용자에게 변경 약관의 적용일까지 명시적으로 거부의사를 표시하지 아니하면 동의의 의사표시가 표명된 것으로 본다는 뜻을 명확하게 공지하였음에도 이용자가 명시적으로 거부의 의사를 표시하지 아니한 경우, 회사는 이용자가 개정약관에 동의한 것으로 봅니다.\n5. 이용자가 개정약관의 적용에 동의하지 않는 경우 회사는 개정약관의 내용을 해당 이용자에게 적용할 수 없으며, 이용자는 이용계약을 해지할 수 있습니다. 다만, 기존 약관을 적용할 수 없는 특별한 사정이 있는 경우 회사는 이용계약을 해지할 수 있습니다.';

  @override
  String get logout => '로그아웃';

  @override
  String get name => '이름';

  @override
  String get phone => '휴대폰 번호';

  @override
  String empty_label(String title) {
    return '$title 정보를 추가해주세요.';
  }

  @override
  String get terms_title => '약관안내';

  @override
  String get terms_service_label => '서비스 이용 약관';

  @override
  String get terms_privacy_label => '개인정보 처리 방침';
}
