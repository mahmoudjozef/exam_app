import 'package:exam_app/core/constants/app_constants.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';

@module
abstract class HiveModule {
  @preResolve
  @lazySingleton
  Future<Box> get examResultsBox => Hive.openBox(AppConstants.examResultsBox);
}