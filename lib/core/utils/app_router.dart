import 'package:askor/Features/auth/presentation/manager/auth_cubit.dart';
import 'package:askor/Features/auth/presentation/view/forget_password_view.dart';
import 'package:askor/Features/auth/presentation/view/sign_in_view.dart';
import 'package:askor/Features/auth/presentation/view/sign_up_view.dart';
import 'package:askor/Features/auth/presentation/view/verify_view.dart';
import 'package:askor/Features/board/presintation/board_view.dart';
import 'package:askor/Features/home/presentation/views/home_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/src/widgets/basic.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:go_router/go_router.dart';

import '../../Features/Splash/presentation/views/splash_view.dart';
import '../di/dependency_injection.dart';

abstract class AppRouter {
  static const kHomeView = '/homeView';
  static const kBoardView = '/boardView';
  static const kSignInView = '/signInView';
  static const kSignUpView = '/signUpView';
  static const kForgetPasswordView = '/forgetPasswordView';
  static const kVerifyView = '/VerifyView';
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<
      NavigatorState>();
  static final router = GoRouter(
    navigatorKey: navigatorKey,
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashView()),

      GoRoute(path: kBoardView, builder: (context, state) => const BoardView()),

      //Authentication Routes
      GoRoute(
        path: kSignUpView,
        builder:
            (context, state) => SignUpView(),
      ),
      GoRoute(
        path: kSignInView,
        builder:
            (context, state) => SignInView(),
      ),
      GoRoute(
        path: kForgetPasswordView,
        builder:
            (context, state) => ForgetPasswordView(),
      ),
      // Home Route
      GoRoute(path: kHomeView, builder: (context, state) => const HomeView()),
      GoRoute(
        path: kVerifyView,
        builder:
            (context, state) => VerifyView(),
      ),
    ],
  );
}
