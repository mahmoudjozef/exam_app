import 'package:equatable/equatable.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/exams/domain/entities/question_result_entity.dart';

class ExamReviewState extends Equatable {
  final BaseState<List<QuestionResultEntity>> reviewState;

  const ExamReviewState({this.reviewState = const BaseState()});

  ExamReviewState copyWith({
    BaseState<List<QuestionResultEntity>>? reviewState,
  }) => ExamReviewState(reviewState: reviewState ?? this.reviewState);

  @override
  List<Object?> get props => [reviewState];
}