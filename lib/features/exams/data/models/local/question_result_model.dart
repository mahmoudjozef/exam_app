import 'package:exam_app/features/exams/data/models/dto/answer_model.dart';
import 'package:exam_app/features/exams/domain/entities/question_entity.dart';
import 'package:exam_app/features/exams/domain/entities/question_result_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'question_result_model.g.dart';

@JsonSerializable(explicitToJson: true)
class QuestionResultModel {
  final String id;
  final String question;
  final bool isMultiple;
  final List<AnswerModel> answers;
  final List<String> correctKeys;
  final List<String> selectedKeys;

  QuestionResultModel({
    required this.id,
    required this.question,
    required this.isMultiple,
    required this.answers,
    required this.correctKeys,
    required this.selectedKeys,
  });

  factory QuestionResultModel.fromEntity(QuestionResultEntity entity) =>
      QuestionResultModel(
        id: entity.question.id,
        question: entity.question.question,
        isMultiple: entity.question.type == QuestionType.multipleChoice,
        answers: entity.question.answers
            .map((a) => AnswerModel(key: a.key, answer: a.answer))
            .toList(),
        correctKeys: entity.question.correctKeys.toList(),
        selectedKeys: entity.selectedKeys.toList(),
      );

  factory QuestionResultModel.fromJson(Map<String, dynamic> json) =>
      _$QuestionResultModelFromJson(json);
  Map<String, dynamic> toJson() => _$QuestionResultModelToJson(this);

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