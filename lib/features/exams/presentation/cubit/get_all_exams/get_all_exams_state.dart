import 'package:equatable/equatable.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/exams/domain/entities/exam_entity.dart';

class GetAllExamsState extends Equatable{
  final BaseState<List<ExamEntity>> getAllExamsState;

  GetAllExamsState({BaseState<List<ExamEntity>>? getAllExamsState})
    : getAllExamsState = getAllExamsState ?? BaseState<List<ExamEntity>>();


  GetAllExamsState copyWith({BaseState<List<ExamEntity>>? getAllExamsState}){
    return GetAllExamsState(getAllExamsState: getAllExamsState ?? this.getAllExamsState);
  }

  @override
  // TODO: implement props
  List<Object?> get props => [getAllExamsState];
}
