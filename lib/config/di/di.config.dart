// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:hive_ce_flutter/hive_flutter.dart' as _i919;
import 'package:injectable/injectable.dart' as _i526;

import '../../core/auth/token_manager.dart' as _i220;
import '../../core/storage/storage_module%20.dart' as _i612;
import '../../features/auth/api/api_client/auth_api_client.dart' as _i824;
import '../../features/auth/api/datasources/auth_local_datasource_impl.dart'
    as _i89;
import '../../features/auth/api/datasources/auth_remote_datasource_impl.dart'
    as _i284;
import '../../features/auth/api/datasources/dummy_forget_password_remote_datasource_impl.dart'
    as _i146;
import '../../features/auth/data/datasources/local/auth_local_datasource.dart'
    as _i814;
import '../../features/auth/data/datasources/remote/auth_remote_datasource.dart'
    as _i1022;
import '../../features/auth/data/datasources/remote/forget_password_remote_datasource.dart'
    as _i205;
import '../../features/auth/data/repositories/auth_repo_impl.dart' as _i662;
import '../../features/auth/domain/repositories/auth_repo.dart' as _i723;
import '../../features/auth/domain/usecases/forget_password_use_case.dart'
    as _i591;
import '../../features/auth/domain/usecases/login_usecase.dart' as _i188;
import '../../features/auth/domain/usecases/resend_code_use_case.dart' as _i470;
import '../../features/auth/domain/usecases/reset_password_use_case.dart'
    as _i825;
import '../../features/auth/domain/usecases/signup_usecase.dart' as _i58;
import '../../features/auth/domain/usecases/verify_reset_code_use_case.dart'
    as _i948;
import '../../features/auth/presentation/cubit/forget_password/forget_password_cubit.dart'
    as _i817;
import '../../features/auth/presentation/cubit/login/login_viewmodel.dart'
    as _i590;
import '../../features/auth/presentation/cubit/reset_code/verify_reset_code_cubit.dart'
    as _i571;
import '../../features/auth/presentation/cubit/reset_password/reset_password_cubit.dart'
    as _i260;
import '../../features/auth/presentation/cubit/signup/signup_viewmodel.dart'
    as _i736;
import '../../features/exams/api/api_client/exam_api_client.dart' as _i603;
import '../../features/exams/api/datasources/exam_remote_datasource_impl.dart'
    as _i362;
import '../../features/exams/data/datasources/local/exam_result_local_datasource.dart'
    as _i354;
import '../../features/exams/data/datasources/local/exam_result_local_datasource_impl.dart'
    as _i355;
import '../../features/exams/data/datasources/remote/exam_remote_datasource.dart'
    as _i121;
import '../../features/exams/data/models/local/exam_history_local_model.dart'
    as _i356;
import '../../features/exams/domain/usecases/save_exam_history_usecase.dart'
    as _i357;
import '../../features/exams/domain/usecases/get_exam_history_usecase.dart'
    as _i358;
import '../../features/exams/data/repositories/exam_repo_impl.dart' as _i52;
import '../../features/exams/domain/repositories/exam_repo.dart' as _i1026;
import '../../features/exams/domain/usecases/check_questions_usecase.dart'
    as _i988;
import '../../features/exams/domain/usecases/get_all_exams_on_subject_usecase.dart'
    as _i300;
import '../../features/exams/domain/usecases/get_all_subjects_usecase.dart'
    as _i294;
import '../../features/exams/domain/usecases/get_exam_review_use_case.dart'
    as _i453;
import '../../features/exams/domain/usecases/questions_usecase.dart' as _i452;
import '../../features/exams/domain/usecases/save_exam_review_usecase.dart'
    as _i307;
import '../../features/exams/presentation/cubit/exam_review/exam_review_view_model.dart'
    as _i398;
import '../../features/exams/presentation/cubit/get_all_exams_on_subject/get_all_exams_on_subject_cubit.dart'
    as _i57;
import '../../features/exams/presentation/cubit/get_all_subjects/get_all_subjects_cubit.dart'
    as _i267;
import '../../features/exams/presentation/cubit/questions/exam_viewmodel.dart'
    as _i611;
import '../../features/exams/presentation/cubit/score/score_viewmodel.dart'
    as _i910;
import '../dio/dio_module.dart' as _i977;
import '../hive/hive_module.dart' as _i523;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final hiveModule = _$HiveModule();
    final storageModule = _$StorageModule();
    final dioModule = _$DioModule();
    await gh.lazySingletonAsync<_i919.Box<List>>(
      () => hiveModule.examResultsBox,
      preResolve: true,
    );
    await gh.lazySingletonAsync<_i919.Box<_i356.ExamHistoryLocalModel>>(
      () => hiveModule.examHistoryBox,
      preResolve: true,
    );
    gh.lazySingleton<_i220.TokenManager>(() => _i220.TokenManager());
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => storageModule.secureStorage,
    );
    gh.lazySingleton<_i205.ForgetPasswordRemoteDatasource>(
      () => _i146.DummyForgetPasswordRemoteDataSourceImpl(),
    );
    gh.factory<_i354.ExamResultLocalDataSource>(
      () => _i355.ExamResultLocalDataSourceImpl(
        gh<_i919.Box<List>>(),
        gh<_i919.Box<_i356.ExamHistoryLocalModel>>(),
      ),
    );
    gh.factory<_i814.AuthLocalDatasource>(
      () => _i89.AuthLocalDatasourceImpl(gh<_i558.FlutterSecureStorage>()),
    );
    gh.singleton<_i361.Dio>(
      () => dioModule.dio(
        gh<_i220.TokenManager>(),
        gh<_i814.AuthLocalDatasource>(),
      ),
    );
    gh.lazySingleton<_i824.AuthApiClient>(
      () => _i824.AuthApiClient(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i603.ExamApiClient>(
      () => _i603.ExamApiClient(gh<_i361.Dio>()),
    );
    gh.factory<_i121.ExamRemoteDatasource>(
      () => _i362.ExamRemoteDatasourceImpl(gh<_i603.ExamApiClient>()),
    );
    gh.factory<_i1022.AuthRemoteDatasource>(
      () => _i284.AuthRemoteDatasourceImpl(gh<_i824.AuthApiClient>()),
    );
    gh.factory<_i1026.ExamRepo>(
      () => _i52.ExamRepoImpl(
        gh<_i121.ExamRemoteDatasource>(),
        gh<_i354.ExamResultLocalDataSource>(),
      ),
    );
    gh.factory<_i988.CheckGetQuestionsUseCase>(
      () => _i988.CheckGetQuestionsUseCase(gh<_i1026.ExamRepo>()),
    );
    gh.factory<_i357.SaveExamHistoryUseCase>(
      () => _i357.SaveExamHistoryUseCase(gh<_i1026.ExamRepo>()),
    );
    gh.factory<_i358.GetExamHistoryUseCase>(
      () => _i358.GetExamHistoryUseCase(gh<_i1026.ExamRepo>()),
    );
    gh.factory<_i453.GetExamReviewUseCase>(
      () => _i453.GetExamReviewUseCase(gh<_i1026.ExamRepo>()),
    );
    gh.factory<_i452.GetQuestionsUseCase>(
      () => _i452.GetQuestionsUseCase(gh<_i1026.ExamRepo>()),
    );
    gh.factory<_i307.SaveExamReviewUseCase>(
      () => _i307.SaveExamReviewUseCase(gh<_i1026.ExamRepo>()),
    );
    gh.factory<_i398.ExamReviewViewmodel>(
      () => _i398.ExamReviewViewmodel(gh<_i453.GetExamReviewUseCase>()),
    );
    gh.factory<_i723.AuthRepo>(
      () => _i662.AuthRepoImpl(
        gh<_i1022.AuthRemoteDatasource>(),
        gh<_i220.TokenManager>(),
        gh<_i814.AuthLocalDatasource>(),
        gh<_i205.ForgetPasswordRemoteDatasource>(),
      ),
    );
    gh.factory<_i300.GetAllExamsOnSubjectUseCase>(
      () => _i300.GetAllExamsOnSubjectUseCase(gh<_i1026.ExamRepo>()),
    );
    gh.factory<_i294.GetAllSubjectsUseCase>(
      () => _i294.GetAllSubjectsUseCase(gh<_i1026.ExamRepo>()),
    );
    gh.factory<_i611.ExamViewmodel>(
      () => _i611.ExamViewmodel(
        gh<_i452.GetQuestionsUseCase>(),
        gh<_i307.SaveExamReviewUseCase>(),
      ),
    );
    gh.factory<_i910.ScoreViewmodel>(
      () => _i910.ScoreViewmodel(
        gh<_i988.CheckGetQuestionsUseCase>(),
        gh<_i357.SaveExamHistoryUseCase>(),
      ),
    );
    gh.factory<_i57.GetAllExamsOnSubjectCubit>(
      () => _i57.GetAllExamsOnSubjectCubit(
        gh<_i300.GetAllExamsOnSubjectUseCase>(),
      ),
    );
    gh.factory<_i267.GetAllSubjectsCubit>(
      () => _i267.GetAllSubjectsCubit(gh<_i294.GetAllSubjectsUseCase>()),
    );
    gh.factory<_i591.ForgetPasswordUseCase>(
      () => _i591.ForgetPasswordUseCase(gh<_i723.AuthRepo>()),
    );
    gh.factory<_i188.LoginUsecase>(
      () => _i188.LoginUsecase(gh<_i723.AuthRepo>()),
    );
    gh.factory<_i470.ResendCodeUseCase>(
      () => _i470.ResendCodeUseCase(gh<_i723.AuthRepo>()),
    );
    gh.factory<_i825.ResetPasswordUseCase>(
      () => _i825.ResetPasswordUseCase(gh<_i723.AuthRepo>()),
    );
    gh.factory<_i58.SignupUsecase>(
      () => _i58.SignupUsecase(gh<_i723.AuthRepo>()),
    );
    gh.factory<_i948.VerifyResetCodeUseCase>(
      () => _i948.VerifyResetCodeUseCase(gh<_i723.AuthRepo>()),
    );
    gh.factory<_i736.SignupViewmodel>(
      () => _i736.SignupViewmodel(gh<_i58.SignupUsecase>()),
    );
    gh.factory<_i817.ForgetPasswordCubit>(
      () => _i817.ForgetPasswordCubit(gh<_i591.ForgetPasswordUseCase>()),
    );
    gh.factory<_i571.VerifyResetCodeCubit>(
      () => _i571.VerifyResetCodeCubit(
        gh<_i948.VerifyResetCodeUseCase>(),
        gh<_i470.ResendCodeUseCase>(),
      ),
    );
    gh.factory<_i590.LoginViewmodel>(
      () => _i590.LoginViewmodel(gh<_i188.LoginUsecase>()),
    );
    gh.factory<_i260.ResetPasswordCubit>(
      () => _i260.ResetPasswordCubit(gh<_i825.ResetPasswordUseCase>()),
    );
    return this;
  }
}

class _$HiveModule extends _i523.HiveModule {}

class _$StorageModule extends _i612.StorageModule {}

class _$DioModule extends _i977.DioModule {}
