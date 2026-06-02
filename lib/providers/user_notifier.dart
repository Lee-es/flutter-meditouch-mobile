import 'package:meditouch/auth/auth_controller.dart';
import 'package:meditouch/config/service_locator.dart';
import 'package:meditouch/data/model/request/join_site_request.dart';
import 'package:meditouch/data/model/response/user_response.dart';
import 'package:meditouch/data/model/response/user_site_response.dart';
import 'package:meditouch/data/repository/user_repository_impl.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_notifier.g.dart';

class UserDataState {
  final bool isLoading;
  final UserResponse? user;
  final UserSiteResponse? site;
  final bool isSite;

  const UserDataState({
    required this.isLoading,
    required this.user,
    required this.site,
    required this.isSite,
  });

  const UserDataState.initial()
      : isLoading = true,
        user = null,
        site = null,
        isSite = false;

  UserDataState copyWith({
    bool? isLoading,
    UserResponse? user,
    UserSiteResponse? site,
    bool? isSite,
  }) {
    return UserDataState(
      isLoading: isLoading ?? this.isLoading,
      user: user ?? this.user,
      site: site ?? this.site,
      isSite: isSite ?? this.isSite,
    );
  }
}

@Riverpod(keepAlive: true)
class UserNotifier extends _$UserNotifier {
  UserRepository get _userRepository => ServiceLocator().userRepository;

  @override
  Future<UserDataState> build() async {
    // 1) Auth 상태 확인
    final auth = ref.watch(authControllerProvider);

    if (auth.isLoading) {
      return const UserDataState.initial();
    }

    final authState = auth.value;

    // 로그인 안 된 상태 → 전역 user/site/isSite 초기화
    if (authState == null ||
        authState.status != AuthStatus.authenticated) {
      return const UserDataState(
        isLoading: false,
        user: null,
        site: null,
        isSite: false,
      );
    }

    // 로그인 된 상태 → 유저/사이트 정보 로딩
    return _loadUserAndSite();
  }

  Future<UserDataState> _loadUserAndSite() async {
    final user = await _userRepository.getUser();

    // isSite 여부
    bool isSite = user.isSite;
    UserSiteResponse? site;

    try {
      if (isSite) {
        site = await _userRepository.getSite();
      }
    } catch (_) {
      // isSite/site 실패해도 앱이 터지지는 않게 무시
      isSite = false;
      site = null;
    }

    return UserDataState(
      isLoading: false,
      user: user,
      site: site,
      isSite: isSite,
    );
  }

  /// 로그인 성공 직후 AuthController 에서 호출
  Future<void> loadAfterLogin() async {
    // 로딩 상태로
    state = const AsyncValue.data(UserDataState.initial());

    try {
      final loaded = await _loadUserAndSite();
      state = AsyncValue.data(loaded);
    } catch (_) {
      // 에러 메세지는 안 쓸거라서 그냥 "비어있는 상태 + 로딩 끝" 으로만
      state = const AsyncValue.data(
        UserDataState(
          isLoading: false,
          user: null,
          site: null,
          isSite: false,
        ),
      );
    }
  }

  /// 마이페이지 등에서 수동 새로고침
  Future<void> refresh() async {
    state = AsyncValue.data(
      (state.value ?? const UserDataState.initial())
          .copyWith(isLoading: true),
    );

    try {
      final loaded = await _loadUserAndSite();
      state = AsyncValue.data(loaded);
    } catch (_) {
      state = AsyncValue.data(
        (state.value ?? const UserDataState.initial())
            .copyWith(isLoading: false),
      );
    }
  }

  /// 기관(사이트) 가입
  Future<String> joinSite(JoinSiteRequest data) async {
    final msg = await _userRepository.joinSite(data: data);

    // joinSite 내부에서 setSite(...)까지 해주니까
    // 다시 getSite / isSite 로 상태 동기화
    try {
      final site = await _userRepository.getSite();
      final isSite = await _userRepository.isSite();

      state = AsyncValue.data(
        (state.value ?? const UserDataState.initial()).copyWith(
          isLoading: false,
          site: site,
          isSite: isSite,
        ),
      );
    } catch (_) {
      state = AsyncValue.data(
        (state.value ?? const UserDataState.initial()).copyWith(
          isLoading: false,
          isSite: false,
        ),
      );
    }

    return msg;
  }

  /// 기관(사이트) 해지
  Future<String> withdrawSite() async {
    final msg = await _userRepository.withdrawSite();

    try {
      final isSite = await _userRepository.isSite();

      state = AsyncValue.data(
        (state.value ?? const UserDataState.initial()).copyWith(
          isLoading: false,
          site: null,
          isSite: isSite, // 보통 false 가 나올 것
        ),
      );
    } catch (_) {
      state = AsyncValue.data(
        (state.value ?? const UserDataState.initial()).copyWith(
          isLoading: false,
          site: null,
          isSite: false,
        ),
      );
    }

    return msg;
  }

  /// AuthController 에서 로그아웃/탈퇴 이후에 호출하면 됨
  Future<void> reset() async {
    state = const AsyncValue.data(
      UserDataState(
        isLoading: false,
        user: null,
        site: null,
        isSite: false,
      ),
    );
  }
}