import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/widgets/custom_button.dart';
import '../views/exam_details_args.dart';
import 'exam_details_header.dart';
import 'instructions_list.dart';


class ExamDetailsViewBody extends StatelessWidget {
  const ExamDetailsViewBody({super.key, required this.args});

  final ExamDetailsArgs args;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: ExamDetailsHeader(
              subjectTitle: args.subjectTitle,
              examTitle: args.examTitle,
              questionsCount: args.questionsCount,
              durationInMinutes: args.durationInMinutes,
            ),
          ),
          SizedBox(height: 16.h),
          const Divider(height: 1, thickness: 1),
          SizedBox(height: 24.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              children: [
                const InstructionsList(),
                SizedBox(height: 40.h),
                CustomButton(text: AppConstants.startButton, onPressed: () {
                  context.push(AppConstants.examPath , extra: args.examId);
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}