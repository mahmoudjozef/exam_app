import 'package:exam_app/core/constants/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/constants/app_constants.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../cubit/get_all_exams_on_subject/get_all_exams_on_subject_cubit.dart';
import '../cubit/get_all_exams_on_subject/get_all_exams_on_subject_events.dart';
import '../cubit/get_all_exams_on_subject/get_all_exams_on_subject_state.dart';
import '../views/exam_details_args.dart';
import 'exam_card.dart';

class ExamsList extends StatelessWidget {
  const ExamsList({super.key, required this.subjectId, required this.subjectTitle});

  final String subjectId;
  final String subjectTitle;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetAllExamsOnSubjectCubit, GetAllExamsOnSubjectState>(
      builder: (context, state) {
        final result = state.exams;

        if (result.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (result.errorMessage != null) {
          return _MessageView(
            message: result.errorMessage!,
            onRetry: () => context.read<GetAllExamsOnSubjectCubit>().addEvent(
              GetAllExamsOnSubjectEvent(subjectId),
            ),
          );
        }

        final exams = result.data ?? [];
        if (exams.isEmpty) {
          return const _MessageView(message: AppConstants.noExamsOnSubject);
        }

        return ListView.separated(
          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
          itemCount: exams.length,
          separatorBuilder: (_, _) => SizedBox(height: 16.h),
          itemBuilder: (_, index) {
            final exam = exams[index];
            return ExamCard(
              title: exam.title,
              questionsCount: exam.numberOfQuestions,
              durationInMinutes: exam.duration,
              onTap: () => context.push(
                AppConstants.examDetails,
                extra: ExamDetailsArgs(
                  subjectTitle: subjectTitle,
                  examTitle: exam.title,
                  questionsCount: exam.numberOfQuestions,
                  durationInMinutes: exam.duration,
                  examId: exam.examId
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class _MessageView extends StatelessWidget {
  const _MessageView({required this.message, this.onRetry});

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextStyles.regular16Grey,
            ),
            if (onRetry != null) ...[
              SizedBox(height: 16.h),
              TextButton(
                onPressed: onRetry,
                child: const Text(AppConstants.retry),
              ),
            ],
          ],
        ),
      ),
    );
  }
}