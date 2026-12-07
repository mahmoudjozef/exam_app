import 'package:exam_app/core/constants/app_constants.dart';
import 'package:exam_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BackAndNextButton extends StatelessWidget {
  const BackAndNextButton({
    super.key,
    this.onBackPressed,
    this.onNextPressed,
    this.isFirstQuestion = false,
    this.isLastQuestion = false,
  });
  final void Function()? onBackPressed;
  final void Function()? onNextPressed;
  final bool isFirstQuestion;
  final bool isLastQuestion;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 163.w,
          height: 48.h,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.grayColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),

            onPressed: isFirstQuestion ? null : onBackPressed,
            child: Text(AppConstants.backButton),
          ),
        ),
        SizedBox(width: 16.w),
        SizedBox(
          width: 163.w,
          height: 48.h,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.transparentColor,
              foregroundColor: AppColors.primaryColor,
              elevation: 0,
              side: const BorderSide(color: AppColors.primaryColor, width: 1.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: onNextPressed,
            child: Text(
              isLastQuestion
                  ? AppConstants.submitButton
                  : AppConstants.nextButton,
            ),
          ),
        ),
      ],
    );
  }
}
