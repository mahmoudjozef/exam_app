import 'package:exam_app/core/constants/app_constants.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';

@module
abstract class HiveModule {
  @preResolve
  @lazySingleton
  Future<Box<List>> get examResultsBox =>
      Hive.openBox<List>(AppConstants.examResultsBox);
}