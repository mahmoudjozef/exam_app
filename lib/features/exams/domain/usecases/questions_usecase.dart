import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/exams/domain/entities/question_entity.dart';
import 'package:exam_app/features/exams/domain/repositories/exam_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class QuestionsUseCase {
  final ExamRepo _repo;
  QuestionsUseCase(this._repo);

  Future<BaseResponse<List<QuestionEntity>>> call(String examId) {
    _repo.getQuestionsOnExam(examId);
    return _repo.getQuestionsOnExam(examId);
  }
}
