class ExamDetailsArgs {
  final String subjectTitle;
  final String examTitle;
  final int questionsCount;
  final int durationInMinutes;
  final String examId;

  const ExamDetailsArgs({
    required this.subjectTitle,
    required this.examTitle,
    required this.questionsCount,
    required this.durationInMinutes,
    required this.examId
  });
}