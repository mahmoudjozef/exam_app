import 'package:equatable/equatable.dart';
import 'package:exam_app/config/base_state/base_state.dart';
import 'package:exam_app/features/profile/domain/entities/profile_entity.dart';

class EditProfileState extends Equatable {
  final BaseState<ProfileEntity> profileData;
  EditProfileState({this.profileData = const BaseState()});
  EditProfileState copyWith({BaseState<ProfileEntity>? profileData}) {
    return EditProfileState(profileData: profileData ?? this.profileData);
  }

  @override
  List<Object?> get props => [profileData];
}
