import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/profile/domain/entities/profile_entity.dart';
import 'package:exam_app/features/profile/domain/repositories/profile_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetProfileDataUsecase {
  final ProfileRepo _profileRepo;
  GetProfileDataUsecase(this._profileRepo);
  Future<BaseResponse<ProfileEntity>> call() {
    return _profileRepo.getProfileData();
  }
}
