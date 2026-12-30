import 'package:exam_app/features/exams/domain/entities/answer_entity.dart';

class AnswerLocalModel {
  final String key;

  final String answer;

  AnswerLocalModel({required this.key, required this.answer});

  factory AnswerLocalModel.fromEntity(AnswerEntity entity) =>
      AnswerLocalModel(key: entity.key ?? '', answer: entity.answer ?? '');

  AnswerEntity toDomain() => AnswerEntity(key: key, answer: answer);
}
