sealed class ChangePasswordEvent {}

class SubmitChangePasswordEvent extends ChangePasswordEvent {
  final String password;
  final String newPassword;
  final String confirmPassword;

  SubmitChangePasswordEvent({
    required this.password,
    required this.newPassword,
    required this.confirmPassword,
  });
}
