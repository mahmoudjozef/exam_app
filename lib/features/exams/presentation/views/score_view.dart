import 'package:exam_app/config/di/di.dart';
import 'package:exam_app/core/constants/app_constants.dart';
import 'package:exam_app/core/theme/app_colors.dart';
import 'package:exam_app/core/widgets/custom_button.dart';
import 'package:exam_app/features/exams/data/models/dto/check_questions_request.dart';
import 'package:exam_app/features/exams/presentation/cubit/score/score_events.dart';
import 'package:exam_app/features/exams/presentation/cubit/score/score_state.dart';
import 'package:exam_app/features/exams/presentation/cubit/score/score_viewmodel.dart';
import 'package:exam_app/features/exams/presentation/widgets/score_circle.dart';
import 'package:exam_app/features/exams/presentation/widgets/score_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

/// Data passed to the score route (the answers + which exam it was).
class ScoreArgs {
  final CheckQuestionsRequest request;
  final String examId;
  const ScoreArgs({required this.request, required this.examId});
}

class ScoreView extends StatelessWidget {
  const ScoreView({super.key, required this.request, required this.examId});
  final CheckQuestionsRequest request;
  final String examId;
  @override
  Widget build(BuildContext context) {
    return BlocProvider<ScoreViewmodel>(
      create: (context) =>
          getIt<ScoreViewmodel>()..onEvent(CheckQuestionsEvent(request)),
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) context.go(AppConstants.home);
        },
        child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Text(AppConstants.examScoreTitel),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go(AppConstants.home),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            spacing: 24,
            children: [
              BlocBuilder<ScoreViewmodel, ScoreState>(
                builder: (context, state) {
                  if (state.resultState.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state.resultState.errorMessage != null) {
                    return Center(child: Text(state.resultState.errorMessage!));
                  }

                  final result = state.resultState.data;
                  if (result == null) return const SizedBox.shrink();

                  return Row(
                    spacing: 24,
                    children: [
                      ScoreCircle(percentage: result.percentage),
                      Expanded(
                        child: Column(
                          spacing: 8,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ScoreRow(
                              label: AppConstants.correctTitelBody,
                              color: AppColors.primaryColor,
                              count: result.correct,
                            ),
                            ScoreRow(
                              label: AppConstants.inCorrectTitelBody,
                              color: AppColors.errorColor,
                              count: result.wrong,
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
              SizedBox(height: 40.h),
              CustomButton(text: AppConstants.showresults, onPressed: () {}),
              CustomButton(
                text: AppConstants.startAgain,
                onPressed: () =>
                    context.go(AppConstants.examPath, extra: examId),
                isOutlined: true,
              ),
            ],
          ),
        ),
      ),
      ),
    );
  }
}