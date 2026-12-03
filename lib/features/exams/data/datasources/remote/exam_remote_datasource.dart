import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/exams/data/models/responses/exams_response_model.dart';

abstract interface class ExamRemoteDatasource {
  Future<BaseResponse<ExamResponseModel>> getAllExams();
}