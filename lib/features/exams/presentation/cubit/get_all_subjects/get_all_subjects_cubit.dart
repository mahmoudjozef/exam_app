import 'dart:async';

import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/exams/domain/entities/subject_entity.dart';
import 'package:exam_app/features/exams/domain/usecases/get_all_subjects_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'get_all_subjects_events.dart';
import 'get_all_subjects_state.dart';



@injectable
class GetAllSubjectsCubit extends Cubit<GetAllSubjectsState> {
  GetAllSubjectsCubit(this._allSubjectsUseCase) : super(GetAllSubjectsState());

  final GetAllSubjectsUseCase _allSubjectsUseCase;

  Timer? _debounce;

  void addEvent(SubjectsEvents event) {
    switch (event) {
      case GetAllSubjectsEvent():
        _getAllExams();
      case SearchSubjectsEvent(:final query):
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
    final response = await _allSubjectsUseCase.call();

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
