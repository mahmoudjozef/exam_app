import 'package:exam_app/features/exams/domain/entities/exam_history_entity.dart';
import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/exams/data/models/dto/check_questions_request.dart';
import 'package:exam_app/features/exams/domain/entities/exam_result_entity.dart';
import 'package:exam_app/features/exams/domain/entities/question_entity.dart';
import 'package:exam_app/features/exams/domain/entities/exam_entity.dart';
import 'package:exam_app/features/exams/domain/entities/subject_entity.dart';

import '../entities/question_result_entity.dart';
abstract interface class ExamRepo {
  Future<BaseResponse<List<QuestionEntity>>> getQuestionsOnExam(String examId);
  Future<BaseResponse<ExamResultEntity>> checkQuestionsExam(
    CheckQuestionsRequest request,
  );
  Future<BaseResponse<List<SubjectsEntity>>>getAllSubjects();
  Future<BaseResponse<List<ExamEntity>>>getAllExamsOnSubject(String subjectId);

  Future<BaseResponse<bool>> saveResult(
      String examId,
      List<QuestionResultEntity> results,
      );
  Future<BaseResponse<List<QuestionResultEntity>>> getResult(String examId);
  Future<BaseResponse<bool>> saveHistory(ExamHistoryEntity history);
  Future<BaseResponse<List<ExamHistoryEntity>>> getHistory();
}
