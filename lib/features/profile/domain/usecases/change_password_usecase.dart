import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/profile/data/models/dto/change_password_request.dart';
import 'package:exam_app/features/profile/domain/entities/change_password_entity.dart';
import 'package:exam_app/features/profile/domain/repositories/profile_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class ChangePasswordUseCase {
  final ProfileRepo _profileRepo;

  const ChangePasswordUseCase(this._profileRepo);

  Future<BaseResponse<ChangePasswordEntity>> call(
    ChangePasswordRequest request,
  ) {
    return _profileRepo.changePassword(request);
  }
}
