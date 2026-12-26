
import 'package:exam_app/features/exams/data/models/local/question_result_local_model.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';


abstract interface class ExamResultLocalDataSource {
  Future<void> saveResult(String examId, List<QuestionResultLocalModel> results);
  Future<List<QuestionResultLocalModel>> getResult(String examId);
}

@Injectable(as: ExamResultLocalDataSource)
class ExamResultLocalDataSourceImpl implements ExamResultLocalDataSource {
  final Box _box;

  ExamResultLocalDataSourceImpl(this._box);

  @override
  Future<void> saveResult(
      String examId,
      List<QuestionResultLocalModel> results,
      ) => _box.put(examId, results);

  @override
  Future<List<QuestionResultLocalModel>> getResult(String examId) async {
    final data = _box.get(examId) as List?;
    return data?.cast<QuestionResultLocalModel>() ?? [];
  }
}