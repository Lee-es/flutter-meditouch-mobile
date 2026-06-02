import 'package:meditouch/config/config.dart';
import 'package:meditouch/config/service_locator.dart';
import 'package:meditouch/data/model/access_token.dart';
import 'package:meditouch/data/model/request/at_refresh_request.dart';
import 'package:meditouch/data/model/request/join_request.dart';
import 'package:meditouch/data/model/request/login_oauth_request.dart';
import 'package:meditouch/data/model/request/sms_cert_number_request.dart';
import 'package:meditouch/data/model/response/at_refresh_response.dart';
import 'package:meditouch/data/repository/auth_repository_impl.dart';
import 'package:meditouch/data/repository/bp_repository.dart';
import 'package:meditouch/data/repository/user_repository_impl.dart';
import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'auth_controller.g.dart';

class AuthEvents {
  /// 401 발생 시 호출되는 콜백.
  static VoidCallback? onUnauthorizedFromApi;
}



// 인증 상태를 정의하는 Enum
enum AuthStatus {
  initializing,     // 앱 시작 시, 로컬 토큰/유저 로딩 중
  unauthenticated,  // 로그인 안 된 상태
  authenticating,   // 로그인/회원가입 진행 중
  authenticated,    // 정상 로그인 상태
  error,            // 치명적 에러 (토큰 꼬임 등)
}



class AuthState {
  final AuthStatus status;
  final String? errorMessage;
  final SOCIAL? lastLoginType;

  const AuthState({
    required this.status,
    this.errorMessage,
    this.lastLoginType
  });

  const AuthState.initial()
      : status = AuthStatus.initializing,
        errorMessage = null,
        lastLoginType = null;

  AuthState copyWith({
    AuthStatus? status,
    String? errorMessage,
    SOCIAL? lastLoginType,
  }) {
    return AuthState(
      status: status ?? this.status,
      errorMessage: errorMessage,
      lastLoginType: lastLoginType ?? this.lastLoginType,
    );
  }
}



@riverpod
class AuthController extends _$AuthController {
  bool _isRefreshing = false;

  // ServiceLocator 통해 필요한 객체 가져오기
  AuthRepository get _authRepository => ServiceLocator().authRepository;
  UserRepository get _userRepository => ServiceLocator().userRepository;
  BpRepository get _bpRepository => ServiceLocator().bpRepository;


  @override
  Future<AuthState> build() async {
    // 401 이벤트 콜백 등록
    AuthEvents.onUnauthorizedFromApi = onUnauthorizedFromApi;
    final SOCIAL? lastLoginType = await _authRepository.getLastLoginType();
    // 1) 로컬에서 토큰/만료 시간 읽기
    final at = await _authRepository.getAt();       // String?
    final rt = await _authRepository.getRt();       // String?
    final atExp = await _authRepository.getAtExp(); // DateTime?
    final rtExp = await _authRepository.getRtExp(); // DateTime?

    final now = DateTime.now().toUtc();

    // ─────────────────────────────────────
    // 1. RT 없거나 만료 → 완전 로그아웃 상태로 시작
    // ─────────────────────────────────────
    final hasRt = rt != null && rt.isNotEmpty;
    final isRtExpired = rtExp == null ? true : rtExp.isBefore(now);

    if (!hasRt || isRtExpired) {
      await _forceLogout();
      return  AuthState(
        status: AuthStatus.unauthenticated,
        lastLoginType: lastLoginType
      );
    }

    // ─────────────────────────────────────
    // 2. RT는 유효하지만 AT가 없거나 만료 → 자동 리프레시 시도
    // ─────────────────────────────────────
    final hasAt = at != null && at.isNotEmpty;
    final isAtExpired = atExp == null ? true : atExp.isBefore(now);

    if (!hasAt || isAtExpired) {
      // 앱 시작 시점에서 자동 리프레시 한 번 시도
      final refreshed = await tryRefreshAccessToken();
      if (!refreshed) {
        return  AuthState(
          status: AuthStatus.unauthenticated,
            lastLoginType: lastLoginType
        );
      }

      // 리프레시 성공 → 로그인 상태로 시작
      return  AuthState(status: AuthStatus.authenticated,lastLoginType: lastLoginType);
    }

    // ─────────────────────────────────────
    // 3. AT/RT 둘 다 유효 → 로그인 상태로 시작
    // ─────────────────────────────────────
    return  AuthState(status: AuthStatus.authenticated,lastLoginType: lastLoginType);
  }

  // ─────────────────────────────────────
  // 공통 강제 로그아웃
  // ─────────────────────────────────────
  Future<void> _forceLogout({String? reason}) async {
    final SOCIAL? lastLoginType =
        state.value?.lastLoginType ??
            await _authRepository.getLastLoginType();
    try {

      // 로컬 토큰/유저 정보 정리
      await _authRepository.logout();
      await _userRepository.logout();
      await _bpRepository.deleteAll();
      state = AsyncValue.data(
        AuthState(
          status: AuthStatus.unauthenticated,
          errorMessage:
          reason ?? '세션이 만료되었습니다. 다시 로그인해 주세요.',
          lastLoginType: lastLoginType
        ),
      );
    } catch (e) {
      state = AsyncValue.data(
        AuthState(
          status: AuthStatus.unauthenticated,
          errorMessage:
          reason ?? '로그아웃 처리 중 오류가 발생했습니다.',
            lastLoginType: lastLoginType
        ),
      );
    }
  }

  // ─────────────────────────────────────
  // RT 기반 AT 리프레시 시도
  //  - 성공: true (상태는 authenticated)
  //  - 실패: false (_forceLogout 내부에서 상태 처리)
  // ─────────────────────────────────────
  Future<bool> tryRefreshAccessToken() async {
    if (_isRefreshing) {
      return false;
    }
    final SOCIAL? lastLoginType =
        state.value?.lastLoginType ??
            await _authRepository.getLastLoginType();
    _isRefreshing = true;
    try {
      final rt = await _authRepository.getRt();
      if (rt == null || rt.isEmpty) {
        await _forceLogout(reason: '세션 정보가 유효하지 않습니다.');
        return false;
      }

      final AtRefreshRequest request = AtRefreshRequest(refreshToken: rt);

      final AtRefreshResponse? res =
      await _authRepository.refreshAt(data: request);
      if (res == null) {
        await _forceLogout(reason: '로그인 정보가 없습니다.');
        return false;
        }
      if (res.isLogout) {
        await _forceLogout(reason: '로그인 정보가 만료되었습니다.');
        return false;
      }

      final AccessToken? newAt = res.accessToken;
      if (newAt == null) {
        await _forceLogout(reason: '세션이 만료되었습니다. 다시 로그인해 주세요.');
        return false;
      }

      // 새 AT 저장
      await _authRepository.saveAt(data: newAt);
      state =  AsyncValue.data(
        AuthState(status: AuthStatus.authenticated,lastLoginType: lastLoginType),
      );
      return true;
    } catch (e) {
      await _forceLogout(
        reason: '세션 연장 중 오류가 발생하여 로그아웃되었습니다.',
      );
      return false;
    } finally {
      _isRefreshing = false;
    }
  }


  Future<void> onUnauthorizedFromApi() async {
    // 정책: 먼저 RT로 AT 리프레시 시도 → 실패 시 강제 로그아웃
    final refreshed = await tryRefreshAccessToken();
    if (!refreshed) {
      return;
    }
  }


  Future<void> logout() async {
    try {
      await _authRepository.logout(); // 서버 로그아웃 시도
    } finally {
      await _forceLogout(reason: '로그아웃되었습니다.');
    }
  }

  Future<void> withdraw() async{
    try{
      await _authRepository.withdraw();
    }finally{
      await _forceLogout(reason: '탈퇴되었습니다.');
    }
  }


  Future<bool> runLogin({
    required LoginOauthRequest data,
  }) async {
    final current = state.value ?? const AuthState.initial();

    // [A] 함수 진입 로그
    debugPrint('[AuthController] runLogin() start');
    debugPrint('[AuthController]   provider=${data.provider}, '
        'phone=${data.providerSub}, '
        'code=${data.provider}');

    // 1) 로딩 상태
    state = AsyncValue.data(
      current.copyWith(
        status: AuthStatus.authenticating,
        errorMessage: null,
      ),
    );
    debugPrint('[AuthController] state.status=${state.value?.status} (authenticating 진입)');

    try {
      // 2) 로그인 API 호출 직전/직후 로그
      final SOCIAL? social = SOCIAL.socialFromCode(data.provider);
      debugPrint('[AuthController] call _authRepository.runLogin... '
          'social=$social');

      final response = await _authRepository.runLogin(data: data);
      debugPrint('[AuthController] runLogin() api response='
          '${response?.toString()}');

      // [B] response == null 분기
      if (response == null) {
        debugPrint('[AuthController] response == null → error 처리');
        state = AsyncValue.data(
          current.copyWith(
            status: AuthStatus.error,
            errorMessage: '서버 오류로 로그인에 실패했습니다.',
          ),
        );
        debugPrint('[AuthController] state.status=${state.value?.status}');
        return false;
      }

      // [C] 응답 필드 상황 로그
      final isSignedUp = response.isSingedUp;
      debugPrint('[AuthController] isSignedUp=$isSignedUp, '
          'token?=${response.token != null}, '
          'providerSub=${response.providerSub}');

      // 3) 회원가입 안 된 상태 → 회원가입 화면으로
      if (!isSignedUp) {
        debugPrint('[AuthController] isSignedUp=false → 회원가입 필요 분기');
        state = const AsyncValue.data(
          AuthState(
            status: AuthStatus.unauthenticated,
            errorMessage: null,
            // lastLoginType: social,  필요하면 넣기
          ),
        );
        debugPrint('[AuthController] state.status=${state.value?.status}');
        return false;
      }

      // 4) 가입되어 있고 토큰도 있는 상태
      final token = response.token;
      if (token == null) {
        debugPrint('[AuthController] token == null → error 처리');
        state = AsyncValue.data(
          current.copyWith(
            status: AuthStatus.error,
            errorMessage: '로그인 토큰 정보가 없습니다.',
          ),
        );
        debugPrint('[AuthController] state.status=${state.value?.status}');
        return false;
      }

      debugPrint('[AuthController] saveToken & setLastLoginType 시작');
      await _authRepository.saveToken(data: token);
      await _authRepository.setLastLoginType(data: social!);


      // 5) 최종 Auth 상태
      state = AsyncValue.data(
        AuthState(
          status: AuthStatus.authenticated,
          errorMessage: null,
          lastLoginType: social,
        ),
      );
      debugPrint('[AuthController] 로그인 성공 → state.status=${state.value?.status}');
      return true;
    } catch (e, st) {
      // [D] 예외 로그 (에러 메시지 + 스택트레이스)
      debugPrint('[AuthController] runLogin() exception: $e');
      debugPrint('[AuthController] stackTrace: $st');

      state = AsyncValue.data(
        current.copyWith(
          status: AuthStatus.error,
          errorMessage: '로그인 중 오류가 발생했습니다.',
        ),
      );
      debugPrint('[AuthController] state.status=${state.value?.status} (catch 블록)');
      return false;
    }
  }

  Future<bool> sendCertNumber({required SmsCertNumberRequest data}) async{
     final bool check = await _authRepository.sendCertNumber(data: data);
     return check;
  }

  Future<bool> join({required JoinRequest data}) async {
    final current = state.value ?? const AuthState.initial();

    // 1) 회원가입 진행중 상태
    state = AsyncValue.data(
      current.copyWith(
        status: AuthStatus.authenticating,
        errorMessage: null,
      ),
    );

    try {
      // 2) 실제 회원가입 API 호출 (토큰 저장까지는 Repository가 처리)
      final bool success = await _authRepository.join(data: data);

      if (!success) {
        // 3) 서버에서 token/data 없어서 실패한 경우
        state = AsyncValue.data(
          current.copyWith(
            status: AuthStatus.error,
            errorMessage: '회원가입에 실패했습니다. 다시 시도해 주세요.',
          ),
        );
        return false;
      }

      // 4) 회원가입 성공 → 마지막 로그인 타입 저장
      final SOCIAL? social = SOCIAL.socialFromCode(data.provider);
      if (social != null) {
        await _authRepository.setLastLoginType(data: social);
      }

      // 5) 최종 인증 상태를 로그인 완료로 세팅
      state = AsyncValue.data(
        AuthState(
          status: AuthStatus.authenticated,
          errorMessage: null,
          lastLoginType: social,
        ),
      );


      return true;
    } catch (e, st) {
      debugPrint('[AuthController] join() exception: $e');
      debugPrint('[AuthController] stackTrace: $st');

      state = AsyncValue.data(
        current.copyWith(
          status: AuthStatus.error,
          errorMessage: '회원가입 중 오류가 발생했습니다.',
        ),
      );
      return false;
    }
  }
}