import 'package:exam_app/features/exams/domain/entities/exam_history_entity.dart';
import 'package:exam_app/features/exams/domain/usecases/save_exam_history_usecase.dart';

import '../../views/exam_details_args.dart';

import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/exams/data/models/dto/check_questions_request.dart';
import 'package:exam_app/features/exams/domain/entities/exam_result_entity.dart';
import 'package:exam_app/features/exams/domain/usecases/check_questions_usecase.dart';
import 'package:exam_app/features/exams/presentation/cubit/score/score_events.dart';
import 'package:exam_app/features/exams/presentation/cubit/score/score_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ScoreViewmodel extends Cubit<ScoreState> {
  final CheckGetQuestionsUseCase _checkGetQuestionsUseCase;
  final SaveExamHistoryUseCase _saveExamHistoryUseCase;
  ScoreViewmodel(this._checkGetQuestionsUseCase, this._saveExamHistoryUseCase)
    : super(ScoreState());

  Future<void> _checkQustionResult(
    CheckQuestionsRequest request,
    ExamDetailsArgs? details,
    int elapsedSeconds,
  ) async {
    emit(const ScoreState(resultState: BaseState(isLoading: true)));
    final BaseResponse<ExamResultEntity> response =
        await _checkGetQuestionsUseCase(request);

    if (isClosed) return;

    switch (response) {
      case SuccessBaseResponse<ExamResultEntity>():
        String? historyError;
        if (details != null) {
          final history = ExamHistoryEntity(
            examId: details.examId,
            examTitle: details.examTitle,
            subjectTitle: details.subjectTitle,
            completedAt: DateTime.now(),
            questionsCount: request.answers.length,
            correct: response.data.correct,
            wrong: response.data.wrong,
            durationMinutes: details.durationInMinutes,
            elapsedSeconds: elapsedSeconds,
          );
          final saveResult = await _saveExamHistoryUseCase(history);
          if (saveResult is ErrorBaseResponse<bool>) {
            historyError = saveResult.errorMessage;
          }
        }
        if (!isClosed) {
          emit(
            state.copyWith(
              resultState: BaseState(data: response.data),
              historyErrorMessage: historyError,
            ),
          );
        }
      case ErrorBaseResponse<ExamResultEntity>():
        emit(
          state.copyWith(
            resultState: BaseState(errorMessage: response.errorMessage),
          ),
        );
    }
  }

  void onEvent(ScoreEvent event) {
    switch (event) {
      case CheckQuestionsEvent():
        _checkQustionResult(event.request, event.details, event.elapsedSeconds);
    }
  }
}
