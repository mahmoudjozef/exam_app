import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/profile/data/models/dto/change_password_request.dart';
import 'package:exam_app/features/profile/data/models/dto/edit_profile_request.dart';
import 'package:exam_app/features/profile/domain/entities/change_password_entity.dart';
import 'package:exam_app/features/profile/domain/entities/logout_entity.dart';
import 'package:exam_app/features/profile/domain/entities/profile_entity.dart';

abstract interface class ProfileRepo {
  Future<BaseResponse<ProfileEntity>> getProfileData();
  Future<BaseResponse<ProfileEntity>> eidtProfileData(
    EditProfileRequest request,
  );
  Future<BaseResponse<LogoutEntity>> logOut();

  Future<BaseResponse<ChangePasswordEntity>> changePassword(
    ChangePasswordRequest request,
  );
}
