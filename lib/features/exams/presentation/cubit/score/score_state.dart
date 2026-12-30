import 'package:equatable/equatable.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/exams/domain/entities/exam_result_entity.dart';

class ScoreState extends Equatable {
  final BaseState<ExamResultEntity> resultState;
  final String? historyErrorMessage;

  const ScoreState({this.resultState = const BaseState(), this.historyErrorMessage});

  ScoreState copyWith({BaseState<ExamResultEntity>? resultState, String? historyErrorMessage}) {
    return ScoreState(resultState: resultState ?? this.resultState, historyErrorMessage: historyErrorMessage ?? this.historyErrorMessage);
  }

  @override
  List<Object?> get props => [resultState, historyErrorMessage];
}
