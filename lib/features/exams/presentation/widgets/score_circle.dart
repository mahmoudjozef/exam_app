import 'package:exam_app/core/constants/app_constants.dart';
import 'package:exam_app/core/theme/app_colors.dart';
import 'package:exam_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ScoreCircle extends StatelessWidget {
  const ScoreCircle({super.key, required this.percentage});

  final int percentage;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 24,
      children: [
        Text(AppConstants.yourScoure, style: AppTextStyles.medium18Black),
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 132.w,
              height: 132.w,
              child: CircularProgressIndicator(
                constraints: BoxConstraints(),
                value: percentage / 100,
                strokeWidth: 10,
                strokeCap: StrokeCap.round,
                backgroundColor: Colors.red,
                color: AppColors.primaryColor,
              ),
            ),
            Text('$percentage%', style: TextStyle(fontSize: 24.sp)),
          ],
        ),
      ],
    );
  }
}
