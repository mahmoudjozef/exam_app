import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/profile/domain/entities/logout_entity.dart';
import 'package:exam_app/features/profile/domain/repositories/profile_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class LogoutUseCase {
  final ProfileRepo _profileRepo;

  const LogoutUseCase(this._profileRepo);

  Future<BaseResponse<LogoutEntity>> call() {
    return _profileRepo.logOut();
  }
}