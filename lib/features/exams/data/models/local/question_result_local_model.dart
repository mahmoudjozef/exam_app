import 'package:exam_app/features/exams/data/models/local/answer_local_model.dart';
import 'package:exam_app/features/exams/domain/entities/question_entity.dart';
import 'package:exam_app/features/exams/domain/entities/question_result_entity.dart';

class QuestionResultLocalModel {
  final String id;

  final String question;

  final bool isMultiple;

  final List<AnswerLocalModel> answers;

  final List<String> correctKeys;

  final List<String> selectedKeys;

  QuestionResultLocalModel({
    required this.id,
    required this.question,
    required this.isMultiple,
    required this.answers,
    required this.correctKeys,
    required this.selectedKeys,
  });

  factory QuestionResultLocalModel.fromEntity(QuestionResultEntity entity) =>
      QuestionResultLocalModel(
        id: entity.question.id,
        question: entity.question.question,
        isMultiple: entity.question.type == QuestionType.multipleChoice,
        answers: entity.question.answers
            .map(AnswerLocalModel.fromEntity)
            .toList(),
        correctKeys: entity.question.correctKeys.toList(),
        selectedKeys: entity.selectedKeys.toList(),
      );

  QuestionResultEntity toDomain() => QuestionResultEntity(
    question: QuestionEntity(
      id: id,
      question: question,
      type: isMultiple
          ? QuestionType.multipleChoice
          : QuestionType.singleChoice,
      answers: answers.map((a) => a.toDomain()).toList(),
      correctKeys: correctKeys.toSet(),
    ),
    selectedKeys: selectedKeys.toSet(),
  );
}
