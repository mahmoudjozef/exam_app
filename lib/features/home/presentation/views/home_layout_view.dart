import 'package:exam_app/features/profile/presentation/views/profile_view.dart';
import 'package:flutter/material.dart';

import '../../../exams/presentation/views/explore_view.dart';
import '../widgets/home_bottom_nav_bar.dart';

class HomeLayoutView extends StatefulWidget {
  const HomeLayoutView({super.key});

  @override
  State<HomeLayoutView> createState() => _HomeLayoutViewState();
}

class _HomeLayoutViewState extends State<HomeLayoutView> {
  int _currentIndex = 0;

  // Placeholders for Result and Profile until their screens are ready
  static const _tabs = [ExploreView(), SizedBox.shrink(), ProfileView()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _tabs[_currentIndex],
      bottomNavigationBar: HomeBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}
