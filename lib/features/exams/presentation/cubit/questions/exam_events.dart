import 'package:exam_app/features/exams/domain/entities/answer_entity.dart';
import 'package:exam_app/features/exams/domain/entities/question_entity.dart';

sealed class ExamEvent {}

class GetQuestionsEvent extends ExamEvent {
  final String examId;
  GetQuestionsEvent(this.examId);
}

class SelectAnswerEvent extends ExamEvent {
  final QuestionEntity question;
  final AnswerEntity answer;
  SelectAnswerEvent({required this.question, required this.answer});
}

class ChangeQuestionEvent extends ExamEvent {
  final int index;
  ChangeQuestionEvent(this.index);
}

class NextQuestionEvent extends ExamEvent {}

class BackQuestionEvent extends ExamEvent {}

class TimerTickEvent extends ExamEvent {}

class SubmitEvent extends ExamEvent {}

class GoToScoreEvent extends ExamEvent {}
