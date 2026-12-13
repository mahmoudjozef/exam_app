import 'package:exam_app/core/constants/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constants/app_constants.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';

class ExamDetailsHeader extends StatelessWidget {
  const ExamDetailsHeader({
    super.key,
    required this.subjectTitle,
    required this.examTitle,
    required this.questionsCount,
    required this.durationInMinutes,
  });

  final String subjectTitle;
  final String examTitle;
  final int questionsCount;
  final int durationInMinutes;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Image.asset(AppAssets.examIcon, width: 40.w, height: 40.h),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(subjectTitle, style: AppTextStyles.semiBold20Black),
            ),
            Text(
              '$durationInMinutes ${AppConstants.minutesLabel}',
              style: AppTextStyles.medium14Gray.copyWith(
                color: AppColors.primaryColor,
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        IntrinsicHeight(
          child: Row(
            children: [
              Text(examTitle, style: AppTextStyles.medium18Black),
              SizedBox(width: 10.w),
              VerticalDivider(
                width: 1,
                thickness: 1,
                color: AppColors.primaryColor.withValues(alpha: 0.5),
              ),
              SizedBox(width: 10.w),
              Text(
                '$questionsCount ${AppConstants.questionLabel}',
                style: AppTextStyles.regular16Grey,
              ),
            ],
          ),
        ),
      ],
    );
  }
}