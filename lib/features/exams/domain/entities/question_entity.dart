import 'package:equatable/equatable.dart';
import 'package:exam_app/features/exams/domain/entities/answer_entity.dart';

enum QuestionType { singleChoice, multipleChoice }

class QuestionEntity extends Equatable {
  final String id;
  final String question;
  final QuestionType type;
  final List<AnswerEntity> answers;
  final int examDuration;
  final Set<String> correctKeys;

  const QuestionEntity({
    required this.id,
    required this.question,
    required this.type,
    required this.answers,
    this.examDuration = 10,
    this.correctKeys = const {},
  });

  @override
  List<Object?> get props =>
      [id, question, type, answers, examDuration, correctKeys];
}