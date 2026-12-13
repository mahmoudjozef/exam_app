import 'package:equatable/equatable.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/exams/domain/entities/subject_entity.dart';

class GetAllSubjectsState extends Equatable {
  final BaseState<List<SubjectsEntity>> getAllExamsState;
  final String query;

  GetAllSubjectsState({
    BaseState<List<SubjectsEntity>>? getAllExamsState,
    this.query = '',
  }) : getAllExamsState = getAllExamsState ?? BaseState<List<SubjectsEntity>>();

  List<SubjectsEntity> get filteredSubjects {
    final exams = getAllExamsState.data ?? [];
    if (query.isEmpty) return exams;

    final lowerQuery = query.toLowerCase();
    return exams
        .where((exam) => exam.title.toLowerCase().contains(lowerQuery))
        .toList();
  }

  GetAllSubjectsState copyWith({
    BaseState<List<SubjectsEntity>>? getAllExamsState,
    String? query,
  }) {
    return GetAllSubjectsState(
      getAllExamsState: getAllExamsState ?? this.getAllExamsState,
      query: query ?? this.query,
    );
  }

  @override
  List<Object> get props => [getAllExamsState, query];
}