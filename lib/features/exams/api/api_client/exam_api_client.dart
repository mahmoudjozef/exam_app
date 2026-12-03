import 'package:dio/dio.dart';
import 'package:exam_app/features/exams/data/models/responses/exams_response_model.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

import '../../../../core/constants/app_endpoints.dart';

part 'exam_api_client.g.dart';

@RestApi(baseUrl: AppEndpoints.baseUrl)
@lazySingleton
abstract class ExamApiClient {
  @factoryMethod
  factory ExamApiClient(Dio dio) = _ExamApiClient;

  @GET(AppEndpoints.exams)
  Future<ExamResponseModel> getAllExams();
}