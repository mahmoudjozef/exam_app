import 'package:exam_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileAvatar extends StatelessWidget {
  final VoidCallback? onCameraTap;

  const ProfileAvatar({super.key, this.onCameraTap});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        CircleAvatar(
          radius: 45.r,
          backgroundColor: Colors.grey.shade300,
          child: Icon(
            Icons.person,
            size: 50.r,
            color: Colors.grey.shade700,
          ),
        ),

        Positioned(
          bottom: 0,
          right: 0,
          child: Container(
            padding: EdgeInsets.all(6.r),
            decoration: BoxDecoration(
              color:  AppColors.avatarBackground,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(
              Icons.camera_alt_outlined,
              color: Colors.white,
              size: 18.r,
            ),
          ),
        ),
      ],
    );
  }
}
