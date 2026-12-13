import 'package:exam_app/core/theme/app_colors.dart';
import 'package:exam_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ExamAnswer extends StatelessWidget {
  const ExamAnswer({
    super.key,
    required this.textAnswer,
    required this.isSelected,
    required this.isMultiple,
    required this.onTap,
  });

  final String textAnswer;
  final bool isSelected;
  final bool isMultiple;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final icon = isMultiple
        ? (isSelected ? Icons.check_box : Icons.check_box_outline_blank)
        : (isSelected
              ? Icons.radio_button_checked
              : Icons.radio_button_unchecked);

    return InkWell(
      onTap: onTap,
      child: Container(
        padding:  EdgeInsets.symmetric(horizontal: 8.w, vertical: 12.h),
        width: double.infinity,
        height: 50.h,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.lightBlue : AppColors.offWhite,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.4),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.primaryColor : AppColors.blackColor,
            ),
             SizedBox(width: 16.w),
            Expanded(
              child: Text(textAnswer, style: AppTextStyles.regular13Black),
            ),
          ],
        ),
      ),
    );
  }
}
