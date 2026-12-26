import 'package:exam_app/core/constants/app_constants.dart';
import 'package:exam_app/features/exams/data/models/local/answer_local_model.dart';
import 'package:exam_app/features/exams/domain/entities/question_entity.dart';
import 'package:exam_app/features/exams/domain/entities/question_result_entity.dart';
import 'package:hive_ce/hive.dart';

part 'question_result_local_model.g.dart';

@HiveType(typeId: AppConstants.questionResultModelTypeId)
class QuestionResultLocalModel {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String question;
  @HiveField(2)
  final bool isMultiple;
  @HiveField(3)
  final List<AnswerLocalModel> answers;
  @HiveField(4)
  final List<String> correctKeys;
  @HiveField(5)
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
        answers:
        entity.question.answers.map(AnswerLocalModel.fromEntity).toList(),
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