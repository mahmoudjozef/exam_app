import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/exams/data/datasources/remote/exam_remote_datasource.dart';
import 'package:exam_app/features/exams/data/models/dto/check_questions_request.dart';
import 'package:exam_app/features/exams/data/models/responses/check_questions_response.dart';
import 'package:exam_app/features/exams/data/models/responses/questions_response.dart';
import 'package:exam_app/features/exams/domain/entities/exam_result_entity.dart';
import 'package:exam_app/features/exams/domain/entities/question_entity.dart';
import 'package:exam_app/features/exams/domain/repositories/exam_repo.dart';
import 'package:injectable/injectable.dart';
import 'package:exam_app/features/exams/data/models/responses/get_all_exams_on_subject_response_model.dart';
import 'package:exam_app/features/exams/domain/entities/exam_entity.dart';
import 'package:exam_app/features/exams/domain/entities/subject_entity.dart';

import '../models/responses/subjects_model.dart';
@Injectable(as: ExamRepo)
class ExamRepoImpl implements ExamRepo {
  final ExamRemoteDatasource examRemoteDatasource;
  ExamRepoImpl(this.examRemoteDatasource);

  @override
  Future<BaseResponse<List<QuestionEntity>>> getQuestionsOnExam(
    String examId,
  ) async {
    final response = await examRemoteDatasource.getQuestionsOnExam(examId);
    switch (response) {
      case SuccessBaseResponse<QuestionsResponse>():
        return SuccessBaseResponse(data: response.data.toDomain());
      case ErrorBaseResponse<QuestionsResponse>():
        return ErrorBaseResponse.fromErrorMessage(response.errorMessage);
    }
  }

  @override
  Future<BaseResponse<ExamResultEntity>> checkQuestionsExam(
    CheckQuestionsRequest request,
  ) async {
    final result = await examRemoteDatasource.checkQuestionsExam(request);
    switch (result) {
      case SuccessBaseResponse<CheckQuestionsResponse>():
        return SuccessBaseResponse(data: result.data.toDomain());

      case ErrorBaseResponse<CheckQuestionsResponse>():
        return ErrorBaseResponse.fromErrorMessage(result.errorMessage);
    }
  }

  @override
  Future<BaseResponse<List<SubjectsEntity>>> getAllSubjects() async {
    final result = await examRemoteDatasource.getAllSubjects();

    switch (result) {
      case SuccessBaseResponse<GetAllSubjectsModel>():
        List<SubjectsEntity> subjects =
            result.data.subjects
                ?.map((subjectModel) => subjectModel.toEntity())
                .toList() ??
                [];
        return SuccessBaseResponse(data: subjects);
      case ErrorBaseResponse<GetAllSubjectsModel>():
        return ErrorBaseResponse.fromErrorMessage(result.errorMessage);
    }
  }

  @override
  Future<BaseResponse<List<ExamEntity>>> getAllExamsOnSubject(
      String subjectId,
      ) async {
    final result = await examRemoteDatasource.getAllExamsOnSubject(subjectId);

    switch (result) {
      case SuccessBaseResponse<GetAllExamsOnSubjectResponseModel>():
        List<ExamEntity> examsOnSubject =
            result.data.exams?.map((exam) => exam.toEntity()).toList() ?? [];
        return SuccessBaseResponse(data: examsOnSubject);
      case ErrorBaseResponse<GetAllExamsOnSubjectResponseModel>():
        return ErrorBaseResponse.fromErrorMessage(result.errorMessage);
    }
  }
}