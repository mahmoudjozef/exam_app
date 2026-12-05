import 'package:exam_app/core/constants/app_endpoints.dart';
import 'package:exam_app/features/exams/data/models/dto/check_questions_request.dart';
import 'package:exam_app/features/exams/data/models/responses/check_questions_response.dart';
import 'package:exam_app/features/exams/data/models/responses/questions_response.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';
part 'exam_api_client.g.dart';
@RestApi(baseUrl: AppEndpoints.baseUrl)
@lazySingleton
abstract class ExamApiClient {
  @factoryMethod
  factory ExamApiClient(Dio dio) = _ExamApiClient;

  @GET(AppEndpoints.questions)
  Future<QuestionsResponse> getQuestionsOnExam(@Query('exam') String examId);

  @POST(AppEndpoints.checkquestions)
  Future<CheckQuestionsResponse> checkQuestionsExam(
    @Body() CheckQuestionsRequest request,
  );
}
