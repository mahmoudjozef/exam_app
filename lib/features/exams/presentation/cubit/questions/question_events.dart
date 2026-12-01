import 'package:exam_app/features/exams/domain/entities/answer_entity.dart';
import 'package:exam_app/features/exams/domain/entities/question_entity.dart';

sealed class QuestionEvent {}

class GetQuestionsEvent extends QuestionEvent {
  final String examId;
  GetQuestionsEvent(this.examId);
}
class SelectAnswerEvent extends QuestionEvent {
  final QuestionEntity question;
  final AnswerEntity answer;
  SelectAnswerEvent({required this.question, required this.answer});
}
class NextQuestionEvent extends QuestionEvent {}

class BackQuestionEvent extends QuestionEvent {}

class PreviousQuestionEvent extends QuestionEvent {}

class TimerTickEvent extends QuestionEvent {}

class SubmitEvent extends QuestionEvent {}
