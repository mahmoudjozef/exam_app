import 'package:exam_app/core/animate/app_animations.dart';
import 'package:exam_app/core/constants/app_constants.dart';
import 'package:exam_app/features/exams/presentation/cubit/exam_review/exam_review_state.dart';
import 'package:exam_app/features/exams/presentation/widgets/question_result_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../cubit/exam_review/exam_review_view_model.dart';

class ExamReviewViewBody extends StatelessWidget {
  const ExamReviewViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExamReviewViewmodel, ExamReviewState>(
      builder: (context, state) {
        if (state.reviewState.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state.reviewState.errorMessage != null) {
          return Center(child: Text(state.reviewState.errorMessage!));
        }
        final results = state.reviewState.data ?? [];
        if (results.isEmpty) {
          return  Center(child: Text(AppConstants.noResultsMessage));
        }
        return ListView.separated(
          padding: EdgeInsets.all(20.r),
          itemCount: results.length,
          separatorBuilder: (_, _) => SizedBox(height: 32.h),
          itemBuilder: (_, index) =>
              AppAnimations.animateItem(QuestionResultCard(result: results[index]), index),
        );
      },
    );
  }
}