import 'package:exam_app/core/constants/app_constants.dart';
import 'package:exam_app/features/auth/presentation/views/ScreenTest.dart';
import 'package:exam_app/features/auth/presentation/views/reset_password_view.dart';
import 'package:exam_app/features/exams/data/models/dto/check_questions_request.dart';
import 'package:exam_app/features/exams/presentation/views/exam_view.dart';
import 'package:exam_app/features/exams/presentation/views/score_view.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/views/login_view.dart';
import '../../features/auth/presentation/views/signup_view.dart';
import '../../features/auth/presentation/views/splash_view.dart';
import '../../features/auth/presentation/views/otp_verification_view.dart';
import '../../features/auth/presentation/views/forget_password_view.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppConstants.examPath,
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
      GoRoute(
        path: AppConstants.splashRoute,
        builder: (context, state) => SplashView(),
      ),
      // GoRoute(
      //   path: AppConstants.testScreenRoute,
      //   builder: (context, state) => Screentest(),
      // ),
      GoRoute(
        path: AppConstants.signUpRoute,
        builder: (context, state) => SignupView(),
      ),
      GoRoute(
        path: AppConstants.examPath,
        builder: (context, state) => ExamView(examId: '',),
      ),
      GoRoute(
        path: AppConstants.scorePath,
        builder: (context, state) {
          final request = state.extra as CheckQuestionsRequest;
          return ScoreView(request: request);
        },
      ),
      GoRoute(
        path: AppConstants.screentest,
        builder: (context, state) => Screentest(),
      ),
    ],
  );
}
