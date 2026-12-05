import 'package:equatable/equatable.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/exams/domain/entities/question_entity.dart';

class ExamState extends Equatable {
  final BaseState<List<QuestionEntity>> questionState;

  final Map<String, List<String>> selectedAnswers;
  final int currentQuestionIndex;
  final int remainingSeconds;
  final bool isSubmitted;

  const ExamState({
    this.questionState = const BaseState(),
    this.selectedAnswers = const {},
    this.currentQuestionIndex = 0,
    this.remainingSeconds = 600,
    this.isSubmitted = false,
  });

  ExamState copyWith({
    BaseState<List<QuestionEntity>>? questionState,
    Map<String, List<String>>? selectedAnswers,
    int? currentQuestionIndex,
    int? remainingSeconds,
    bool? isSubmitted,
  }) {
    return ExamState(
      questionState: questionState ?? this.questionState,
      selectedAnswers: selectedAnswers ?? this.selectedAnswers,
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
      isSubmitted: isSubmitted ?? this.isSubmitted,
    );
  }

  @override
  List<Object?> get props => [
    questionState,
    selectedAnswers,
    currentQuestionIndex,
    remainingSeconds,
    isSubmitted,
  ];
}
