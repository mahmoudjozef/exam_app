import 'package:exam_app/features/exams/presentation/widgets/subjects_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_text_styles.dart';
import 'custom_search_field.dart';


class ExploreViewBody extends StatelessWidget {
  const ExploreViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 16.h),
          Text(AppConstants.surveyTitle, style: AppTextStyles.medium20Primary),
          SizedBox(height: 24.h),
          const CustomSearchField(hint: AppConstants.searchHint),
          SizedBox(height: 40.h),
          Text(AppConstants.browseBySubject, style: AppTextStyles.medium18Black),
          SizedBox(height: 24.h),
          const SubjectsList(),
          SizedBox(height: 24.h),
        ],
      ),
    );
  }
}