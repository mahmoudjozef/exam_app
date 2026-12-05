import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/theme/app_text_styles.dart';

class SubjectCard extends StatelessWidget {
  const SubjectCard({
    super.key,
    required this.title,
    required this.imagePath,
    this.onTap,
  });

  final String title;
  final String imagePath;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).scaffoldBackgroundColor,
      elevation: 3,
      shadowColor: Colors.black26,
      borderRadius: BorderRadius.circular(12.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Container(
          height: 80.h,
          padding: EdgeInsets.symmetric(horizontal: 28.w),
          child: Row(
            children: [
              Image.network(imagePath, width: 48.w, height: 48.h),
              SizedBox(width: 16.w),
              Text(title, style: AppTextStyles.regular16Black),
            ],
          ),
        ),
      ),
    );
  }
}