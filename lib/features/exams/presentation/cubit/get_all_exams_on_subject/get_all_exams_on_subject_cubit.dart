import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/exams/domain/entities/exam_entity.dart';
import 'package:exam_app/features/exams/domain/usecases/get_all_exams_on_subject_usecase.dart';
import 'package:exam_app/features/exams/presentation/cubit/get_all_exams_on_subject/get_all_exams_on_subject_events.dart';
import 'package:exam_app/features/exams/presentation/cubit/get_all_exams_on_subject/get_all_exams_on_subject_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAllExamsOnSubjectCubit extends Cubit<GetAllExamsOnSubjectState> {
  final GetAllExamsOnSubjectUseCase examsOnSubjectUseCase;

  GetAllExamsOnSubjectCubit(this.examsOnSubjectUseCase)
    : super(GetAllExamsOnSubjectState());

  void addEvent(ExamsEvents event) {
    switch (event) {
      case GetAllExamsOnSubjectEvent(:final subjectId):
        _getAllExamsOnSubject(subjectId);
    }
  }

  Future<void> _getAllExamsOnSubject(String subjectId) async {
    emit(state.copyWith(exams: BaseState(isLoading: true)));

    final result = await examsOnSubjectUseCase.call(subjectId);

    switch (result) {
      case SuccessBaseResponse<List<ExamEntity>>():
        emit(
          state.copyWith(exams: BaseState<List<ExamEntity>>(data: result.data)),
        );
      case ErrorBaseResponse<List<ExamEntity>>():
        emit(
          state.copyWith(
            exams: BaseState<List<ExamEntity>>(
              errorMessage: result.errorMessage,
            ),
          ),
        );
    }
  }
}
