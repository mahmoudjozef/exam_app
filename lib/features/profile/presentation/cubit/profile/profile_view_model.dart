import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/profile/domain/entities/profile_entity.dart';
import 'package:exam_app/features/profile/domain/usecases/get_profile_data_usecase.dart';

class ProfileViewModel {
  GetProfileDataUsecase _getProfileDataUsecase;
  ProfileViewModel(this._getProfileDataUsecase);
  Future<void> _getProfileData() async {
    //emit --> loding 
    final BaseResponse<ProfileEntity> responce = await _getProfileDataUsecase();
    switch (responce) {
      case SuccessBaseResponse<ProfileEntity>():
         //emit state.copyWith.... () success 
      case ErrorBaseResponse<ProfileEntity>():
          //emit state.copyWith.... () error 
    }
  }
}
