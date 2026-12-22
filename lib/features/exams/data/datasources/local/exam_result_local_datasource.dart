import 'dart:convert';

import 'package:exam_app/features/exams/data/models/local/question_result_model.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';

abstract class ExamResultLocalDataSource {
  Future<void> saveResult(String examId, List<QuestionResultModel> results);
  Future<List<QuestionResultModel>> getResult(String examId);
}

@Injectable(as: ExamResultLocalDataSource)
class ExamResultLocalDataSourceImpl implements ExamResultLocalDataSource {
  static const _boxName = 'exam_results';

  @override
  Future<void> saveResult(
      String examId,
      List<QuestionResultModel> results,
      ) async {
    final box = await Hive.openBox<String>(_boxName);
    await box.put(examId, jsonEncode(results.map((r) => r.toJson()).toList()));
  }

  @override
  Future<List<QuestionResultModel>> getResult(String examId) async {
    final box = await Hive.openBox<String>(_boxName);
    final json = box.get(examId);
    if (json == null) return [];
    return (jsonDecode(json) as List)
        .map((e) => QuestionResultModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}