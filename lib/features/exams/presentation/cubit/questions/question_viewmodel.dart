import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/exams/domain/entities/answer_entity.dart';
import 'package:exam_app/features/exams/domain/entities/question_entity.dart';
import 'package:exam_app/features/exams/domain/usecases/questions_usecase.dart';
import 'package:exam_app/features/exams/presentation/cubit/questions/question_events.dart';
import 'package:exam_app/features/exams/presentation/cubit/questions/question_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class QuestionViewmodel extends Cubit<QuestionState> {
  QuestionsUseCase _questionsUseCase;
  QuestionViewmodel(this._questionsUseCase) : super(QuestionState());
  Future<void> _getQuestion(String examId) async {
    emit(state.copyWith(questionState: BaseState(isLoading: true)));
    final BaseResponse<List<QuestionEntity>> response = await _questionsUseCase(
      '1',
    );
    switch (response) {
      case SuccessBaseResponse<List<QuestionEntity>>():
        emit(state.copyWith(questionState: BaseState(data: response.data)));
      case ErrorBaseResponse<List<QuestionEntity>>():
        emit(
          state.copyWith(
            questionState: BaseState(errorMessage: response.errorMessage),
          ),
        );
    }
  }

  void onEvent(QuestionEvent event) {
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
      case PreviousQuestionEvent():
        _back();
    }
  }

  void _selectAnswer({
    required QuestionEntity question,
    required AnswerEntity answer,
  }) {}
  void _next() {}
  void _back() {}
  void _tick() {}
  void _submit() {}
}
