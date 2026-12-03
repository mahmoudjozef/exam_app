import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constants/app_constants.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../cubit/get_all_exams/get_all_exams_cubit.dart';
import '../cubit/get_all_exams/get_all_exams_events.dart';
import '../cubit/get_all_exams/get_all_exams_state.dart';
import 'subject_card.dart';

class SubjectsList extends StatelessWidget {
  const SubjectsList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetAllExamsCubit, GetAllExamsState>(
      buildWhen: (previous, current) =>
      previous.getAllExamsState != current.getAllExamsState,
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
            onRetry: () => context.read<GetAllExamsCubit>().anEvent(
              GetAllExamsEvent(),
            ),
          );
        }

        final exams = result.data ?? [];
        if (exams.isEmpty) {
          return Padding(
            padding: EdgeInsets.only(top: 48.h),
            child: Center(
              child: Text(
                AppConstants.noExamsFound,
                style: AppTextStyles.regular16Grey,
              ),
            ),
          );
        }

        return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: exams.length,
          separatorBuilder: (_, _) => SizedBox(height: 16.h),
          itemBuilder: (_, index) => SubjectCard(title: exams[index].title),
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
            TextButton(onPressed: onRetry, child: const Text(AppConstants.retry)),
          ],
        ),
      ),
    );
  }
}