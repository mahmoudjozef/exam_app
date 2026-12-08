// data/models/responses/questions_response.dart
import 'package:exam_app/features/exams/data/models/dto/question_model.dart';
import 'package:exam_app/features/exams/domain/entities/question_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'questions_response.g.dart';

@JsonSerializable(explicitToJson: true)
class QuestionsResponse {
  final String? message;
  final List<QuestionModel>? questions;

  QuestionsResponse({this.message, this.questions});

  factory QuestionsResponse.fromJson(Map<String, dynamic> json) =>
      _$QuestionsResponseFromJson(json);
  Map<String, dynamic> toJson() => _$QuestionsResponseToJson(this);

  List<QuestionEntity> toDomain() => (questions ?? [])
      .where((q) => q.subject != null)
      .map((q) => q.toDomain())
      .toList();
}
