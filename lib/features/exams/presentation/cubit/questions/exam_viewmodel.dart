import 'dart:async';

import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/exams/data/models/dto/check_questions_request.dart';
import 'package:exam_app/features/exams/domain/entities/answer_entity.dart';
import 'package:exam_app/features/exams/domain/entities/question_entity.dart';
import 'package:exam_app/features/exams/domain/usecases/questions_usecase.dart';
import 'package:exam_app/features/exams/presentation/cubit/questions/exam_events.dart';
import 'package:exam_app/features/exams/presentation/cubit/questions/exam_state.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:injectable/injectable.dart';

import '../../../domain/usecases/save_exam_review_usecase.dart';

@injectable
class ExamViewmodel extends Cubit<ExamState> {
  GetQuestionsUseCase _GetQuestionsUseCase;
  final SaveExamReviewUseCase _saveExamReviewUseCase;
  String _examId = '';

  ExamViewmodel(this._GetQuestionsUseCase, this._saveExamReviewUseCase)
      : super(ExamState());
  Timer? _timer;

  @override
  Future<void> close() {
    _timer?.cancel();
    _timer = null;
    return super.close();
  }

  Future<void> _getQuestion(String examId) async {
    _examId = examId;
    emit(state.copyWith(questionState: BaseState(isLoading: true)));
    final BaseResponse<List<QuestionEntity>> response =
        await _GetQuestionsUseCase(examId);
    switch (response) {
      case SuccessBaseResponse<List<QuestionEntity>>():
        final questions = response.data;
        emit(
          state.copyWith(
            questionState: BaseState(data: response.data),
            currentQuestionIndex: 0,
            selectedAnswers: {},
            remainingSeconds: questions.isEmpty
                ? 0
                : questions.first.examDuration * 60,
            isSubmitted: false,
          ),
        );
        _startTimer();
      case ErrorBaseResponse<List<QuestionEntity>>():
        emit(
          state.copyWith(
            questionState: BaseState(errorMessage: response.errorMessage),
          ),
        );
    }
  }

  void onEvent(ExamEvent event) {
    switch (event) {
      case GetQuestionsEvent():
        _getQuestion(event.examId);
      case SelectAnswerEvent():
        _selectAnswer(question: event.question, answer: event.answer);
      case NextQuestionEvent():
        _next();
      case BackQuestionEvent():
        _back();
      case TimerTickEvent():
        _tick();
      case SubmitEvent():
        _submit();
      case ChangeQuestionEvent():
        _changeQuestion(event.index);
      case GoToScoreEvent():
        _goToScore();
    }
  }

  void _selectAnswer({
    required QuestionEntity question,
    required AnswerEntity answer,
  }) {
    if (state.isSubmitted || answer.key == null) return;

    final answers = Map<String, List<String>>.from(state.selectedAnswers);

    final questionAnswers = List<String>.from(answers[question.id] ?? []);

    if (question.type == QuestionType.multipleChoice) {
      if (questionAnswers.contains(answer.key)) {
        questionAnswers.remove(answer.key);
      } else {
        questionAnswers.add(answer.key!);
      }
    } else {
      questionAnswers
        ..clear()
        ..add(answer.key!);
    }

    answers[question.id] = questionAnswers;

    emit(state.copyWith(selectedAnswers: answers));
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      _tick();
    });
  }

  void _next() {
    final questions = state.questionState.data ?? [];
    if (state.isSubmitted || questions.isEmpty) return;
    final current = questions[state.currentQuestionIndex];
    final isAnswered = (state.selectedAnswers[current.id] ?? []).isNotEmpty;

    if (!isAnswered) {
      emit(state.copyWith(errorMessage: 'Please answer the question first'));
      return;
    }

    if (state.currentQuestionIndex < questions.length - 1) {
      emit(
        state.copyWith(currentQuestionIndex: state.currentQuestionIndex + 1),
      );
    } else {
      _submit();
    }
  }

  void _back() {
    if (state.currentQuestionIndex > 0 && !state.isSubmitted) {
      emit(
        state.copyWith(currentQuestionIndex: state.currentQuestionIndex - 1),
      );
    }
  }

  void _changeQuestion(int index) {
    final questions = state.questionState.data ?? [];

    if (index < 0 || index >= questions.length) return;

    emit(state.copyWith(currentQuestionIndex: index));
  }

  void _tick() {
    if (state.isSubmitted) return;
    if (state.remainingSeconds <= 1) {
      emit(state.copyWith(remainingSeconds: 0));
      _submit();
      return;
    }
    emit(state.copyWith(remainingSeconds: state.remainingSeconds - 1));
  }

  void _submit() {
    if (state.isSubmitted) return;
    _timer?.cancel();
    _timer = null;
    emit(state.copyWith(isSubmitted: true));
  }

  void _goToScore() {
    _submit();
    final questions = state.questionState.data ?? [];
    final request = CheckQuestionsRequest(
      answers: [
        for (final q in questions)
          CheckAnswerRequest(
            questionId: q.id,
            correct: (state.selectedAnswers[q.id] ?? []).join(','),
          ),
      ],
      time: questions.isEmpty ? 0 : questions.first.examDuration,
    );

    emit(state.copyWith(scoreRequest: request));

    unawaited(
      _saveExamReviewUseCase(
        examId: _examId,
        questions: state.questionState.data ?? [],
        selectedAnswers: state.selectedAnswers,
      ),
    );
  }
}
