import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/profile/data/models/dto/edit_profile_request.dart';
import 'package:exam_app/features/profile/domain/entities/profile_entity.dart';
import 'package:exam_app/features/profile/domain/repositories/profile_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetEditProfileUsecase {
  final ProfileRepo _profileRepo;
  GetEditProfileUsecase(this._profileRepo);
  Future<BaseResponse<ProfileEntity>> call(EditProfileRequest request) {
    return _profileRepo.eidtProfileData(request);
  }
}
