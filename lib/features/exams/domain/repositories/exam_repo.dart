import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/exams/domain/entities/question_entity.dart';

abstract interface class ExamRepo {
  Future<BaseResponse<List<QuestionEntity>>> getQuestionsOnExam(String examId);
}
