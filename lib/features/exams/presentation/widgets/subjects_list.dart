import 'package:exam_app/core/constants/app_assets.dart';
import 'package:exam_app/features/exams/presentation/cubit/get_all_subjects/get_all_subjects_cubit.dart';
import 'package:exam_app/features/exams/presentation/cubit/get_all_subjects/get_all_subjects_events.dart';
import 'package:exam_app/features/exams/presentation/cubit/get_all_subjects/get_all_subjects_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/constants/app_constants.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../views/subject_exam_args.dart';
import 'subject_card.dart';

class SubjectsList extends StatelessWidget {
  const SubjectsList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetAllSubjectsCubit, GetAllSubjectsState>(
      buildWhen: (previous, current) =>
          previous.getAllExamsState != current.getAllExamsState ||
          previous.query != current.query,
      builder: (context, state) {
        final result = state.getAllExamsState;

        if (result.isLoading) {
          return Padding(
            padding: EdgeInsets.only(top: 48.h),
            child: const Center(child: CircularProgressIndicator()),
          );
        }

        if (result.errorMessage != null) {
          return _ErrorView(
            message: result.errorMessage!,
            onRetry: () => context.read<GetAllSubjectsCubit>().addEvent(
              GetAllSubjectsEvent(),
            ),
          );
        }

        final subjects = state.filteredSubjects;
        if (subjects.isEmpty) {
          return Padding(
            padding: EdgeInsets.only(top: 48.h),
            child: Center(
              child: Text(
                state.query.isEmpty
                    ? AppConstants.noExamsFound
                    : AppConstants.noSearchResults,
                style: AppTextStyles.regular16Grey,
              ),
            ),
          );
        }
        return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: subjects.length,
          separatorBuilder: (_, _) => SizedBox(height: 16.h),
          itemBuilder: (_, index) {
            final subject = subjects[index];
            return SubjectCard(
                  onTap: () => context.push(
                    AppConstants.subjectExams,
                    extra: SubjectExamsArgs(
                      title: subject.title,
                      subjectId: subject.id,
                    ),
                  ),
                  child: SizedBox(
                    height: 80.h,
                    child: Row(
                      children: [
                        Image.network(
                          subject.image ?? AppAssets.subjectExamImage,
                          width: 48.w,
                          height: 48.h,
                        ),
                        // Icon(Icons.menu_book_rounded, size: 40.sp),
                        SizedBox(width: 16.w),
                        Expanded(
                          child: Text(
                            subject.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.regular16Black,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .animate(delay: (index.clamp(0, 7) * 70).ms)
                .fadeIn(duration: 320.ms, curve: Curves.easeOut)
                .slideY(
                  begin: 0.35,
                  end: 0,
                  duration: 320.ms,
                  curve: Curves.easeOutCubic,
                );
          },
        );
      },
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 48.h),
      child: Center(
        child: Column(
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextStyles.regular16Grey,
            ),
            SizedBox(height: 16.h),
            TextButton(
              onPressed: onRetry,
              child: const Text(AppConstants.retry),
            ),
          ],
        ),
      ),
    );
  }
}
