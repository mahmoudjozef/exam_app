import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/exams/domain/entities/question_result_entity.dart';
import 'package:exam_app/features/exams/presentation/cubit/exam_review/exam_review_events.dart';
import 'package:exam_app/features/exams/presentation/cubit/exam_review/exam_review_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../domain/usecases/get_exam_review_use_case.dart';

@injectable
class ExamReviewViewmodel extends Cubit<ExamReviewState> {
  final GetExamReviewUseCase _getExamReviewUseCase;

  ExamReviewViewmodel(this._getExamReviewUseCase)
      : super(const ExamReviewState());

  void onEvent(ExamReviewEvent event) {
    switch (event) {
      case GetExamReviewEvent():
        _getReview(event.examId);
    }
  }

  Future<void> _getReview(String examId) async {
    emit(state.copyWith(reviewState: BaseState(isLoading: true)));
    final response = await _getExamReviewUseCase(examId);
    if (isClosed) return;
    switch (response) {
      case SuccessBaseResponse<List<QuestionResultEntity>>():
        emit(state.copyWith(reviewState: BaseState(data: response.data)));
      case ErrorBaseResponse<List<QuestionResultEntity>>():
        emit(
          state.copyWith(
            reviewState: BaseState(errorMessage: response.errorMessage),
          ),
        );
    }
  }
}