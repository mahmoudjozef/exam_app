import 'package:exam_app/features/exams/data/models/local/question_result_local_model.dart';

abstract interface class ExamResultLocalDataSource {
  Future<void> saveResult(String examId, List<QuestionResultLocalModel> results);
  Future<List<QuestionResultLocalModel>> getResult(String examId);
}
