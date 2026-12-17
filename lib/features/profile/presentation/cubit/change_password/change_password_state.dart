import 'package:equatable/equatable.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/profile/domain/entities/change_password_entity.dart';

class ChangePasswordState extends Equatable {
  final BaseState<ChangePasswordEntity> changePasswordState;

  const ChangePasswordState({
    this.changePasswordState = const BaseState(),
  });

  ChangePasswordState copyWith({
    BaseState<ChangePasswordEntity>? changePasswordState,
  }) {
    return ChangePasswordState(
      changePasswordState: changePasswordState ?? this.changePasswordState,
    );
  }

  @override
  List<Object?> get props => [changePasswordState];
}