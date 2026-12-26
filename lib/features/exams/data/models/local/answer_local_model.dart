import 'package:exam_app/core/constants/app_constants.dart';
import 'package:exam_app/features/exams/domain/entities/answer_entity.dart';
import 'package:hive_ce/hive.dart';

part 'answer_local_model.g.dart';

@HiveType(typeId: AppConstants.answerLocalModelTypeId)
class AnswerLocalModel {
  @HiveField(0)
  final String key;
  @HiveField(1)
  final String answer;

  AnswerLocalModel({required this.key, required this.answer});

  factory AnswerLocalModel.fromEntity(AnswerEntity entity) =>
      AnswerLocalModel(key: entity.key ?? '', answer: entity.answer ?? '');

  AnswerEntity toDomain() => AnswerEntity(key: key, answer: answer);
}