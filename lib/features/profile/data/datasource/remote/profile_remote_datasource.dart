import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/profile/data/models/dto/change_password_request.dart';
import 'package:exam_app/features/profile/data/models/dto/edit_profile_request.dart';
import 'package:exam_app/features/profile/data/models/responses/change_password_response.dart';
import 'package:exam_app/features/profile/data/models/responses/logout_response.dart';
import 'package:exam_app/features/profile/data/models/responses/profile_response.dart';

abstract interface class ProfileRemoteDatasource {
  Future<BaseResponse<ProfileResponse>> getProfileData();
  Future<BaseResponse<ProfileResponse>> editProfileData(EditProfileRequest request);
   Future<BaseResponse<ChangePasswordResponse>> changePassword(ChangePasswordRequest request);
    Future<BaseResponse<LogoutResponse>> logout();
}
