import 'package:equatable/equatable.dart';

class ExamHistoryEntity extends Equatable {
  final String examId;
  final String examTitle;
  final String subjectTitle;
  final DateTime completedAt;
  final int questionsCount;
  final int correct;
  final int wrong;
  final int durationMinutes;
  final int elapsedSeconds;

  const ExamHistoryEntity({
    required this.examId,
    required this.examTitle,
    required this.subjectTitle,
    required this.completedAt,
    required this.questionsCount,
    required this.correct,
    required this.wrong,
    this.durationMinutes = 0,
    this.elapsedSeconds = 0,
  });

  int get percentage {
    final total = correct + wrong;
    return total == 0 ? 0 : (correct * 100 / total).round();
  }

  @override
  List<Object?> get props => [
    examId,
    examTitle,
    subjectTitle,
    completedAt,
    questionsCount,
    correct,
    wrong,
    durationMinutes,
    elapsedSeconds,
  ];
}
