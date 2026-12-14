import 'package:exam_app/features/profile/data/models/dto/profile_user_model.dart';
import 'package:exam_app/features/profile/domain/entities/profile_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'profile_response.g.dart';

@JsonSerializable()
class ProfileResponse {
  final String? message;
  final ProfileUserModel? user;

  const ProfileResponse({this.message, this.user});

  factory ProfileResponse.fromJson(Map<String, dynamic> json) =>
      _$ProfileResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileResponseToJson(this);



    ProfileEntity toDomain() {
    final u = user;
    return ProfileEntity(
      id: u?.id ?? '',
      username: u?.username ?? '',
      firstName: u?.firstName ?? '',
      lastName: u?.lastName ?? '',
      email: u?.email ?? '',
      phone: u?.phone ?? '',
    );
  }
}
