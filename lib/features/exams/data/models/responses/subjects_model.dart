import 'package:exam_app/features/exams/domain/entities/subject_entity.dart';
import 'package:json_annotation/json_annotation.dart';
part 'subjects_model.g.dart';
@JsonSerializable()
class GetAllSubjectsModel {
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "metadata")
  Metadata? metadata;
  @JsonKey(name: "subjects")
  List<Subject>? subjects;

  GetAllSubjectsModel({
    this.message,
    this.metadata,
    this.subjects,
  });

  factory GetAllSubjectsModel.fromJson(Map<String, dynamic> json) => _$GetAllSubjectsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllSubjectsModelToJson(this);
}

@JsonSerializable()
class Metadata {
  @JsonKey(name: "currentPage")
  int? currentPage;
  @JsonKey(name: "numberOfPages")
  int? numberOfPages;
  @JsonKey(name: "limit")
  int? limit;

  Metadata({
    this.currentPage,
    this.numberOfPages,
    this.limit,
  });

  factory Metadata.fromJson(Map<String, dynamic> json) => _$MetadataFromJson(json);

  Map<String, dynamic> toJson() => _$MetadataToJson(this);
}

@JsonSerializable()
class Subject {
  @JsonKey(name: "_id")
  String? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "icon")
  String? icon;
  @JsonKey(name: "createdAt")
  DateTime? createdAt;

  Subject({
    this.id,
    this.name,
    this.icon,
    this.createdAt,
  });

  factory Subject.fromJson(Map<String, dynamic> json) => _$SubjectFromJson(json);

  Map<String, dynamic> toJson() => _$SubjectToJson(this);
  
  
  SubjectsEntity toEntity(){
    return SubjectsEntity(name!, icon! , id!);
  }
}
