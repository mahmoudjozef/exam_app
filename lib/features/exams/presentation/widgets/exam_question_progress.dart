import 'package:exam_app/core/theme/app_colors.dart';
import 'package:exam_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ExamQuestionProgress extends StatelessWidget {
  const ExamQuestionProgress({
    super.key,
    required this.currentIndex, 
    required this.totalQuestions, 
  });

  final int currentIndex;
  final int totalQuestions;

  @override
  Widget build(BuildContext context) {
    final double progressValue = totalQuestions > 0
        ? ((currentIndex + 1) / totalQuestions).clamp(0.0, 1.0)
        : 0.0;

    return Column(
      children: [
        Text(
          'Question ${currentIndex + 1} of $totalQuestions',
          style: AppTextStyles.medium14Gray,
        ),
         SizedBox(height: 8.h),
        LinearProgressIndicator(
          value: progressValue,
          backgroundColor: AppColors.lightGray,
          color: AppColors.primaryColor,
        ),
      ],
    );
  }
}