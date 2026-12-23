import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/config/base_responce/safe_api_call.dart';
import 'package:exam_app/features/profile/api/api_client/profile_api_client.dart';
import 'package:exam_app/features/profile/data/datasource/remote/profile_remote_datasource.dart';
import 'package:exam_app/features/profile/data/models/dto/change_password_request.dart';
import 'package:exam_app/features/profile/data/models/dto/edit_profile_request.dart';
import 'package:exam_app/features/profile/data/models/responses/change_password_response.dart';
import 'package:exam_app/features/profile/data/models/responses/logout_response.dart';
import 'package:exam_app/features/profile/data/models/responses/profile_response.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ProfileRemoteDatasource)
class ProfileRemoteDatasourceImpl implements ProfileRemoteDatasource {
  ProfileApiClient apiClient;
  ProfileRemoteDatasourceImpl(this.apiClient);
  @override
  Future<BaseResponse<ProfileResponse>> getProfileData() {
    return safeApiCall(() => apiClient.getProfileData());
  }

  @override
  Future<BaseResponse<ProfileResponse>> editProfileData(
    EditProfileRequest request,
  ) {
    return safeApiCall(() => apiClient.editProfileData(request));
  }

  @override
  Future<BaseResponse<ChangePasswordResponse>> changePassword(
    ChangePasswordRequest request,
  ) {
    return safeApiCall(() => apiClient.changePassword(request));
  }

  @override
  Future<BaseResponse<LogoutResponse>> logout() {
    return safeApiCall(() => apiClient.logout());
  }
}
