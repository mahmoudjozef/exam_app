sealed class ExamReviewEvent {}

class GetExamReviewEvent extends ExamReviewEvent {
  final String examId;
  GetExamReviewEvent(this.examId);
}