import 'package:exam_app/features/exams/presentation/widgets/subject_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constants/app_constants.dart';
import '../../../../../core/theme/app_text_styles.dart';

class ExamCard extends StatelessWidget {
  const ExamCard({
    super.key,
    required this.title,
    required this.questionsCount,
    required this.durationInMinutes,
    this.onTap,
  });

  final String title;
  final int questionsCount;
  final int durationInMinutes;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SubjectCard(
      onTap: onTap,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset('assets/images/exam.png', width: 48.w, height: 48.h),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.medium18Black),
                SizedBox(height: 10.h),
                Text(
                  '$questionsCount ${AppConstants.questionLabel}',
                  style: AppTextStyles.regular16Grey,
                ),
              ],
            ),
          ),
          SizedBox(width: 12.w),
          Text(
            '$durationInMinutes ${AppConstants.minutesLabel}',
            style: AppTextStyles.medium16Primary.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}