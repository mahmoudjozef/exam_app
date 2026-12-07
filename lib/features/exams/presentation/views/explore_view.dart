import 'package:exam_app/config/di/di.dart';
import 'package:exam_app/features/exams/presentation/cubit/get_all_subjects/get_all_subjects_cubit.dart';
import 'package:exam_app/features/exams/presentation/cubit/get_all_subjects/get_all_subjects_events.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../widgets/explore_view_body.dart';

class ExploreView extends StatelessWidget {
  const ExploreView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocProvider(
        create: (context) =>
            getIt.get<GetAllSubjectsCubit>()..addEvent(GetAllSubjectsEvent()),
        child: ExploreViewBody(),
      ),
    );
  }
}
