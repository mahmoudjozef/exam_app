import 'package:json_annotation/json_annotation.dart';

part 'edit_profile_request.g.dart';

@JsonSerializable(includeIfNull: false)
class EditProfileRequest {
  final String? username;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? phone;

  const EditProfileRequest({
    this.username,
    this.firstName,
    this.lastName,
    this.email,
    this.phone,
  });

  Map<String, dynamic> toJson() => _$EditProfileRequestToJson(this);
}