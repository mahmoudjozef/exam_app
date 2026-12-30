import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/di/di.dart';
import '../cubit/get_all_exams_on_subject/get_all_exams_on_subject_cubit.dart';
import '../cubit/get_all_exams_on_subject/get_all_exams_on_subject_events.dart';
import 'exams_list.dart';

class SubjectExamsViewBody extends StatelessWidget {
  const SubjectExamsViewBody({super.key, required this.subjectId, required this.subjectTitle});

  final String subjectId;
  final String subjectTitle;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt.get<GetAllExamsOnSubjectCubit>()
        ..addEvent(GetAllExamsOnSubjectEvent(subjectId)),
      child: ExamsList(subjectId: subjectId, subjectTitle: subjectTitle),
    );
  }
}