class AppEndpoints {
  AppEndpoints._();
  static const baseUrl = "https://exam.elevateegy.com/api/v1/";
  static const String signUp = 'auth/signup';
  static const String signIn = 'auth/signIn';
  static const String questions = 'questions';
  static const String checkquestions = 'questions/check';
  static const String getProfileData = 'auth/profileData';
  static const String changePassword = 'auth/changePassword';
  static const String logout = 'auth/logout';
  static const String forgetPassword = "auth/forgotPassword";
  static const String verifyResetCode = "auth/verifyResetCode";
  static const String resetPassword = "auth/resetPassword";
  static const String editProfile = "auth/editProfile";
  static const String exams = "exams";
  static const String subjects = "subjects";
}
