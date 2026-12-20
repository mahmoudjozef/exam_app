import 'package:exam_app/config/di/di.dart';
import 'package:exam_app/demo/mock_auth_remote_datasource.dart';
import 'package:exam_app/demo/mock_exam_remote_datasource.dart';
import 'package:exam_app/demo/mock_profile_remote_datasource.dart';
import 'package:exam_app/features/auth/data/datasources/remote/auth_remote_datasource.dart';
import 'package:exam_app/features/exams/data/datasources/remote/exam_remote_datasource.dart';
import 'package:exam_app/features/profile/data/datasource/remote/profile_remote_datasource.dart';

/// true only when built/run with: --dart-define=DEMO=true
const bool isDemoMode = bool.fromEnvironment('DEMO', defaultValue: false);

/// Replaces the 3 real (API) datasources with mock ones.
/// Everything above them (repos, usecases, cubits, token, splash) stays real.
void registerDemoDependencies() {
  _swap<AuthRemoteDatasource>(() => MockAuthRemoteDatasource());
  _swap<ExamRemoteDatasource>(() => MockExamRemoteDatasource());
  _swap<ProfileRemoteDatasource>(() => MockProfileRemoteDatasource());
}

void _swap<T extends Object>(T Function() factory) {
  if (getIt.isRegistered<T>()) {
    getIt.unregister<T>();
  }
  getIt.registerFactory<T>(factory);
}