import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/profile/domain/entities/profile_entity.dart';
import 'package:exam_app/features/profile/domain/usecases/get_profile_data_usecase.dart';
import 'package:exam_app/features/profile/presentation/cubit/profile/profile_event.dart';
import 'package:exam_app/features/profile/presentation/cubit/profile/profile_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ProfileViewModel extends Cubit<ProfileState> {
  GetProfileDataUsecase _getProfileDataUsecase;
  ProfileViewModel(this._getProfileDataUsecase) : super(ProfileState());

  Future<void> _getProfileData() async {
    //emit --> loding
    emit(state.copyWith(profileData: BaseState(isLoading: true)));
    final BaseResponse<ProfileEntity> responce = await _getProfileDataUsecase();
    switch (responce) {
      case SuccessBaseResponse<ProfileEntity>():
        //emit state.copyWith.... () success
        emit(state.copyWith(profileData: BaseState(data: responce.data)));
      case ErrorBaseResponse<ProfileEntity>():
        //emit state.copyWith.... () error
        emit(
          state.copyWith(
            profileData: BaseState(errorMessage: responce.errorMessage),
          ),
        );
    }
  }

  void onEvent(ProfileEvent event) {
    switch (event) {
      case GetUserData():
        _getProfileData();
    }
  }
}
