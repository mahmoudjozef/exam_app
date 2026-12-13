import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constants/app_constants.dart';
import '../../../../../core/theme/app_text_styles.dart';

class InstructionsList extends StatelessWidget {
  const InstructionsList({super.key});

  // Static data (UI only)
  static const _instructions = [
    AppConstants.instructionsPlaceholder,
    AppConstants.instructionsPlaceholder,
    AppConstants.instructionsPlaceholder,
    AppConstants.instructionsPlaceholder,
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppConstants.instructionsTitle, style: AppTextStyles.medium18Black),
        SizedBox(height: 16.h),
        for (final text in _instructions)
          Padding(
            padding: EdgeInsets.only(bottom: 8.h),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 8.w, right: 12.w, top: 4.h),
                  child: Text('•', style: AppTextStyles.regular16Grey),
                ),
                Expanded(
                  child: Text(
                    text,
                    style: AppTextStyles.regular16Grey.copyWith(height: 1.5),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}