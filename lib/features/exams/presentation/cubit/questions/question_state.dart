import 'package:equatable/equatable.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/exams/domain/entities/question_entity.dart';

class QuestionState extends Equatable {
  final BaseState<List<QuestionEntity>> questionState;

  QuestionState({this.questionState = const BaseState()});

  QuestionState copyWith({BaseState<List<QuestionEntity>>? questionState}) {
    return QuestionState(questionState: questionState ?? this.questionState);
  }

  @override
  List<Object?> get props => [questionState];
}
