import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/exams/data/datasources/remote/exam_remote_datasource.dart';
import 'package:exam_app/features/exams/data/models/dto/check_questions_request.dart';
import 'package:exam_app/features/exams/data/models/responses/check_questions_response.dart';
import 'package:exam_app/features/exams/data/models/responses/questions_response.dart';
import 'package:exam_app/features/exams/domain/entities/exam_result_entity.dart';
import 'package:exam_app/features/exams/domain/entities/question_entity.dart';
import 'package:exam_app/features/exams/domain/repositories/exam_repo.dart';
import 'package:injectable/injectable.dart';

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
}
