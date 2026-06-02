import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ko.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ko'),
  ];

  /// The title of the application
  ///
  /// In ko, this message translates to:
  /// **'메디터치'**
  String get appTitle;

  ///
  ///
  /// In ko, this message translates to:
  /// **'메디터치에 오신 걸 환영합니다.\n스마트하게 건강 관리하세요!'**
  String get homeWelcomeMessage;

  ///
  ///
  /// In ko, this message translates to:
  /// **'아이디'**
  String get id;

  ///
  ///
  /// In ko, this message translates to:
  /// **'혈압'**
  String get bp;

  ///
  ///
  /// In ko, this message translates to:
  /// **'{high}/{low}'**
  String bpHighLow(int high, int low);

  ///
  ///
  /// In ko, this message translates to:
  /// **'혈압입력'**
  String get bpInputTitle;

  ///
  ///
  /// In ko, this message translates to:
  /// **'mmHg'**
  String get bpUnit;

  ///
  ///
  /// In ko, this message translates to:
  /// **'수축기혈압'**
  String get bpHigh;

  ///
  ///
  /// In ko, this message translates to:
  /// **'이완기혈압'**
  String get bpLow;

  ///
  ///
  /// In ko, this message translates to:
  /// **'맥박'**
  String get pulse;

  ///
  ///
  /// In ko, this message translates to:
  /// **'bpm'**
  String get pulseUnit;

  ///
  ///
  /// In ko, this message translates to:
  /// **'로그인'**
  String get login;

  ///
  ///
  /// In ko, this message translates to:
  /// **'기업 정보를 입력해주세요'**
  String get companyJoinTitle;

  ///
  ///
  /// In ko, this message translates to:
  /// **'기업회원 전환'**
  String get btnCompanyJoin;

  ///
  ///
  /// In ko, this message translates to:
  /// **'매니저 아이디를 입력해 주세요.'**
  String get hintCompanyID;

  ///
  ///
  /// In ko, this message translates to:
  /// **'·  측정 결과가 자동으로 MTM 관리자 페이지에 저장됩니다.'**
  String get companyJoinSummaryOne;

  ///
  ///
  /// In ko, this message translates to:
  /// **'·  홈화면에서 기업 공지사항을 바로 확인할 수 있습니다'**
  String get companyJoinSummaryTwo;

  ///
  ///
  /// In ko, this message translates to:
  /// **'·  MTA 홈화면 상단에 기업 로고 및 명칭이 표시됩니다.'**
  String get companyJoinSummaryThree;

  ///
  ///
  /// In ko, this message translates to:
  /// **'기업회원 해지'**
  String get btnCompanyQuit;

  /// No description provided for @btncCntinue.
  ///
  /// In ko, this message translates to:
  /// **'계속이용하기'**
  String get btncCntinue;

  ///
  ///
  /// In ko, this message translates to:
  /// **'해지하기'**
  String get btnCompanyQuitCancel;

  ///
  ///
  /// In ko, this message translates to:
  /// **'해지하기 전 전 꼭 확인하세요!'**
  String get companyQuitTitle;

  ///
  ///
  /// In ko, this message translates to:
  /// **'·  측정 결과가 자동으로 MTM 관리자 페이지에 저장됩니다.'**
  String get companyQuitSummaryOne;

  ///
  ///
  /// In ko, this message translates to:
  /// **'·  홈화면에서 기업 공지사항을 바로 확인할 수 있습니다'**
  String get companyQuitSummaryTwo;

  ///
  ///
  /// In ko, this message translates to:
  /// **'·  MTA 홈화면 상단에 기업 로고 및 명칭이 표시됩니다.'**
  String get companyQuitSummaryThree;

  ///
  ///
  /// In ko, this message translates to:
  /// **'메모'**
  String get memo;

  ///
  ///
  /// In ko, this message translates to:
  /// **'{count}/50'**
  String memoUnit(int count);

  ///
  ///
  /// In ko, this message translates to:
  /// **'저장'**
  String get btn_save;

  ///
  ///
  /// In ko, this message translates to:
  /// **'측정 일자'**
  String get inputDay;

  ///
  ///
  /// In ko, this message translates to:
  /// **'측정 시간'**
  String get inputTime;

  ///
  ///
  /// In ko, this message translates to:
  /// **'정상 혈압 범위는 '**
  String get bpGuideOne;

  ///
  ///
  /// In ko, this message translates to:
  /// **'120/180'**
  String get bpGuideTwo;

  ///
  ///
  /// In ko, this message translates to:
  /// **'mmHg 미만입니다.'**
  String get bpGuideThree;

  ///
  ///
  /// In ko, this message translates to:
  /// **'혈압은 '**
  String get bpGuideFour;

  ///
  ///
  /// In ko, this message translates to:
  /// **' 입니다.'**
  String get bpGuideFive;

  ///
  ///
  /// In ko, this message translates to:
  /// **'제 1조 (목적)'**
  String get termsServiceOneTitle;

  ///
  ///
  /// In ko, this message translates to:
  /// **'이 약관은 주식회사 노블링크(이하 \"회사\")가 제공하는 메디터치 (이하\"본 서비스\") 이용에 관하여 이용기관과 이용자가 본 서비스를 이용조건과 절차 등 제반 사항에 관해 규정하는 것을 목적으로 합니다.'**
  String get termsServiceOneBody;

  ///
  ///
  /// In ko, this message translates to:
  /// **'제 2조 (용어의 정의)'**
  String get termsServiceTwoTitle;

  ///
  ///
  /// In ko, this message translates to:
  /// **'1. \"본 서비스\"라 함은 이용기관에서 이용자의 건강관리를 위해 건강측정 및 기록관리를 제공하는 서비스를 말합니다.\n2. \"이용기관\"이라 함은 회사와 체결된 본 서비스를 제공하는 기관을 말합니다.\n3. \"이용자\"라 함은 본 서비스를 이용하기 위하여 이 약관에 동의하고 이용하는 자를 말합니다.'**
  String get termsServiceTwoBody;

  ///
  ///
  /// In ko, this message translates to:
  /// **'제3조 (약관의 게시와 개정)'**
  String get termsServiceThreeTitle;

  ///
  ///
  /// In ko, this message translates to:
  /// **'1. 회사는 이용자가 약관의 내용을 쉽게 알 수 있도록 본 서비스 회원가입 초기 화면에 게시합니다.\n2. 회사는 약관의 규제에 관한 법률, 정보통신망 이용촉진 및 정보 보호 등에 관한 법률 및 전자서명법 등 관련 법령을 위배하지 않는 범위에서 이 약관을 개정할 수 있습니다.\n3. 회사가 약관을 개정할 경우에는 적용일자 및 개정사유를 명시하여 현행약관과 함께 제1항의 방식에 따라 그 개정약관의 적용일자 15일 전부터 적용일자 전일까지 공지합니다. 다만, 이용자에게 불리한 사항의 약관 변경의 경우 30일 전부터 공지합니다.\n4. 회사가 전항에 따라 개정약관을 공지하면서 이용자에게 변경 약관의 적용일까지 명시적으로 거부의사를 표시하지 아니하면 동의의 의사표시가 표명된 것으로 본다는 뜻을 명확하게 공지하였음에도 이용자가 명시적으로 거부의 의사를 표시하지 아니한 경우, 회사는 이용자가 개정약관에 동의한 것으로 봅니다.\n5. 이용자가 개정약관의 적용에 동의하지 않는 경우 회사는 개정약관의 내용을 해당 이용자에게 적용할 수 없으며, 이용자는 이용계약을 해지할 수 있습니다. 다만, 기존 약관을 적용할 수 없는 특별한 사정이 있는 경우 회사는 이용계약을 해지할 수 있습니다.'**
  String get termsServiceThreeBody;

  ///
  ///
  /// In ko, this message translates to:
  /// **'제 1조 (목적)_개인'**
  String get termsPrivacyOneTitle;

  ///
  ///
  /// In ko, this message translates to:
  /// **'이 약관은 주식회사 노블링크(이하 \"회사\")가 제공하는 메디터치 (이하\"본 서비스\") 이용에 관하여 이용기관과 이용자가 본 서비스를 이용조건과 절차 등 제반 사항에 관해 규정하는 것을 목적으로 합니다.'**
  String get termsPrivacyOneBody;

  ///
  ///
  /// In ko, this message translates to:
  /// **'제 2조 (용어의 정의)_개인'**
  String get termsPrivacyTwoTitle;

  ///
  ///
  /// In ko, this message translates to:
  /// **'1. \"본 서비스\"라 함은 이용기관에서 이용자의 건강관리를 위해 건강측정 및 기록관리를 제공하는 서비스를 말합니다.\n2. \"이용기관\"이라 함은 회사와 체결된 본 서비스를 제공하는 기관을 말합니다.\n3. \"이용자\"라 함은 본 서비스를 이용하기 위하여 이 약관에 동의하고 이용하는 자를 말합니다.'**
  String get termsPrivacyTwoBody;

  ///
  ///
  /// In ko, this message translates to:
  /// **'제3조 (약관의 게시와 개정)_개인'**
  String get termsPrivacyThreeTitle;

  ///
  ///
  /// In ko, this message translates to:
  /// **'1. 회사는 이용자가 약관의 내용을 쉽게 알 수 있도록 본 서비스 회원가입 초기 화면에 게시합니다.\n2. 회사는 약관의 규제에 관한 법률, 정보통신망 이용촉진 및 정보 보호 등에 관한 법률 및 전자서명법 등 관련 법령을 위배하지 않는 범위에서 이 약관을 개정할 수 있습니다.\n3. 회사가 약관을 개정할 경우에는 적용일자 및 개정사유를 명시하여 현행약관과 함께 제1항의 방식에 따라 그 개정약관의 적용일자 15일 전부터 적용일자 전일까지 공지합니다. 다만, 이용자에게 불리한 사항의 약관 변경의 경우 30일 전부터 공지합니다.\n4. 회사가 전항에 따라 개정약관을 공지하면서 이용자에게 변경 약관의 적용일까지 명시적으로 거부의사를 표시하지 아니하면 동의의 의사표시가 표명된 것으로 본다는 뜻을 명확하게 공지하였음에도 이용자가 명시적으로 거부의 의사를 표시하지 아니한 경우, 회사는 이용자가 개정약관에 동의한 것으로 봅니다.\n5. 이용자가 개정약관의 적용에 동의하지 않는 경우 회사는 개정약관의 내용을 해당 이용자에게 적용할 수 없으며, 이용자는 이용계약을 해지할 수 있습니다. 다만, 기존 약관을 적용할 수 없는 특별한 사정이 있는 경우 회사는 이용계약을 해지할 수 있습니다.'**
  String get termsPrivacyThreeBody;

  ///
  ///
  /// In ko, this message translates to:
  /// **'로그아웃'**
  String get logout;

  ///
  ///
  /// In ko, this message translates to:
  /// **'이름'**
  String get name;

  ///
  ///
  /// In ko, this message translates to:
  /// **'휴대폰 번호'**
  String get phone;

  ///
  ///
  /// In ko, this message translates to:
  /// **'{title} 정보를 추가해주세요.'**
  String empty_label(String title);

  ///
  ///
  /// In ko, this message translates to:
  /// **'약관안내'**
  String get terms_title;

  ///
  ///
  /// In ko, this message translates to:
  /// **'서비스 이용 약관'**
  String get terms_service_label;

  ///
  ///
  /// In ko, this message translates to:
  /// **'개인정보 처리 방침'**
  String get terms_privacy_label;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ko'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ko':
      return AppLocalizationsKo();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
