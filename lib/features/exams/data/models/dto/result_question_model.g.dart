// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'result_question_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResultQuestionModel _$ResultQuestionModelFromJson(Map<String, dynamic> json) =>
    ResultQuestionModel(
      id: json['QID'] as String?,
      question: json['Question'] as String?,
      correctAnswer: json['correctAnswer'] as String?,
      inCorrectAnswer: json['inCorrectAnswer'] as String?,
      answers: json['answers'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$ResultQuestionModelToJson(
  ResultQuestionModel instance,
) => <String, dynamic>{
  'QID': instance.id,
  'Question': instance.question,
  'correctAnswer': instance.correctAnswer,
  'inCorrectAnswer': instance.inCorrectAnswer,
  'answers': instance.answers,
};
