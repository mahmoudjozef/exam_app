import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/exams/domain/entities/exam_entity.dart';
import 'package:exam_app/features/exams/domain/usecases/get_all_exams_usecase.dart';
import 'package:exam_app/features/exams/presentation/cubit/get_all_exams/get_all_exams_events.dart';
import 'package:exam_app/features/exams/presentation/cubit/get_all_exams/get_all_exams_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';



@injectable
class GetAllExamsCubit extends Cubit<GetAllExamsState> {
  GetAllExamsCubit(this._allExamsUseCase) : super(GetAllExamsState());

  final GetAllExamsUseCase _allExamsUseCase;

  void anEvent(ExamsEvents event) {
    switch (event) {
      case GetAllExamsEvent():
        _getAllExams();
    }
  }

  Future<void> _getAllExams() async {
    emit(state.copyWith(getAllExamsState: BaseState(isLoading: true)));
    final response = await _allExamsUseCase.call();

    switch (response) {
      case SuccessBaseResponse<List<ExamEntity>>():
        emit(state.copyWith(getAllExamsState: BaseState<List<ExamEntity>>(data: response.data)));
      case ErrorBaseResponse<List<ExamEntity>>():
        emit(
          state.copyWith(
            getAllExamsState: BaseState<List<ExamEntity>>(errorMessage: response.errorMessage),
          ),
        );
    }
  }
}
