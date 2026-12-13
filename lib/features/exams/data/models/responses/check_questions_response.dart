import 'package:exam_app/features/exams/data/models/dto/result_question_model.dart';
import 'package:exam_app/features/exams/domain/entities/exam_result_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'check_questions_response.g.dart';

@JsonSerializable(explicitToJson: true)
class CheckQuestionsResponse {
  final String? message;
  final int? correct;
  final int? wrong;
  final String? total;
  @JsonKey(name: 'WrongQuestions')
  final List<ResultQuestionModel>? wrongQuestions;
  final List<ResultQuestionModel>? correctQuestions;

  CheckQuestionsResponse({
    this.message,
    this.correct,
    this.wrong,
    this.total,
    this.wrongQuestions,
    this.correctQuestions,
  });

  factory CheckQuestionsResponse.fromJson(Map<String, dynamic> json) =>
      _$CheckQuestionsResponseFromJson(json);
  Map<String, dynamic> toJson() => _$CheckQuestionsResponseToJson(this);

  ExamResultEntity toDomain() =>
      ExamResultEntity(correct: correct ?? 0, wrong: wrong ?? 0);
}