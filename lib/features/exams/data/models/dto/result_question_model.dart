import 'package:json_annotation/json_annotation.dart';

part 'result_question_model.g.dart';

@JsonSerializable()
class ResultQuestionModel {
  @JsonKey(name: 'QID')
  final String? id;
  @JsonKey(name: 'Question')
  final String? question;
  final String? correctAnswer;
  final String? inCorrectAnswer;
  final Map<String, dynamic>? answers;

  ResultQuestionModel({
    this.id,
    this.question,
    this.correctAnswer,
    this.inCorrectAnswer,
    this.answers,
  });

  factory ResultQuestionModel.fromJson(Map<String, dynamic> json) =>
      _$ResultQuestionModelFromJson(json);
  Map<String, dynamic> toJson() => _$ResultQuestionModelToJson(this);
}