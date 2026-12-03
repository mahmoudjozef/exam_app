import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/config/base_responce/safe_api_call.dart';
import 'package:exam_app/features/exams/api/api_client/exam_api_client.dart';
import 'package:exam_app/features/exams/data/datasources/remote/exam_remote_datasource.dart';
import 'package:exam_app/features/exams/data/models/responses/exams_response_model.dart';
import 'package:injectable/injectable.dart';


@Injectable(as: ExamRemoteDatasource)
class ExamRemoteDatasourceImpl implements ExamRemoteDatasource{
  final ExamApiClient examApiClient;

  ExamRemoteDatasourceImpl(this.examApiClient);
  @override
  Future<BaseResponse<ExamResponseModel>> getAllExams()async {
    return safeApiCall<ExamResponseModel>(() => examApiClient.getAllExams());
  }
}