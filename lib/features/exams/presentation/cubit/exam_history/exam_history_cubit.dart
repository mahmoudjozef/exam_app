import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/exams/domain/entities/exam_history_entity.dart';
import 'package:exam_app/features/exams/domain/usecases/get_exam_history_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExamHistoryCubit extends Cubit<BaseState<List<ExamHistoryEntity>>> {
  ExamHistoryCubit(this._getHistory) : super(const BaseState());
  final GetExamHistoryUseCase _getHistory;

  Future<void> load() async {
    emit(const BaseState(isLoading: true));
    final result = await _getHistory();
    if (isClosed) return;
    switch (result) {
      case SuccessBaseResponse<List<ExamHistoryEntity>>():
        emit(BaseState(data: result.data));
      case ErrorBaseResponse<List<ExamHistoryEntity>>():
        emit(BaseState(errorMessage: result.errorMessage));
    }
  }
}
