import 'package:exam_app/features/exams/presentation/cubit/get_all_subjects/get_all_subjects_cubit.dart';
import 'package:exam_app/features/exams/presentation/cubit/get_all_subjects/get_all_subjects_events.dart';
import 'package:exam_app/features/exams/presentation/cubit/get_all_subjects/get_all_subjects_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constants/app_constants.dart';
import '../../../../../core/theme/app_text_styles.dart';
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
            onRetry: () =>
                context.read<GetAllSubjectsCubit>().addEvent(GetAllSubjectsEvent()),
          );
        }

        final subjects = state.filteredExams;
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
          itemBuilder: (_, index) => SubjectCard(
            title: subjects[index].title,
            imagePath: subjects[index].image,
          ),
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
