import 'package:exam_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:timer_count_down/timer_count_down.dart';

class ExamTimer extends StatelessWidget {
  const ExamTimer({
    super.key,
    required this.onFinished,
    required this.totalSeconds,
  });

  final VoidCallback onFinished;
  final int totalSeconds;

  @override
  Widget build(BuildContext context) {
    return Countdown(
      seconds: totalSeconds,
      interval: const Duration(seconds: 1),
      onFinished: onFinished,
      build: (context, time) {
        final remaining = time.toInt();
        final minutes = (remaining ~/ 60).toString().padLeft(2, '0');
        final seconds = (remaining % 60).toString().padLeft(2, '0');

        final color = Color.lerp(
          Colors.red,
          Colors.green,
          remaining / totalSeconds,
        )!;

        return Text(
          '$minutes:$seconds',
          style: AppTextStyles.medium14Gray.copyWith(color: color),
        );
      },
    );
  }
}
