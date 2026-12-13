import 'package:equatable/equatable.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/exams/domain/entities/exam_entity.dart';

class GetAllExamsOnSubjectState extends Equatable {
  BaseState<List<ExamEntity>> exams;

  GetAllExamsOnSubjectState({BaseState<List<ExamEntity>>? exams})
    : exams = exams ?? BaseState<List<ExamEntity>>();

  GetAllExamsOnSubjectState copyWith({BaseState<List<ExamEntity>>? exams}) {
    return GetAllExamsOnSubjectState(exams: exams ?? this.exams);
  }

  @override
  // TODO: implement props
  List<Object?> get props => [exams];
}
