// base_consumer_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meditouch/core/theme/app_theme.dart';

/**
 * 공통 스크린 베이스 (Riverpod + Scaffold 템플릿)
 *
 * 개요
 * - 모든 “페이지”가 동일한 뼈대(Scaffold, AppBar, Body, BottomBar, SafeArea, 패딩, 키보드 리사이즈, 상태 보존)를
 *   일관된 방식으로 사용할 수 있도록 만든 베이스 클래스.
 * - 라이프사이클 훅(onInit / onReady / onDispose)을 제공해 초기화·표시 후 동작·정리의 위치를 명확히 분리한다.
 * - 부모가 이미 Scaffold를 갖는 환경( 모달/다이얼로그)에서는 Scaffold 중첩을 손쉽게 회피한다.
 *
 * 참고: ConsumerWidget vs StatefulWidget
 * - ConsumerWidget
 *   - Riverpod의 ref를 바로 사용해 Provider를 구독/읽기 용도에 특화된 가벼운 위젯.
 *   - 자체 State가 없으므로 컨트롤러(TextEditingController, AnimationController 등) 보관·해제가 필요하면
 *     별도 관리가 번거롭다(상위 상태, 훅, 다른 패턴 필요).
 *   - 단순 데이터 바인딩 화면, 로딩/에러/데이터 표시 화면에 적합.
 * - StatefulWidget
 *   - 위젯 자체가 State를 갖고 initState/dispose 등 수명 주기를 명확히 제어한다.
 *   - 컨트롤러/타이머/리스너/애니메이션 등을 필드로 보관하고 생성·해제할 수 있어 복잡 UI에 유리.
 *   - Riverpod 없이도 쓸 수 있으나, Riverpod을 함께 쓰려면 Consumer를 내부에 배치하거나
 *     ConsumerStatefulWidget을 사용해 ref 접근을 결합한다.
 *
 * 이 베이스는 ConsumerStatefulWidget 기반이므로,
 * - “ref 접근이 필요한 화면”과 “수명 관리가 필요한 화면”을 동시에 만족시키기 위한 용도다.
 *
 * 확장 포인트
 * - buildAppBar: AppBar 전체를 직접 구성하거나 null을 반환해 숨긴다.
 * - buildBottomNavigationBar: 하단 바 영역을 주입하거나 null을 반환해 숨긴다.
 * - buildBody: 페이지 핵심 UI를 구성한다. (필수)
 * - 옵션 게터: useSafeArea, bodyPadding, resizeToAvoidBottomInset, keepAlive, backgroundColor, wrapWithScaffold
 */
abstract class BaseConsumerScreen extends ConsumerStatefulWidget {
  const BaseConsumerScreen({super.key});

  /// 이 페이지를 실제로 그릴 State 구현을 반환한다.
  @override
  BaseConsumerScreenState<BaseConsumerScreen> createState();
}

/**
 * BaseConsumerScreen의 공통 State
 *
 * 구현 방법
 * - 최소 한 개의 메서드: buildBody(BuildContext, WidgetRef)를 반드시 구현한다.
 * - 필요에 따라 buildAppBar, buildBottomNavigationBar, 옵션 게터들, 라이프사이클 훅들을 오버라이드한다.
 *
 * AutomaticKeepAliveClientMixin의 역할
 * - 탭 전환, 페이지 전환, 스크롤 복귀 등으로 위젯이 화면에서 잠시 사라졌다 돌아올 때
 *   이 State를 “true” 두어 스크롤 위치, 폼 입력값, 임시 상태 등을 유지시킨다.
 * - wantKeepAlive가 true일 때 동작하며, build에서 super.build(context)를 반드시 호출해야 한다.
 * - 메모리와의 트레이드오프가 있으므로 무거운 화면은 필요 시 keepAlive를 false로 낮춘다.
 *
 * 라이프사이클 훅 가이드
 * - onInit: initState 시점. ref.read/listen 등록, 컨트롤러/타이머 생성 등 준비 작업을 수행한다.
 * - onReady: 첫 프레임 렌더 직후. SnackBar, Dialog, 네비게이션, 초기 fetch 등 화면 표시 이후 작업에 적합하다.
 * - onDispose: dispose 시점. 구독 해제, 컨트롤러/타이머 정리 등 마무리 작업을 수행한다.
 */
abstract class BaseConsumerScreenState<T extends BaseConsumerScreen>
    extends ConsumerState<T>
    with AutomaticKeepAliveClientMixin {
  // ────────────────────────────────────────────────────────────────────────────
  // Lifecycle Hooks
  // ────────────────────────────────────────────────────────────────────────────

  /**
   * initState 시점의 초기화 훅.
   * 권장: ref.read/listen 등록, 컨트롤러/타이머/스트림 초기화.
   * 주의: UI 표시가 필요한 사이드이펙트는 onReady에서 처리한다.
   */
  @protected
  void onInit() {}

  /**
   * 첫 프레임 렌더 직후 훅.
   * 권장: 초기 데이터 fetch, 스낵바/다이얼로그/바텀시트 표시, 네비게이션 트리거.
   */
  @protected
  void onReady() {}

  /**
   * dispose 시점의 해제 훅.
   * 권장: ref.listen 핸들 해제, 스트림/타이머/컨트롤러 dispose 또는 cancel.
   */
  @protected
  void onDispose() {}

  // ────────────────────────────────────────────────────────────────────────────
  // Layout Options
  // ────────────────────────────────────────────────────────────────────────────

  /**
   * 시스템 안전영역(노치/홈 인디케이터/상단 바)을 회피할지 여부.
   * 기본값: true
   */
  @protected
  bool get useSafeArea => true;

  /**
   * 바디 컨텐츠의 외곽 패딩.
   * 기본값: 24 px
   * vertical 경우 SizeBox 관리
   */
  @protected
  EdgeInsetsGeometry get bodyPadding =>
      EdgeInsetsDirectional.symmetric(horizontal: 24.w);

  /**
   * 키보드가 올라올 때 Scaffold가 바디 높이를 자동으로 줄여 가림을 방지할지.
   * 기본값: false
   * 영상/지도 같은 고정 레이아웃은 false로 두고 MediaQuery.viewInsets.bottom을 활용해 수동 패딩을 적용할 수 있다.
   */
  @protected
  bool get resizeToAvoidBottomInset => false;

  /**
   * 탭 전환/네비게이션 복귀 시 이 페이지의 State(스크롤 위치, 폼 값 등)를 보존할지.
   * 기본값: false (AutomaticKeepAliveClientMixin)
   * 메모리 사용과의 트레이드오프를 고려해 무거운 화면은 필요 시 false로 조정한다.
   */
  @protected
  bool get keepAlive => false;

  /**
   * Scaffold 배경색.
   * 기본값: white
   */
  @protected
  Color get backgroundColor => AppColors.backgroundWhite;

  /**
   * 이 페이지가 스스로 Scaffold를 만들지 여부.
   * 기본값: true
   * false면 본문 위젯만 반환한다. GoRouter Shell, 모달, 다이얼로그 내부처럼
   * 부모가 이미 Scaffold를 제공하는 상황에서 중첩을 방지하기 위해 사용한다.
   */
  @protected
  bool get wrapWithScaffold => true;

  // ────────────────────────────────────────────────────────────────────────────
  // Slots
  // ────────────────────────────────────────────────────────────────────────────

  /**
   * AppBar 전체를 직접 구성한다.
   * null을 반환하면 AppBar를 표시하지 않는다.
   */
  @protected
  PreferredSizeWidget? buildAppBar(BuildContext context) => null;

  /**
   * BottomNavigationBar 또는 커스텀 하단 바를 제공한다.
   * null을 반환하면 하단 바를 표시하지 않는다.
   */
  @protected
  Widget? buildBottomNavigationBar(BuildContext context) => null;

  /**
   * 페이지의 핵심 바디를 구성한다. (필수)
   * 이 메서드에서 ref.watch를 사용해 Provider를 구독하고 UI를 빌드한다.
   */
  @protected
  Widget buildBody(BuildContext context, WidgetRef ref);

  // ────────────────────────────────────────────────────────────────────────────
  // KeepAlive wiring
  // ────────────────────────────────────────────────────────────────────────────

  @override
  bool get wantKeepAlive => keepAlive;

  // ────────────────────────────────────────────────────────────────────────────
  // Flutter Lifecycle wiring
  // ────────────────────────────────────────────────────────────────────────────

  /// initState 연결부: onInit을 호출하고, 첫 프레임 이후 onReady를 예약한다.
  @override
  void initState() {
    super.initState();
    onInit();
    WidgetsBinding.instance.addPostFrameCallback((_) => onReady());
  }

  /// dispose 연결부: onDispose를 호출한 뒤 상위 dispose를 호출한다.
  @override
  void dispose() {
    onDispose();
    super.dispose();
  }

  // ────────────────────────────────────────────────────────────────────────────
  // Build
  // ────────────────────────────────────────────────────────────────────────────

  /**
   * 공통 빌드 구현.
   * 동작 순서
   * 1) keepAlive 반영을 위해 super.build(context)를 호출한다.
   * 2) buildBody를 호출해 본문을 생성한다.
   * 3) bodyPadding을 적용하고, useSafeArea가 true면 SafeArea로 감싼다.
   * 4) wrapWithScaffold가 false면 본문만 반환한다.
   * 5) 그렇지 않으면 Scaffold를 구성하고, AppBar/BottomBar는 슬롯이 제공될 때만 부착한다.
   */
  @override
  Widget build(BuildContext context) {
    super.build(context); // keepAlive 적용

    final core = Padding(padding: bodyPadding, child: buildBody(context, ref));
    final body = useSafeArea ? SafeArea(child: core) : core;

    if (!wrapWithScaffold) {
      // 부모가 Scaffold를 제공하는 경우: 내용만 반환
      return body;
    }

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: buildAppBar(context),
      body: body,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      bottomNavigationBar: buildBottomNavigationBar(context),
    );
  }
}
