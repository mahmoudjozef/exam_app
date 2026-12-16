sealed class EditProfileEvent {}

class ChangeProfileData extends EditProfileEvent {
  final String? username;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? phone;

  ChangeProfileData({
    this.username,
    this.firstName,
    this.lastName,
    this.email,
    this.phone,
  });
}
