import 'package:exam_app/config/di/di.dart';
import 'package:exam_app/features/exams/presentation/cubit/get_all_exams_on_subject/get_all_exams_on_subject_cubit.dart';
import 'package:exam_app/features/exams/presentation/cubit/get_all_exams_on_subject/get_all_exams_on_subject_events.dart';
import 'package:exam_app/features/exams/presentation/cubit/get_all_subjects/get_all_subjects_cubit.dart';
import 'package:exam_app/features/exams/presentation/views/subject_exam_args.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../auth/presentation/widgets/custom_app_bar.dart';
import '../widgets/subjects_exams_view_body.dart';

class SubjectExamsView extends StatelessWidget {
  const SubjectExamsView({super.key, required this.subjectExamsArgs});

  final SubjectExamsArgs subjectExamsArgs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: subjectExamsArgs.title),
      body: SafeArea(
        child: SubjectExamsViewBody(
          subjectId: subjectExamsArgs.subjectId,
          subjectTitle: subjectExamsArgs.title,
        ),
      ),
    );
  }
}
