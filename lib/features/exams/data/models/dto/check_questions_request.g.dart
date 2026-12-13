// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'check_questions_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CheckQuestionsRequest _$CheckQuestionsRequestFromJson(
  Map<String, dynamic> json,
) => CheckQuestionsRequest(
  answers: (json['answers'] as List<dynamic>)
      .map((e) => CheckAnswerRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
  time: (json['time'] as num).toInt(),
);

Map<String, dynamic> _$CheckQuestionsRequestToJson(
  CheckQuestionsRequest instance,
) => <String, dynamic>{
  'answers': instance.answers.map((e) => e.toJson()).toList(),
  'time': instance.time,
};

CheckAnswerRequest _$CheckAnswerRequestFromJson(Map<String, dynamic> json) =>
    CheckAnswerRequest(
      questionId: json['questionId'] as String,
      correct: json['correct'] as String,
    );

Map<String, dynamic> _$CheckAnswerRequestToJson(CheckAnswerRequest instance) =>
    <String, dynamic>{
      'questionId': instance.questionId,
      'correct': instance.correct,
    };
