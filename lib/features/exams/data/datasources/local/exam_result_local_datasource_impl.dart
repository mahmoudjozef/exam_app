import 'package:exam_app/features/exams/data/models/local/exam_history_local_model.dart';
import 'package:exam_app/features/exams/data/models/local/question_result_local_model.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';

import 'exam_result_local_datasource.dart';

@Injectable(as: ExamResultLocalDataSource)
class ExamResultLocalDataSourceImpl implements ExamResultLocalDataSource {
  final Box<List> _box;

  final Box<ExamHistoryLocalModel> _historyBox;

  ExamResultLocalDataSourceImpl(this._box, this._historyBox);

  @override
  Future<void> saveResult(
      String examId,
      List<QuestionResultLocalModel> results,
      ) => _box.put(examId, results);

  @override
  Future<List<QuestionResultLocalModel>> getResult(String examId) async {
    final data = _box.get(examId);
    return data?.cast<QuestionResultLocalModel>() ?? [];
  }

  @override
  Future<void> saveHistory(ExamHistoryLocalModel history) =>
      _historyBox.put(history.examId, history);

  @override
  Future<List<ExamHistoryLocalModel>> getHistory() async {
    final history = _historyBox.values.toList();
    history.sort((a, b) => b.completedAt.compareTo(a.completedAt));
    return history;
  }
}
