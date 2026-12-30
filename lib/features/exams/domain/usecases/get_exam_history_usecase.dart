import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/exams/domain/entities/exam_history_entity.dart';
import 'package:exam_app/features/exams/domain/repositories/exam_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetExamHistoryUseCase {
  final ExamRepo _repo;

  GetExamHistoryUseCase(this._repo);

  Future<BaseResponse<List<ExamHistoryEntity>>> call() =>
      _repo.getHistory();
}
