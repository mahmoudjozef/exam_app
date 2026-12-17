// data/models/dto/question_model.dart
import 'package:exam_app/features/exams/domain/entities/question_entity.dart';
import 'package:json_annotation/json_annotation.dart';
import 'answer_model.dart';
import 'exam_model.dart';
import 'subject_model.dart';
part 'question_model.g.dart';

Set<String> parseKeys(String? value) =>
    value?.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toSet() ??
        {};

@JsonSerializable(explicitToJson: true)
class QuestionModel {
  @JsonKey(name: '_id')
  final String? id;
  final String? question;
  final List<AnswerModel>? answers;
  final String? type;
  final String? correct;
  final SubjectModel? subject;
  final ExamModel? exam;
  final String? createdAt;

  QuestionModel({
    this.id,
    this.question,
    this.answers,
    this.type,
    this.correct,
    this.subject,
    this.exam,
    this.createdAt,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) =>
      _$QuestionModelFromJson(json);
  Map<String, dynamic> toJson() => _$QuestionModelToJson(this);

  QuestionEntity toDomain() => QuestionEntity(
    id: id ?? '',
    question: question ?? '',
    type: type == 'multiple_choice'
        ? QuestionType.multipleChoice
        : QuestionType.singleChoice,
    answers: (answers ?? []).map((a) => a.toDomain()).toList(),
    examDuration: exam?.duration ?? 10,
    correctKeys: parseKeys(correct),
  );
}