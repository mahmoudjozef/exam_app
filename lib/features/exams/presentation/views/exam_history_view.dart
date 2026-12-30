import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/config/di/di.dart';
import 'package:exam_app/core/animate/app_animations.dart';
import 'package:exam_app/core/constants/app_assets.dart';
import 'package:exam_app/core/constants/app_constants.dart';
import 'package:exam_app/core/theme/app_text_styles.dart';
import 'package:exam_app/features/exams/domain/entities/exam_history_entity.dart';
import 'package:exam_app/features/exams/domain/usecases/get_exam_history_usecase.dart';
import 'package:exam_app/features/exams/presentation/cubit/exam_history/exam_history_cubit.dart';
import 'package:exam_app/features/exams/presentation/widgets/subject_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ExamHistoryView extends StatelessWidget {
  const ExamHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ExamHistoryCubit(getIt<GetExamHistoryUseCase>())..load(),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 20.h),
              child: Text('Results', style: AppTextStyles.medium18Black),
            ),
            Expanded(
              child:
                  BlocBuilder<
                    ExamHistoryCubit,
                    BaseState<List<ExamHistoryEntity>>
                  >(
                    builder: (context, state) {
                      if (state.isLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (state.errorMessage != null) {
                        return Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                state.errorMessage!,
                                textAlign: TextAlign.center,
                              ),
                              TextButton(
                                onPressed: context
                                    .read<ExamHistoryCubit>()
                                    .load,
                                child: const Text(AppConstants.retry),
                              ),
                            ],
                          ),
                        );
                      }
                      final results = state.data ?? [];
                      if (results.isEmpty) {
                        return const Center(
                          child: Text(AppConstants.noResultsMessage),
                        );
                      }
                      final groups = <String, List<ExamHistoryEntity>>{};
                      for (final result in results) {
                        (groups[result.subjectTitle] ??= []).add(result);
                      }
                      var index = 0;
                      return ListView(
                        padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
                        children: [
                          for (final group in groups.entries) ...[
                            Padding(
                              padding: EdgeInsets.only(top: 12.h, bottom: 16.h),
                              child: Text(
                                group.key,
                                style: AppTextStyles.medium18Black,
                              ),
                            ),
                            for (final result in group.value)
                              Padding(
                                padding: EdgeInsets.only(bottom: 16.h),
                                child: AppAnimations.animateItem(
                                  _ResultCard(result: result),
                                  index++,
                                ),
                              ),
                          ],
                        ],
                      );
                    },
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({required this.result});
  final ExamHistoryEntity result;

  @override
  Widget build(BuildContext context) {
    final minutes = result.elapsedSeconds ~/ 60;
    final seconds = result.elapsedSeconds % 60;
    final elapsed = minutes == 0 ? '$seconds sec.' : '$minutes min.';
    return SubjectCard(
      padding: EdgeInsets.all(12.r),
      onTap: () => context.push(AppConstants.answersPath, extra: result.examId),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(AppAssets.examIcon, width: 52.w, height: 52.w),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        result.examTitle,
                        style: AppTextStyles.medium18Black,
                      ),
                    ),
                    SizedBox(width: 6.w),
                    if (result.durationMinutes > 0)
                      Text(
                        '${result.durationMinutes} Minutes',
                        style: AppTextStyles.regular16Grey,
                      ),
                  ],
                ),
                SizedBox(height: 4.h),
                Text(
                  '${result.questionsCount} Question',
                  style: AppTextStyles.regular16Grey,
                ),
                SizedBox(height: 10.h),
                Text(
                  '${result.correct} corrected answers in $elapsed',
                  style: AppTextStyles.medium16Primary,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
