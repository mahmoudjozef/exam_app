import 'package:flutter/material.dart';

import '../../../../../core/constants/app_constants.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';

class HomeBottomNavBar extends StatelessWidget {
  const HomeBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: onTap,
      backgroundColor:AppColors.offWhite,
      indicatorColor: AppColors.primaryColor.withValues(alpha: 0.18),
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        return states.contains(WidgetState.selected)
            ? AppTextStyles.semiBold12Primary
            : AppTextStyles.semiBold12Primary.copyWith(
          color: AppColors.grayColor,
        );
      }),
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined, color: AppColors.grayColor),
          selectedIcon: Icon(Icons.home, color: AppColors.primaryColor),
          label: AppConstants.exploreTab,
        ),
        NavigationDestination(
          icon: Icon(Icons.assignment_outlined, color: AppColors.grayColor),
          selectedIcon: Icon(
            Icons.assignment,
            color: AppColors.primaryColor,
          ),
          label: AppConstants.resultTab,
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline, color: AppColors.grayColor),
          selectedIcon: Icon(Icons.person, color: AppColors.primaryColor),
          label: AppConstants.profileTab,
        ),
      ],
    );
  }
}