import 'package:equatable/equatable.dart';
import 'package:exam_app/features/exams/domain/entities/question_entity.dart';

enum AnswerStatus { correct, wrong, neutral }

class QuestionResultEntity extends Equatable {
  final QuestionEntity question;
  final Set<String> selectedKeys;

  const QuestionResultEntity({
    required this.question,
    required this.selectedKeys,
  });

  bool get isAnswered => selectedKeys.isNotEmpty;

  bool get isCorrect =>
      selectedKeys.length == question.correctKeys.length &&
          selectedKeys.containsAll(question.correctKeys);

  AnswerStatus statusOf(String key) {
    if (question.correctKeys.contains(key)) return AnswerStatus.correct;
    if (selectedKeys.contains(key)) return AnswerStatus.wrong;
    return AnswerStatus.neutral;
  }

  @override
  List<Object?> get props => [question, selectedKeys];
}