import 'package:equatable/equatable.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/profile/domain/entities/logout_entity.dart';
import 'package:exam_app/features/profile/domain/entities/profile_entity.dart';

class ProfileState extends Equatable {
  final BaseState<ProfileEntity> profileData;
  final BaseState<LogoutEntity> logoutState;

  const ProfileState({
    this.profileData = const BaseState(),
    this.logoutState = const BaseState(),
  });

  ProfileState copyWith({
    BaseState<ProfileEntity>? profileData,
    BaseState<LogoutEntity>? logoutState,
  }) {
    return ProfileState(
      profileData: profileData ?? this.profileData,
      logoutState: logoutState ?? this.logoutState,
    );
  }

  @override
  List<Object?> get props => [profileData, logoutState];
}