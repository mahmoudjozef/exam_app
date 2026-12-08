import 'package:equatable/equatable.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/exams/domain/entities/exam_result_entity.dart';

class ScoreState extends Equatable {
  final BaseState<ExamResultEntity> resultState;

  const ScoreState({this.resultState = const BaseState()});

  ScoreState copyWith({BaseState<ExamResultEntity>? resultState}) {
    return ScoreState(resultState: resultState ?? this.resultState);
  }

  @override
  List<Object?> get props => [resultState];
}
