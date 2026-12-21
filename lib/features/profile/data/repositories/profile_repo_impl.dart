import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/core/auth/token_manager.dart';
import 'package:exam_app/features/profile/data/datasource/remote/profile_remote_datasource.dart';
import 'package:exam_app/features/profile/data/models/dto/change_password_request.dart';
import 'package:exam_app/features/profile/data/models/dto/edit_profile_request.dart';
import 'package:exam_app/features/profile/data/models/responses/change_password_response.dart';
import 'package:exam_app/features/profile/data/models/responses/logout_response.dart';
import 'package:exam_app/features/profile/data/models/responses/profile_response.dart';
import 'package:exam_app/features/profile/domain/entities/change_password_entity.dart';
import 'package:exam_app/features/profile/domain/entities/logout_entity.dart';
import 'package:exam_app/features/profile/domain/entities/profile_entity.dart';
import 'package:exam_app/features/profile/domain/repositories/profile_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ProfileRepo)
class ProfileRepoImpl implements ProfileRepo {
  final ProfileRemoteDatasource profileRemoteDatasource;
  final TokenManager tokenManager;
  ProfileRepoImpl(this.profileRemoteDatasource, this.tokenManager);

  @override
  Future<BaseResponse<ProfileEntity>> getProfileData() async {
    final result = await profileRemoteDatasource.getProfileData();
    switch (result) {
      case SuccessBaseResponse<ProfileResponse>():
        return SuccessBaseResponse(data: result.data.toDomain());
      case ErrorBaseResponse<ProfileResponse>():
        return ErrorBaseResponse.fromErrorMessage(result.errorMessage);
    }
  }

  @override
  Future<BaseResponse<ProfileEntity>> editProfileData(
    EditProfileRequest request,
  ) async {
    final result = await profileRemoteDatasource.editProfileData(request);
    switch (result) {
      case SuccessBaseResponse<ProfileResponse>():
        return SuccessBaseResponse(data: result.data.toDomain());
      case ErrorBaseResponse<ProfileResponse>():
        return ErrorBaseResponse(error: result.errorMessage);
    }
  }

  @override
  Future<BaseResponse<ChangePasswordEntity>> changePassword(
    ChangePasswordRequest request,
  ) async {
    final result = await profileRemoteDatasource.changePassword(request);
    switch (result) {
      case SuccessBaseResponse<ChangePasswordResponse>():
        final token = result.data.token;
        if (token != null && token.isNotEmpty) {
          tokenManager.saveCurrentToken(token);
        }
        return SuccessBaseResponse(data: result.data.toDomain());
      case ErrorBaseResponse<ChangePasswordResponse>():
        return ErrorBaseResponse(error: result.errorMessage);
    }
  }

  @override
  Future<BaseResponse<LogoutEntity>> logOut() async {
    final result = await profileRemoteDatasource.logout();
    switch (result) {
      case SuccessBaseResponse<LogoutResponse>():
        tokenManager.clearCurrentToken();
        return SuccessBaseResponse(data: result.data.toDomain());
      case ErrorBaseResponse<LogoutResponse>():
        return ErrorBaseResponse(error: result.errorMessage);
    }
  }
}
