import 'package:exam_app/features/exams/data/models/dto/check_questions_request.dart';

sealed class ScoreEvent {}

class CheckQuestionsEvent extends ScoreEvent {
  final CheckQuestionsRequest request;
  CheckQuestionsEvent(this.request);
}