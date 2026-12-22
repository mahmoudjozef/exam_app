import 'package:exam_app/core/theme/app_colors.dart';
import 'package:exam_app/features/exams/domain/entities/question_result_entity.dart';
import 'package:flutter/material.dart';

extension AnswerStatusStyle on AnswerStatus {
  Color get backgroundColor => switch (this) {
    AnswerStatus.correct => AppColors.successColor.withValues(alpha: 0.2),
    AnswerStatus.wrong => AppColors.errorColor.withValues(alpha: 0.2),
    AnswerStatus.neutral => AppColors.primaryColor.withValues(alpha: 0.06),
  };

  Color get borderColor => switch (this) {
    AnswerStatus.correct => AppColors.successColor,
    AnswerStatus.wrong => AppColors.errorColor,
    AnswerStatus.neutral => Colors.transparent,
  };

  Color iconColor({required bool isSelected, required bool isMultiple}) =>
      switch (this) {
        AnswerStatus.correct when isSelected || isMultiple =>
        AppColors.successColor,
        AnswerStatus.wrong => AppColors.errorColor,
        _ => AppColors.primaryColor,
      };
}