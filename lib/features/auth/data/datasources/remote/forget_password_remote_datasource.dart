import '../../../../../config/base_responce/base_responce.dart';
import '../../models/forget_password_response_model.dart';
import '../../models/reset_password_response_model.dart';
import '../../models/verify_reset_code_response_model.dart';

abstract interface class ForgetPasswordRemoteDatasource {
  Future<BaseResponse<ForgetPasswordResponseModel>>
  forgetPasswordDataSource(String email);

  Future<BaseResponse<VerifyResetCodeResponseModel>>
  verifyResetCodeModel(String code);

  Future<BaseResponse<ResetPasswordResponseModel>>
  resetPassword(String newPassword, String email);
}