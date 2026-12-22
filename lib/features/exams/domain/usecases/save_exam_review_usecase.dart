import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/exams/domain/entities/question_entity.dart';
import 'package:exam_app/features/exams/domain/entities/question_result_entity.dart';
import 'package:exam_app/features/exams/domain/repositories/exam_review_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class SaveExamReviewUseCase {
  final ExamReviewRepo _repo;
  SaveExamReviewUseCase(this._repo);

  Future<BaseResponse<bool>> call({
    required String examId,
    required List<QuestionEntity> questions,
    required Map<String, List<String>> selectedAnswers,
  }) {
    final results = [
      for (final q in questions)
        QuestionResultEntity(
          question: q,
          selectedKeys: {...?selectedAnswers[q.id]},
        ),
    ];
    return _repo.saveResult(examId, results);
  }
}