import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/profile/domain/entities/logout_entity.dart';
import 'package:exam_app/features/profile/domain/entities/profile_entity.dart';
import 'package:exam_app/features/profile/domain/usecases/get_profile_data_usecase.dart';
import 'package:exam_app/features/profile/domain/usecases/logout_use_case.dart';
import 'package:exam_app/features/profile/presentation/cubit/profile/profile_event.dart';
import 'package:exam_app/features/profile/presentation/cubit/profile/profile_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ProfileViewModel extends Cubit<ProfileState> {
  final GetProfileDataUsecase _getProfileDataUsecase;
  final LogoutUseCase _logoutUseCase;

  ProfileViewModel(this._getProfileDataUsecase, this._logoutUseCase)
    : super(const ProfileState());

  Future<void> _getProfileData() async {
    emit(state.copyWith(profileData: const BaseState(isLoading: true)));
    final BaseResponse<ProfileEntity> responce = await _getProfileDataUsecase();
    switch (responce) {
      case SuccessBaseResponse<ProfileEntity>():
        emit(state.copyWith(profileData: BaseState(data: responce.data)));
      case ErrorBaseResponse<ProfileEntity>():
        emit(
          state.copyWith(
            profileData: BaseState(errorMessage: responce.errorMessage),
          ),
        );
    }
  }

  Future<void> _logOut() async {
    emit(state.copyWith(logoutState: const BaseState(isLoading: true)));
    final BaseResponse<LogoutEntity> response = await _logoutUseCase();
    switch (response) {
      case SuccessBaseResponse<LogoutEntity>():
        emit(state.copyWith(logoutState: BaseState(data: response.data)));
      case ErrorBaseResponse<LogoutEntity>():
        emit(
          state.copyWith(
            logoutState: BaseState(errorMessage: response.errorMessage),
          ),
        );
    }
  }

  void onEvent(ProfileEvent event) {
    switch (event) {
      case GetUserData():
        _getProfileData();
      case LogOutEvent():
        _logOut();
    }
  }
}