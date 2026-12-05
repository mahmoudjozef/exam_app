import 'dart:async';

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

  Timer? _debounce;

  void anEvent(ExamsEvents event) {
    switch (event) {
      case GetAllExamsEvent():
        _getAllExams();
      case SearchExamsEvent(:final query):
        _searchExams(query);
    }
  }

  void _searchExams(String query) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      emit(state.copyWith(query: query.trim()));
    });
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }

  Future<void> _getAllExams() async {
    emit(state.copyWith(getAllExamsState: BaseState(isLoading: true)));
    final response = await _allExamsUseCase.call();

    switch (response) {
      case SuccessBaseResponse<List<SubjectsEntity>>():
        emit(state.copyWith(getAllExamsState: BaseState<List<SubjectsEntity>>(data: response.data)));
      case ErrorBaseResponse<List<SubjectsEntity>>():
        emit(
          state.copyWith(
            getAllExamsState: BaseState<List<SubjectsEntity>>(errorMessage: response.errorMessage),
          ),
        );
    }
  }
}
