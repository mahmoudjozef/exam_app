import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/exams/data/models/dto/check_questions_request.dart';
import 'package:exam_app/features/exams/domain/entities/exam_result_entity.dart';
import 'package:exam_app/features/exams/domain/repositories/exam_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class CheckGetQuestionsUseCase {
  final ExamRepo _repo;
  CheckGetQuestionsUseCase(this._repo);

  Future<BaseResponse<ExamResultEntity>> call(CheckQuestionsRequest request) {
    return _repo.checkQuestionsExam(request);
  }
}
