import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/profile/data/models/dto/edit_profile_request.dart';
import 'package:exam_app/features/profile/data/models/responses/profile_response.dart';

abstract interface class ProfileRemoteDatasource {
  Future<BaseResponse<ProfileResponse>> getProfileData();
  Future<BaseResponse<ProfileResponse>> editProfileData(EditProfileRequest request);
}
