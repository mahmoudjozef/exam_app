import 'package:exam_app/features/exams/domain/entities/exam_history_entity.dart';

class ExamHistoryLocalModel {
  final String examId;
  final String examTitle;
  final String subjectTitle;
  final DateTime completedAt;
  final int questionsCount;
  final int correct;
  final int wrong;
  final int durationMinutes;
  final int elapsedSeconds;

  const ExamHistoryLocalModel({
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

  factory ExamHistoryLocalModel.fromEntity(ExamHistoryEntity entity) =>
      ExamHistoryLocalModel(
        examId: entity.examId,
        examTitle: entity.examTitle,
        subjectTitle: entity.subjectTitle,
        completedAt: entity.completedAt,
        questionsCount: entity.questionsCount,
        correct: entity.correct,
        wrong: entity.wrong,
        durationMinutes: entity.durationMinutes,
        elapsedSeconds: entity.elapsedSeconds,
      );

  ExamHistoryEntity toDomain() => ExamHistoryEntity(
    examId: examId,
    examTitle: examTitle,
    subjectTitle: subjectTitle,
    completedAt: completedAt,
    questionsCount: questionsCount,
    correct: correct,
    wrong: wrong,
    durationMinutes: durationMinutes,
    elapsedSeconds: elapsedSeconds,
  );
}
