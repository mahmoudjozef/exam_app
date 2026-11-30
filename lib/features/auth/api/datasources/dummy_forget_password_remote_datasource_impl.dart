import 'package:injectable/injectable.dart';

import '../../../../config/base_responce/base_responce.dart';
import '../../data/models/forget_password_response_model.dart';
import '../../data/models/reset_password_response_model.dart';
import '../../data/models/verify_reset_code_response_model.dart';
import '../../data/datasources/remote/forget_password_remote_datasource.dart';

@LazySingleton(as: ForgetPasswordRemoteDatasource)
class DummyForgetPasswordRemoteDataSourceImpl
    implements ForgetPasswordRemoteDatasource {
  static const String _validResetCode = '2005';

  @override
  Future<BaseResponse<ForgetPasswordResponseModel>>
  forgetPasswordDataSource(String email) async {
    return SuccessBaseResponse(
     data:  ForgetPasswordResponseModel(
        message: 'Reset code sent successfully',
      ),
    );
  }

  @override
  Future<BaseResponse<VerifyResetCodeResponseModel>>
  verifyResetCodeModel(String code) async {
    if (code == _validResetCode) {
      return SuccessBaseResponse(
        data: VerifyResetCodeResponseModel(
          status: 'success',
          message: 'Reset code verified successfully',
        ),
      );
    }

    return ErrorBaseResponse<VerifyResetCodeResponseModel>
        .fromErrorMessage('Invalid verification code');
  }

  @override
  Future<BaseResponse<ResetPasswordResponseModel>>
  resetPassword(String newPassword, String email) async {
    return SuccessBaseResponse(
      data: ResetPasswordResponseModel(
        message: 'Password reset successfully',
      ),
    );
  }
}