class AppConstants {
  AppConstants._();

  // Common
  static const String passwordAppBarTitle = 'Password';
  static const String continueButton = 'Continue';
  static const String confirmPassword = 'Confirm password';

  // Forget password
  static const String forgetPasswordTitle = 'Forget password';
  static const String forgetPasswordSubtitle =
      'Please enter your email associated to your account';
  static const String emailLabel = 'Email';
  static const String emailHint = 'Enter you email';

  // Email verification
  static const String emailVerificationTitle = 'Email verification';
  static const String emailVerificationSubtitle =
      'Please enter your code that send to your email address';
  static const String didntReceiveCode = "Didn't receive code? ";
  static const String resend = 'Resend';

  // Reset password
  static const String resetPasswordTitle = 'Reset password';
  static const String resetPasswordSubtitle =
      'Password must not be empty and must contain 6 characters with upper case letter and one number at least';
  static const String newPasswordLabel = 'New password';
  static const String passwordHint = 'Enter you password';
  static const String resendCodeSuccess = 'Code has been sent to your email';
  static const String resetPasswordSuccess = 'Password has been reset successfully';
  static const String passwordRequired = 'Password is required';
  static const String passwordMinLength = 'Password must be at least 6 characters';
  static const String passwordUpperCase = 'Password must contain an upper case letter';
  static const String passwordNumber = 'Password must contain at least one number';
  static const String confirmPasswordRequired = 'Please confirm your password';
  static const String passwordsNotMatch = 'Passwords do not match';


  static const String emailRequired = 'Email is required';
  static const String emailInvalid = 'Please enter a valid email address';


  // Routing

  static const String forgetPasswordPath = "/forget_password";
  static const String emailVerificationPath = "/email-verification";
  static const String resetPasswordPath = "/reset-password";
}