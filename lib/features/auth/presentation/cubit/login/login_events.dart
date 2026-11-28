sealed class LoginEvents {}

class LoginOnPressedEvent extends LoginEvents {
  final String email;
  final String password;
  final bool rememberMe;

  LoginOnPressedEvent({
    required this.email,
    required this.password,
    required this.rememberMe,
  });
}

