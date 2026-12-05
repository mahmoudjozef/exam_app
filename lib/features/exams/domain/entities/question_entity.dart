import 'package:exam_app/features/exams/domain/entities/answer_entity.dart';

enum QuestionType { singleChoice, multipleChoice }

class QuestionEntity {
  final String id;
  final String question;
  final QuestionType type;
  final List<AnswerEntity> answers;
  final int examDuration;

  QuestionEntity({
    required this.id,
    required this.question,
    required this.type,
    required this.answers,
    this.examDuration=10
  });
}
