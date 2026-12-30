import 'package:exam_app/core/constants/app_constants.dart';
import 'package:exam_app/features/auth/presentation/views/ScreenTest.dart';
import 'package:exam_app/features/auth/presentation/views/reset_password_view.dart';
import 'package:exam_app/features/exams/data/models/dto/check_questions_request.dart';
import 'package:exam_app/features/exams/presentation/views/exam_review_view.dart';
import 'package:exam_app/features/exams/presentation/views/exam_view.dart';
import 'package:exam_app/features/exams/presentation/views/score_view.dart';
import 'package:exam_app/features/profile/domain/entities/profile_entity.dart';
import 'package:exam_app/features/profile/presentation/views/change_password_view.dart';
import 'package:exam_app/features/profile/presentation/views/edit_profile_view.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/views/login_view.dart';
import '../../features/auth/presentation/views/signup_view.dart';
import '../../features/auth/presentation/views/splash_view.dart';
import '../../features/auth/presentation/views/otp_verification_view.dart';
import '../../features/auth/presentation/views/forget_password_view.dart';
import '../../features/exams/presentation/views/exam_details_args.dart';
import '../../features/exams/presentation/views/exam_details_view.dart';
import '../../features/exams/presentation/views/subject_exam_args.dart';
import '../../features/exams/presentation/views/subjects_exams_view.dart';
import '../../features/home/presentation/views/home_layout_view.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppConstants.splashRoute,
    redirect: (context, state) {
      if (state.matchedLocation == '/') {
        return AppConstants.splashRoute;
      }
      return null;
    },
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
      GoRoute(
        path: AppConstants.testScreenRoute,
        builder: (context, state) => Screentest(),
      ),
      GoRoute(
        path: AppConstants.signUpRoute,
        builder: (context, state) => SignupView(),
      ),
      GoRoute(
        path: AppConstants.examPath,
        builder: (context, state) {
          final extra = state.extra;
          if (extra is ExamDetailsArgs) {
            return ExamView(examId: extra.examId, details: extra);
          }
          return ExamView(examId: extra as String);
        },
      ),
      GoRoute(
        path: AppConstants.scorePath,
        builder: (context, state) {
          final extra = state.extra;
          if (extra
              is ({
                CheckQuestionsRequest request,
                String examId,
                ExamDetailsArgs? details,
                int elapsedSeconds,
              })) {
            return ScoreView(
              request: extra.request,
              examId: extra.examId,
              details: extra.details,
              elapsedSeconds: extra.elapsedSeconds,
            );
          }
          final args =
              extra as ({CheckQuestionsRequest request, String examId});
          return ScoreView(request: args.request, examId: args.examId);
        },
      ),
      GoRoute(
        path: AppConstants.screentest,
        builder: (context, state) => Screentest(),
      ),

      GoRoute(
        path: AppConstants.home,
        builder: (context, state) => const HomeLayoutView(),
      ),

      GoRoute(
        path: AppConstants.subjectExams,
        builder: (context, state) {
          final args = state.extra as SubjectExamsArgs;
          return SubjectExamsView(
            subjectExamsArgs: SubjectExamsArgs(
              title: args.title,
              subjectId: args.subjectId,
            ),
          );
        },
      ),

      GoRoute(
        path: AppConstants.examDetails,
        builder: (context, state) =>
            ExamDetailsView(args: state.extra as ExamDetailsArgs),
      ),
      GoRoute(
        path: AppConstants.editProfilePath,
        builder: (context, state) =>
            EditProfileView(user: state.extra as ProfileEntity),
      ),
      GoRoute(
        path: AppConstants.changePasswordPath,
        builder: (context, state) => const ChangePasswordView(),
      ),
      GoRoute(
        path: AppConstants.answersPath,
        builder: (context, state) =>
            ExamReviewView(examId: state.extra as String),
      ),
    ],
  );
}
