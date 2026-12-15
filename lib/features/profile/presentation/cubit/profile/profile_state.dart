import 'package:equatable/equatable.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/profile/domain/entities/profile_entity.dart';

class ProfileState extends Equatable {
  final BaseState<ProfileEntity> profileData;
  ProfileState({this.profileData = const BaseState()});
  ProfileState copyWith({BaseState<ProfileEntity>? profileData}) {
    return ProfileState(profileData: profileData ?? this.profileData);
  }

  @override
  List<Object?> get props => [profileData];
}
