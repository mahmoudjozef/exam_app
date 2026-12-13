import 'package:equatable/equatable.dart';

class ExamEntity extends Equatable {
  final String title;
  final int duration;
  final int numberOfQuestions;
  final String examId;

  const ExamEntity({
    required this.title,
    required this.duration,
    required this.numberOfQuestions,
    required this.examId,
  });

  @override
  // TODO: implement props
  List<Object?> get props => [title, duration, numberOfQuestions, examId];
}
