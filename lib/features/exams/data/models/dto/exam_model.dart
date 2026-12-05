// data/models/dto/exam_model.dart
import 'package:json_annotation/json_annotation.dart';

part 'exam_model.g.dart';

@JsonSerializable()
class ExamModel {
  @JsonKey(name: '_id')
  final String? id;
  final String? title;
  final int? duration;
  final int? numberOfQuestions;
  final bool? active;
  final String? createdAt;

  ExamModel({
    this.id,
    this.title,
    this.duration,
    this.numberOfQuestions,
    this.active,
    this.createdAt,
  });

  factory ExamModel.fromJson(Map<String, dynamic> json) =>
      _$ExamModelFromJson(json);
  Map<String, dynamic> toJson() => _$ExamModelToJson(this);
}