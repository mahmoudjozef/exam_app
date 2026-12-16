import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/profile/data/models/dto/edit_profile_request.dart';
import 'package:exam_app/features/profile/domain/entities/profile_entity.dart';

abstract interface class ProfileRepo {
  Future<BaseResponse<ProfileEntity>> getProfileData();
  Future<BaseResponse<ProfileEntity>> eidtProfileData(
    EditProfileRequest request,
  );
}
