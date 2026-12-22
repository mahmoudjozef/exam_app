import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/exams/domain/entities/question_result_entity.dart';

abstract interface class ExamReviewRepo {
  Future<BaseResponse<bool>> saveResult(
      String examId,
      List<QuestionResultEntity> results,
      );
  Future<BaseResponse<List<QuestionResultEntity>>> getResult(String examId);
}