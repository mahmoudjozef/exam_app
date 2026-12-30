import 'dart:math' as math;

import 'package:exam_app/config/di/di.dart';
import 'package:exam_app/core/theme/app_theme.dart';
import 'package:exam_app/demo/demo_mode.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/routing/app_router.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'hive/hive_registrar.g.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapters();
  await configureDependencies();
  if (isDemoMode)
    registerDemoDependencies(); // only with --dart-define=DEMO=true
  runApp(const ExamApp());
}

class ExamApp extends StatelessWidget {
  const ExamApp({super.key});

  @override
  Widget build(BuildContext context) {
    // On the web the browser window is much wider than a phone, so
    // ScreenUtil would scale everything up. Show the app in a phone-width frame.
    if (kIsWeb) return const _WebPhoneFrame();

    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => const _AppRouter(),
    );
  }
}

class _AppRouter extends StatelessWidget {
  const _AppRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: AppRouter.router,
    );
  }
}

/// Web only: centers the app in a phone-sized column (max 430px wide) and
/// tells ScreenUtil to use that width instead of the browser window width.
class _WebPhoneFrame extends StatelessWidget {
  const _WebPhoneFrame();

  static const double _maxWidth = 430;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = math.min(constraints.maxWidth, _maxWidth);
        final height = constraints.maxHeight;
        final frameData = MediaQuery.of(context)
            .copyWith(size: Size(width, height));

        ScreenUtil.configure(
          data: frameData,
          designSize: const Size(375, 812),
          splitScreenMode: true,
          minTextAdapt: true,
        );

        return ColoredBox(
          color: const Color(0xFFE9ECF1),
          child: Center(
            child: SizedBox(
              width: width,
              height: height,
              child: MediaQuery(data: frameData, child: const _AppRouter()),
            ),
          ),
        );
      },
    );
  }
}
