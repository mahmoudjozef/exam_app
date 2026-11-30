
import 'dart:developer';

import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/core/auth/token_manager.dart';
import 'package:exam_app/features/auth/data/datasources/local/auth_local_datasource.dart';
import 'package:exam_app/features/auth/data/datasources/remote/auth_remote_datasource.dart';
import 'package:exam_app/features/auth/data/datasources/remote/forget_password_remote_datasource.dart';
import 'package:exam_app/features/auth/data/models/dto/login_request_model.dart';
import 'package:exam_app/features/auth/data/models/responses/auth_response_model.dart';
import 'package:exam_app/features/auth/data/models/responses/signup_request_model.dart';
import 'package:exam_app/features/auth/data/models/forget_password_response_model.dart';
import 'package:exam_app/features/auth/data/models/reset_password_response_model.dart';
import 'package:exam_app/features/auth/data/models/verify_reset_code_response_model.dart';
import 'package:exam_app/features/auth/domain/entities/user_entity.dart';
import 'package:exam_app/features/auth/domain/entities/forget_password_entity.dart';
import 'package:exam_app/features/auth/domain/entities/reset_password_entity.dart';
import 'package:exam_app/features/auth/domain/entities/verify_reset_code_entity.dart';
import 'package:exam_app/features/auth/domain/repositories/auth_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: AuthRepo)
class AuthRepoImpl implements AuthRepo {
  final AuthRemoteDatasource authRemoteDatasource;
  final AuthLocalDatasource authLocalDatasource;
  final ForgetPasswordRemoteDatasource forgetPasswordRemoteDatasource;
  final TokenManager tokenManager;

  AuthRepoImpl(
      this.authRemoteDatasource,
      this.tokenManager,
      this.authLocalDatasource,
      this.forgetPasswordRemoteDatasource,
      );

  // Signup
  @override
  Future<BaseResponse<UserEntity>> signup(SignupRequest request) async {
    final result = await authRemoteDatasource.signup(request);

    switch (result) {
      case SuccessBaseResponse<AuthResponse>():
        final userEntity = result.data.user.toDomain();
        return SuccessBaseResponse<UserEntity>(data: userEntity);

      case ErrorBaseResponse<AuthResponse>():
        return ErrorBaseResponse<UserEntity>.fromErrorMessage(
          result.errorMessage,
        );
    }
  }

  // Login
  @override
  Future<BaseResponse<UserEntity>> login(
      LoginRequestModel request,
      bool rememberMe,
      ) async {
    final result = await authRemoteDatasource.login(request);

    switch (result) {
      case SuccessBaseResponse<AuthResponse>():
        final token = result.data.token;

        if (token.isNotEmpty) {
          tokenManager.saveCurrentToken(token);

          if (rememberMe) {
            await authLocalDatasource.saveToken(token);
          } else {
            await authLocalDatasource.clearToken();
          }
        }

        final userEntity = result.data.user.toDomain();
        return SuccessBaseResponse(data: userEntity);

      case ErrorBaseResponse<AuthResponse>():
        return ErrorBaseResponse<UserEntity>.fromErrorMessage(
          result.errorMessage,
        );
    }
  }

  // Forget Password
  @override
  Future<BaseResponse<ForgetPasswordEntity>> forgetPassword({
    required String email,
  }) async {
    final response = await forgetPasswordRemoteDatasource
        .forgetPasswordDataSource(email);

    switch (response) {
      case SuccessBaseResponse<ForgetPasswordResponseModel>():
        final model = response.data;
        return SuccessBaseResponse<ForgetPasswordEntity>(
          data: model.toEntity(),
        );

      case ErrorBaseResponse<ForgetPasswordResponseModel>():
        return ErrorBaseResponse<ForgetPasswordEntity>.fromErrorMessage(
          response.errorMessage,
        );
    }
  }

  // Verify Reset Code
  @override
  Future<BaseResponse<VerifyResetCodeEntity>> verifyResetCode({
    required String code,
  }) async {
    final response =
    await forgetPasswordRemoteDatasource.verifyResetCodeModel(code);

    switch (response) {
      case SuccessBaseResponse<VerifyResetCodeResponseModel>():
        return SuccessBaseResponse<VerifyResetCodeEntity>(
          data: response.data.toEntity(),
        );

      case ErrorBaseResponse<VerifyResetCodeResponseModel>():
        return ErrorBaseResponse<VerifyResetCodeEntity>.fromErrorMessage(
          response.errorMessage,
        );
    }
  }

  // Reset Password
  @override
  Future<BaseResponse<ResetPasswordEntity>> resetPassword(
      String newPassword,
      String email,
      ) async {
    final result = await forgetPasswordRemoteDatasource.resetPassword(
      newPassword,
      email,
    );

    switch (result) {
      case SuccessBaseResponse<ResetPasswordResponseModel>():
        return SuccessBaseResponse<ResetPasswordEntity>(
          data: result.data.toEntity(),
        );

      case ErrorBaseResponse<ResetPasswordResponseModel>():
        return ErrorBaseResponse<ResetPasswordEntity>.fromErrorMessage(
          result.errorMessage,
        );
    }
  }
}
