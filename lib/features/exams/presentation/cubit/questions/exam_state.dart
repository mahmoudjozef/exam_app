import 'package:equatable/equatable.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/exams/domain/entities/question_entity.dart';

class ExamState extends Equatable {
  final BaseState<List<QuestionEntity>> questionState;

  ExamState({this.questionState = const BaseState()});

  ExamState copyWith({BaseState<List<QuestionEntity>>? questionState}) {
    return ExamState(questionState: questionState ?? this.questionState);
  }

  @override
  List<Object?> get props => [questionState];
}
