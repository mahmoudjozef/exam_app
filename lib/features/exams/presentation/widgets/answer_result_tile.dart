import 'package:exam_app/core/theme/app_text_styles.dart';
import 'package:exam_app/features/exams/domain/entities/question_result_entity.dart';
import 'package:exam_app/features/exams/presentation/widgets/answer_status_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AnswerResultTile extends StatelessWidget {
  const AnswerResultTile({
    super.key,
    required this.text,
    required this.status,
    required this.isSelected,
    required this.isMultiple,
  });

  final String text;
  final AnswerStatus status;
  final bool isSelected;
  final bool isMultiple;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
      decoration: BoxDecoration(
        color: status.backgroundColor,
        border: Border.all(color: status.borderColor),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        spacing: 20.w,
        children: [
          Icon(
            isMultiple
                ? (isSelected ? Icons.check_box : Icons.check_box_outline_blank)
                : (isSelected
                ? Icons.radio_button_checked
                : Icons.radio_button_unchecked),
            color: status.iconColor(
              isSelected: isSelected,
              isMultiple: isMultiple,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: AppTextStyles.regular13Black.copyWith(
                fontSize: 14.sp,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}