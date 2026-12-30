import 'package:exam_app/core/theme/app_colors.dart';
import 'package:exam_app/core/theme/app_text_styles.dart';
import 'package:exam_app/features/exams/domain/entities/question_entity.dart';
import 'package:exam_app/features/exams/domain/entities/question_result_entity.dart';
import 'package:exam_app/features/exams/presentation/widgets/answer_result_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuestionResultCard extends StatelessWidget {
  const QuestionResultCard({super.key, required this.result});

  final QuestionResultEntity result;

  @override
  Widget build(BuildContext context) {
    final question = result.question;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 20.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.blackColor.withValues(alpha: 0.16),
            blurRadius: 8.r,
          ),
        ],
      ),
      child: Column(
        spacing: 20.h,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            question.question,
            style: AppTextStyles.medium18Black.copyWith(height: 1.3),
          ),
          for (final answer in question.answers)
            AnswerResultTile(
              text: answer.answer ?? '',
              status: result.statusOf(answer.key ?? ''),
              isSelected: result.selectedKeys.contains(answer.key),
              isMultiple: question.type == QuestionType.multipleChoice,
            ),
        ],
      ),
    );
  }
}