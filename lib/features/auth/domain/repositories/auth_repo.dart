import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/auth/domain/entities/forget_password_entity.dart';
import 'package:exam_app/features/auth/domain/entities/reset_password_entity.dart';
import 'package:exam_app/features/auth/domain/entities/verify_reset_code_entity.dart';
import 'package:exam_app/features/auth/data/models/dto/login_request_model.dart';
import 'package:exam_app/features/auth/data/models/responses/signup_request_model.dart';
import 'package:exam_app/features/auth/domain/entities/user_entity.dart';

abstract interface class AuthRepo {
  Future<BaseResponse<UserEntity>> signup(SignupRequest request);
  Future<BaseResponse<UserEntity>> login(LoginRequestModel request, bool rememberMe);
  Future<BaseResponse<ForgetPasswordEntity>> forgetPassword({
    required String email,
  });

  Future<BaseResponse<VerifyResetCodeEntity>> verifyResetCode({
    required String code,
  });


  Future<BaseResponse<ResetPasswordEntity>>resetPassword(String newPassword , String email);
}
