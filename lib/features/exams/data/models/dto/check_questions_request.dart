import 'package:json_annotation/json_annotation.dart';

part 'check_questions_request.g.dart';

@JsonSerializable(explicitToJson: true)
class CheckQuestionsRequest {
  final List<CheckAnswerRequest> answers;
  final int time;

  CheckQuestionsRequest({required this.answers, required this.time});

  factory CheckQuestionsRequest.fromJson(Map<String, dynamic> json) =>
      _$CheckQuestionsRequestFromJson(json);
  Map<String, dynamic> toJson() => _$CheckQuestionsRequestToJson(this);
}

@JsonSerializable()
class CheckAnswerRequest {
  final String questionId;
  final String correct;
  CheckAnswerRequest({required this.questionId, required this.correct});

  factory CheckAnswerRequest.fromJson(Map<String, dynamic> json) =>
      _$CheckAnswerRequestFromJson(json);
  Map<String, dynamic> toJson() => _$CheckAnswerRequestToJson(this);
}
