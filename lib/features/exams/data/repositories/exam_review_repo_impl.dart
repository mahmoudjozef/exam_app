import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/exams/data/models/local/question_result_model.dart';
import 'package:exam_app/features/exams/domain/entities/question_result_entity.dart';
import 'package:exam_app/features/exams/domain/repositories/exam_review_repo.dart';
import 'package:injectable/injectable.dart';

import '../datasources/local/exam_result_local_datasource.dart';

@Injectable(as: ExamReviewRepo)
class ExamReviewRepoImpl implements ExamReviewRepo {
  final ExamResultLocalDataSource _localDataSource;
  ExamReviewRepoImpl(this._localDataSource);

  @override
  Future<BaseResponse<bool>> saveResult(
      String examId,
      List<QuestionResultEntity> results,
      ) async {
    try {
      await _localDataSource.saveResult(
        examId,
        results.map(QuestionResultModel.fromEntity).toList(),
      );
      return SuccessBaseResponse(data: true);
    } catch (e) {
      return ErrorBaseResponse.fromErrorMessage(e.toString());
    }
  }

  @override
  Future<BaseResponse<List<QuestionResultEntity>>> getResult(
      String examId,
      ) async {
    try {
      final models = await _localDataSource.getResult(examId);
      return SuccessBaseResponse(
        data: models.map((m) => m.toDomain()).toList(),
      );
    } catch (e) {
      return ErrorBaseResponse.fromErrorMessage(e.toString());
    }
  }
}