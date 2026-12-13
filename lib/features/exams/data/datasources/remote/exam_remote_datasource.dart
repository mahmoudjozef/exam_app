import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/exams/data/models/dto/check_questions_request.dart';
import 'package:exam_app/features/exams/data/models/responses/check_questions_response.dart';
import 'package:exam_app/features/exams/data/models/responses/questions_response.dart';
import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/exams/data/models/responses/get_all_exams_on_subject_response_model.dart';
import '../../models/responses/subjects_model.dart';
abstract interface class ExamRemoteDatasource {
  Future<BaseResponse<QuestionsResponse>> getQuestionsOnExam(String examId);
  Future<BaseResponse<CheckQuestionsResponse>> checkQuestionsExam(
    CheckQuestionsRequest request,
  );

  Future<BaseResponse<GetAllSubjectsModel>> getAllSubjects();

  Future<BaseResponse<GetAllExamsOnSubjectResponseModel>>getAllExamsOnSubject(String subjectId);

}