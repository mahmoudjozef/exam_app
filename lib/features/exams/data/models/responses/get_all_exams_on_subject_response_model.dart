import 'package:exam_app/features/exams/domain/entities/exam_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_all_exams_on_subject_response_model.g.dart';

@JsonSerializable()
class GetAllExamsOnSubjectResponseModel {
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "metadata")
  Metadata? metadata;
  @JsonKey(name: "exams")
  List<Exam>? exams;

  GetAllExamsOnSubjectResponseModel({this.message, this.metadata, this.exams});

  factory GetAllExamsOnSubjectResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$GetAllExamsOnSubjectResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetAllExamsOnSubjectResponseModelToJson(this);
}

@JsonSerializable()
class Exam {
  @JsonKey(name: "_id")
  String? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "duration")
  int? duration;
  @JsonKey(name: "subject")
  String? subject;
  @JsonKey(name: "numberOfQuestions")
  int? numberOfQuestions;
  @JsonKey(name: "active")
  bool? active;
  @JsonKey(name: "createdAt")
  DateTime? createdAt;

  Exam({
    this.id,
    this.title,
    this.duration,
    this.subject,
    this.numberOfQuestions,
    this.active,
    this.createdAt,
  });

  ExamEntity toEntity() {
    return ExamEntity(
      title: title!,
      duration: duration!,
      numberOfQuestions: numberOfQuestions!,
      examId: id!,
    );
  }

  factory Exam.fromJson(Map<String, dynamic> json) => _$ExamFromJson(json);

  Map<String, dynamic> toJson() => _$ExamToJson(this);
}

@JsonSerializable()
class Metadata {
  @JsonKey(name: "currentPage")
  int? currentPage;
  @JsonKey(name: "numberOfPages")
  int? numberOfPages;
  @JsonKey(name: "limit")
  int? limit;

  Metadata({this.currentPage, this.numberOfPages, this.limit});

  factory Metadata.fromJson(Map<String, dynamic> json) =>
      _$MetadataFromJson(json);

  Map<String, dynamic> toJson() => _$MetadataToJson(this);
}
