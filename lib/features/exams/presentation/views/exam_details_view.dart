import 'package:flutter/material.dart';

import '../../../auth/presentation/widgets/custom_app_bar.dart';
import '../widgets/exam_details_view_body.dart';
import 'exam_details_args.dart';

class ExamDetailsView extends StatelessWidget {
  const ExamDetailsView({super.key, required this.args});

  final ExamDetailsArgs args;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: ''),
      body: SafeArea(child: ExamDetailsViewBody(args: args)),
    );
  }
}