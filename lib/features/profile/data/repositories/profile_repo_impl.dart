import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/profile/data/datasource/remote/profile_remote_datasource.dart';
import 'package:exam_app/features/profile/data/models/dto/edit_profile_request.dart';
import 'package:exam_app/features/profile/data/models/responses/profile_response.dart';
import 'package:exam_app/features/profile/domain/entities/profile_entity.dart';
import 'package:exam_app/features/profile/domain/repositories/profile_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ProfileRepo)
class ProfileRepoImpl implements ProfileRepo {
  final ProfileRemoteDatasource profileRemoteDatasource;

  ProfileRepoImpl(this.profileRemoteDatasource);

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
  Future<BaseResponse<ProfileEntity>> eidtProfileData(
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
}
