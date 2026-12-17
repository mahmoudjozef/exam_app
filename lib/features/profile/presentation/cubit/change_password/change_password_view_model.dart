import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/profile/data/models/dto/change_password_request.dart';
import 'package:exam_app/features/profile/domain/entities/change_password_entity.dart';
import 'package:exam_app/features/profile/domain/usecases/change_password_usecase.dart';
import 'package:exam_app/features/profile/presentation/cubit/change_password/change_password_event.dart';
import 'package:exam_app/features/profile/presentation/cubit/change_password/change_password_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ChangePasswordViewModel extends Cubit<ChangePasswordState> {
  final ChangePasswordUseCase _changePasswordUseCase;

  ChangePasswordViewModel(this._changePasswordUseCase)
    : super(const ChangePasswordState());

  Future<void> _submitChangePassword(ChangePasswordRequest request) async {
    emit(state.copyWith(changePasswordState: const BaseState(isLoading: true)));
    final BaseResponse<ChangePasswordEntity> response =
        await _changePasswordUseCase.call(request);

    switch (response) {
      case SuccessBaseResponse<ChangePasswordEntity>():
        emit(
          state.copyWith(
            changePasswordState: BaseState(data: response.data),
          ),
        );
      case ErrorBaseResponse<ChangePasswordEntity>():
        emit(
          state.copyWith(
            changePasswordState: BaseState(errorMessage: response.errorMessage),
          ),
        );
    }
  }

  void onEvent(ChangePasswordEvent event) {
    switch (event) {
      case SubmitChangePasswordEvent():
        _submitChangePassword(
          ChangePasswordRequest(
            oldPassword: event.currentPassword,
            password: event.newPassword,
            rePassword: event.confirmPassword,
          ),
        );
    }
  }
}