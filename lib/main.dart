import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meditouch/auth/auth_controller.dart';
import 'package:meditouch/providers/splash_notifier.dart';
import 'package:meditouch/router/app_router.dart';
import 'package:meditouch/config/service_locator.dart';
import 'package:meditouch/l10n/app_localizations.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await ServiceLocator().init();

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);


    ref.listen<AsyncValue<AuthState>>(
      authControllerProvider,
          (previous, next) {
        final prevStatus = previous?.value?.status;
        final nextStatus = next.value?.status;

        if (prevStatus == AuthStatus.authenticated &&
            nextStatus == AuthStatus.unauthenticated) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            router.go('/login');
          });
        }
      },
    );

    // 3) 스플래쉬 애니 끝난 뒤 분기
    ref.listen<bool>(
      splashProvider,
          (previous, next) {
        if (previous == false && next == true) {
          final authStateAsync = ref.read(authControllerProvider);
          final authStatus =
              authStateAsync.value?.status ?? AuthStatus.unauthenticated;

          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (authStatus == AuthStatus.authenticated) {
              router.go('/home');
            } else {
              router.go('/login');
            }
          });
        }
      },
    );

    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, _) {
        return MaterialApp.router(
          title: 'Meditouch App',
          locale: const Locale('ko'),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [Locale('ko')],
          debugShowCheckedModeBanner: false,
          routerConfig: router,
        );
      },
    );
  }
}