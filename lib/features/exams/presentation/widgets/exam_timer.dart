import 'package:exam_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class ExamTimer extends StatelessWidget {
  const ExamTimer({
    super.key,
    required this.remainingSeconds,
    required this.totalSeconds,
  });

  final int remainingSeconds;
  final int totalSeconds;

  @override
  Widget build(BuildContext context) {
    final minutes = (remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (remainingSeconds % 60).toString().padLeft(2, '0');

    final progress = totalSeconds == 0
        ? 0.0
        : (remainingSeconds / totalSeconds).clamp(0.0, 1.0);

    final color = Color.lerp(Colors.red, Colors.green, progress)!;

    return Text(
      '$minutes:$seconds',
      style: AppTextStyles.medium14Gray.copyWith(color: color),
    );
  }
}