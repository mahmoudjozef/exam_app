import 'package:exam_app/core/theme/app_text_styles.dart';
import 'package:exam_app/features/exams/domain/entities/question_entity.dart';
import 'package:exam_app/features/exams/presentation/widgets/exam_answer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ExamQuestionContent extends StatelessWidget {
  const ExamQuestionContent({
    super.key,
    required this.onAnswerTap,
    required this.controller,
    required this.onPageChanged,
    required this.itemCount,
    required this.questions,
    required this.selectedAnswers,
  });
  final void Function(int questionIndex, int answerIndex) onAnswerTap;
  final int itemCount;
  final PageController? controller;
  final ValueChanged<int>? onPageChanged;
  final List<QuestionEntity> questions;
  final Map<String, List<String>> selectedAnswers;
  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      physics: const NeverScrollableScrollPhysics(),
      controller: controller,
      itemCount: itemCount,
      onPageChanged: onPageChanged,
      itemBuilder: (context, index) {
        final question = questions[index];
        final answers = question.answers.take(4).toList();
        final isMultiple = question.type == QuestionType.multipleChoice;
        final selectedAnswerId = selectedAnswers[question.id] ?? [];
        return Column(
          children: [
            Text(question.question, style: AppTextStyles.medium18Black),
            SizedBox(height: 24.h),

            for (
              int answerIndex = 0;
              answerIndex < answers.length;
              answerIndex++
            )
              Padding(
                padding:  EdgeInsets.only(bottom: 12.h),
                child: ExamAnswer(
                  onTap: () => onAnswerTap(index, answerIndex),
                  isMultiple: isMultiple,
                  textAnswer: answers[answerIndex].answer ?? '',
                  isSelected:
                      answers[answerIndex].key != null &&
                      selectedAnswerId.contains(answers[answerIndex].key),
                ),
              ),
          ],
        );
      },
    );
  }
}
