// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_result_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuestionResultModel _$QuestionResultModelFromJson(Map<String, dynamic> json) =>
    QuestionResultModel(
      id: json['id'] as String,
      question: json['question'] as String,
      isMultiple: json['isMultiple'] as bool,
      answers: (json['answers'] as List<dynamic>)
          .map((e) => AnswerModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      correctKeys: (json['correctKeys'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      selectedKeys: (json['selectedKeys'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$QuestionResultModelToJson(
  QuestionResultModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'question': instance.question,
  'isMultiple': instance.isMultiple,
  'answers': instance.answers.map((e) => e.toJson()).toList(),
  'correctKeys': instance.correctKeys,
  'selectedKeys': instance.selectedKeys,
};
