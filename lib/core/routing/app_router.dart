import 'package:exam_app/core/constants/app_constants.dart';
import 'package:exam_app/features/auth/presentation/views/reset_password_view.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/screens/ScreenTest.dart';
import '../../features/auth/presentation/screens/login_view.dart';
import '../../features/auth/presentation/screens/signup_view.dart';
import '../../features/auth/presentation/screens/splash_view.dart';
import '../../features/auth/presentation/views/otp_verification_view.dart';
import '../../features/auth/presentation/views/forget_password_view.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppConstants.splashRoute,
    routes: [
      GoRoute(
        path: AppConstants.forgetPasswordPath,
        builder: (context, state) => const ForgetPasswordView(),
      ),
      GoRoute(
        path: AppConstants.emailVerificationPath,
        builder: (context, state) {
          final email = state.extra as String;

          return OtpVerificationView(email: email);
        },
      ),

      GoRoute(
        path: AppConstants.resetPasswordPath,
        builder: (context, state) =>
            ResetPasswordView(email: state.extra as String),
      ),

      GoRoute(
        path: AppConstants.loginRoute,
        builder: (context, state) => LoginView(),
      ),
      GoRoute(path: AppConstants.splashRoute, builder: (context, state) => SplashView()),
      GoRoute(
        path: AppConstants.testScreenRoute,
        builder: (context, state) => Screentest(),
      ),
      GoRoute(
        path: AppConstants.signUpRoute,
        builder: (context, state) => SignupView(),
      ),
    ],
  );
}
