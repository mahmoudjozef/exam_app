import 'package:equatable/equatable.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/exams/data/models/dto/check_questions_request.dart';
import 'package:exam_app/features/exams/domain/entities/question_entity.dart';

class ExamState extends Equatable {
  final BaseState<List<QuestionEntity>> questionState;

  final Map<String, List<String>> selectedAnswers;
  final int currentQuestionIndex;
  final int remainingSeconds;
  final bool isSubmitted;
  final String? errorMessage;
  final CheckQuestionsRequest? scoreRequest;

  const ExamState({
    this.questionState = const BaseState(),
    this.selectedAnswers = const {},
    this.currentQuestionIndex = 0,
    this.remainingSeconds = 0,
    this.isSubmitted = false,
    this.errorMessage,
    this.scoreRequest,
  });

  ExamState copyWith({
    BaseState<List<QuestionEntity>>? questionState,
    Map<String, List<String>>? selectedAnswers,
    int? currentQuestionIndex,
    int? remainingSeconds,
    bool? isSubmitted,
    String? errorMessage,
    CheckQuestionsRequest? scoreRequest,
  }) {
    return ExamState(
      questionState: questionState ?? this.questionState,
      selectedAnswers: selectedAnswers ?? this.selectedAnswers,
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
      isSubmitted: isSubmitted ?? this.isSubmitted,
      errorMessage: errorMessage,
      scoreRequest: scoreRequest ?? this.scoreRequest,
    );
  }

  @override
  List<Object?> get props => [
    questionState,
    selectedAnswers,
    currentQuestionIndex,
    remainingSeconds,
    isSubmitted,
    errorMessage,
    scoreRequest,
  ];
}
