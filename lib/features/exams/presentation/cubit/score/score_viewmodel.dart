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
  ScoreViewmodel(this._checkGetQuestionsUseCase) : super(ScoreState());

  Future<void> _checkQustionResult(CheckQuestionsRequest request) async {
    emit(state.copyWith(resultState: BaseState(isLoading: true)));
    final BaseResponse<ExamResultEntity> response =
        await _checkGetQuestionsUseCase(request);

    if (isClosed) return;

    switch (response) {
      case SuccessBaseResponse<ExamResultEntity>():
        emit(state.copyWith(resultState: BaseState(data: response.data)));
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
        _checkQustionResult(event.request);
    }
  }
}
