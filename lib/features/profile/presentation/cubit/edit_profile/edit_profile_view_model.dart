import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/profile/data/models/dto/edit_profile_request.dart';
import 'package:exam_app/features/profile/domain/entities/profile_entity.dart';
import 'package:exam_app/features/profile/domain/usecases/get_edit_profile_usecase.dart';
import 'package:exam_app/features/profile/presentation/cubit/edit_profile/edit_profile_event.dart';
import 'package:exam_app/features/profile/presentation/cubit/edit_profile/edit_profile_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class EditProfileViewModel extends Cubit<EditProfileState> {
  final GetEditProfileUsecase _getEditProfileUsecase;

  EditProfileViewModel(this._getEditProfileUsecase) : super(EditProfileState());

  Future<void> _getEditProfile(EditProfileRequest request) async {
    //emit-->loding
    emit(state.copyWith(profileData: BaseState(isLoading: true)));
    final BaseResponse<ProfileEntity> responce = await _getEditProfileUsecase
        .call(request);

    switch (responce) {
      case SuccessBaseResponse<ProfileEntity>():
        //emit-->Success
        emit(state.copyWith(profileData: BaseState(data: responce.data)));
      case ErrorBaseResponse<ProfileEntity>():
        //emit-->error
        emit(
          state.copyWith(
            profileData: BaseState(errorMessage: responce.errorMessage),
          ),
        );
    }
  }

  void onEvent(EditProfileEvent event) {
    switch (event) {
      case ChangeProfileData():
        _getEditProfile(
          EditProfileRequest(
            email: event.email,
            firstName: event.firstName,
            lastName: event.lastName,
            phone: event.phone,
            username: event.username,
          ),
        );
    }
  }
}
