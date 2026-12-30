import 'package:exam_app/config/di/di.dart';
import 'package:exam_app/core/constants/app_constants.dart';
import 'package:exam_app/features/exams/presentation/cubit/exam_review/exam_review_events.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/exam_review/exam_review_view_model.dart';
import '../widgets/exam_review_view_body.dart';

class ExamReviewView extends StatelessWidget {
  const ExamReviewView({super.key, required this.examId});

  final String examId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ExamReviewViewmodel>(
      create: (_) => getIt<ExamReviewViewmodel>()
        ..onEvent(GetExamReviewEvent(examId)),
      child: Scaffold(
        appBar: AppBar(
          centerTitle: false,
          titleSpacing: 0,
          leading: const BackButton(),
          title:  Text(AppConstants.answers),
        ),
        body: const ExamReviewViewBody(),
      ),
    );
  }
}