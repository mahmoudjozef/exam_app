import 'package:exam_app/core/constants/app_constants.dart';
import 'package:exam_app/features/exams/data/models/local/exam_history_local_model.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';

@module
abstract class HiveModule {
  @preResolve
  @lazySingleton
  Future<Box<List>> get examResultsBox =>
      Hive.openBox<List>(AppConstants.examResultsBox);

  @preResolve
  @lazySingleton
  Future<Box<ExamHistoryLocalModel>> get examHistoryBox =>
      Hive.openBox<ExamHistoryLocalModel>(AppConstants.examHistoryBox);
}
