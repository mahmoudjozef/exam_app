import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/exams/domain/entities/question_result_entity.dart';
import 'package:exam_app/features/exams/domain/repositories/exam_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetExamReviewUseCase {
  final ExamRepo _repo;
  GetExamReviewUseCase(this._repo);

  Future<BaseResponse<List<QuestionResultEntity>>> call(String examId) =>
      _repo.getResult(examId);
}