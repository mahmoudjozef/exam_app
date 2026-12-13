import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/config/base_responce/safe_api_call.dart';
import 'package:exam_app/features/exams/api/api_client/exam_api_client.dart';
import 'package:exam_app/features/exams/data/datasources/remote/exam_remote_datasource.dart';
import 'package:exam_app/features/exams/data/models/dto/check_questions_request.dart';
import 'package:exam_app/features/exams/data/models/responses/check_questions_response.dart';
import 'package:exam_app/features/exams/data/models/responses/questions_response.dart';
import 'package:injectable/injectable.dart';
import 'package:exam_app/features/exams/data/models/responses/get_all_exams_on_subject_response_model.dart';
import '../../data/models/responses/subjects_model.dart';

@Injectable(as: ExamRemoteDatasource)
class ExamRemoteDatasourceImpl implements ExamRemoteDatasource {
  final ExamApiClient examApiClient;

  ExamRemoteDatasourceImpl(this.examApiClient);

  @override
  Future<BaseResponse<QuestionsResponse>> getQuestionsOnExam(
    String examId,
  ) async {
    return safeApiCall(() => examApiClient.getQuestionsOnExam(examId));
  }

  @override
  Future<BaseResponse<CheckQuestionsResponse>> checkQuestionsExam(
    CheckQuestionsRequest request,
  ) async {
    return safeApiCall(() => examApiClient.checkQuestionsExam(request));
  }

  @override
  Future<BaseResponse<GetAllSubjectsModel>> getAllSubjects() async {
    return safeApiCall<GetAllSubjectsModel>(
      () => examApiClient.getAllSubjects(),
    );
  }

  @override
  Future<BaseResponse<GetAllExamsOnSubjectResponseModel>> getAllExamsOnSubject(
    String subjectId,
  ) {
    return safeApiCall<GetAllExamsOnSubjectResponseModel>(
      () => examApiClient.getAllExamsOnSubject(subjectId),
    );
  }
}
