class AppConstants {
  AppConstants._();

  // Screen
  static const String signUpTitle = 'Sign up';
  static const String examTitle = 'Exam';
  static const String signUpButton = 'Signup';
  static const String alreadyHaveAccount = 'Already have an account? ';
  static const String dontHaveAnAccount = 'Dont have an account?';
  static const String rememberMe = 'RememberMe';
  static const String forgetPassword = 'Forget password';
  static const String testScreenRoute = 'TestScreen';
  static const String screentest = 'ScreenTest';
  static const String profileTitle = 'Profile';
  static const String editProfileTitle = 'EditProfile';

  static const String login = 'Login';
  static const String backButton = 'Back';
  static const String nextButton = 'Next';
  static const String submitButton = 'Submit';
  static const String examScoreTitel = 'Exam score';
  static const String yourScoure = 'Your score';
  static const String correctTitelBody = 'Correct';
  static const String inCorrectTitelBody = 'Incorrect';
  static const String showresults = 'Show results';
  static const String startAgain = 'Start again';
  static const String timeOut = "Time out !!";
  static const String viewScore = "View score";
  static const String noQuestions = "No questions";
  static const String change = "Change";
  static const String editProfile = 'Edit Profile';
  static const String update = 'Update';
  static const String updateButton = 'Update';
  // Labels (اللي فوق الحقل)
  static const String usernameLabel = 'User name';
  static const String firstNameLabel = 'First name';
  static const String lastNameLabel = 'Last name';
  static const String emailLabel = 'Email';
  static const String passwordLabel = 'Password';
  static const String currentPasswordLabel = 'Current password';
  static const String confirmPasswordLabel = 'Confirm password';
  static const String phoneLabel = 'Phone number';
  static const String answers = 'Answers';

  // Hints (اللي جوه الحقل)
  static const String usernameHint = 'Enter your user name';
  static const String firstNameHint = 'Enter first name';
  static const String lastNameHint = 'Enter last name';
  static const String emailHint = 'Enter your email';
  static const String passwordHint = 'Enter password';
  static const String currentPasswordHint = 'Current password';
  static const String newPasswordHint = 'New password';
  static const String confirmPasswordHint = 'Confirm password';
  static const String phoneHint = 'Enter phone number';
  static const String obscurehintText = '*******';

  // Messages
  static const String signupSuccess = 'Account created successfully';
  static const String noResultsMessage = "No results found";


  // Common
  static const String passwordAppBarTitle = 'Password';
  static const String continueButton = 'Continue';
  static const String confirmPassword = 'Confirm password';

  // Forget password
  static const String forgetPasswordTitle = 'Forget password';
  static const String forgetPasswordSubtitle =
      'Please enter your email associated to your account';

  // Email verification
  static const String emailVerificationTitle = 'Email verification';
  static const String emailVerificationSubtitle =
      'Please enter your code that send to your email address';
  static const String didntReceiveCode = "Didn't receive code? ";
  static const String resend = 'Resend';

  // Reset password
  static const String resetPasswordTitle = 'Reset password';
  static const String resetPasswordTitle = 'Reset password';
  static const String resetPasswordSubtitle =
      'Password must not be empty and must contain 6 characters with upper case letter and one number at least';
  static const String newPasswordLabel = 'New password';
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
  static const String loginRoute = '/LoginView';
  static const String signUpRoute = '/SignupView';
  static const String splashRoute = '/SplashView';
  static const String examPath = "/Exam";
  static const String scorePath = "/ScoreView";
  static const String home = "/home";
  static const String subjectExams = "/subject-exams";
  static const String examDetails = "/exam-details";
  static const String answersPath = "/Answers";
  static const String editProfilePath = '/edit-profile';
  static const String changePasswordPath = '/change-password';

  // Explore
  static const String surveyTitle = 'Survey';
  static const String searchHint = 'Search';
  static const String browseBySubject = 'Browse by subject';
  static const String language = 'Language';
  static const String math = 'Math';
  static const String art = 'Art';
  static const String science = 'Science';
  static const String noExamsFound = 'No subjects available';
  static const String retry = 'Retry';
  static const String noSearchResults = 'No subjects match your search';

// Bottom navigation
  static const String exploreTab = 'Explore';
  static const String resultTab = 'Result';
  static const String profileTab = 'Profile';

  // Subject exams
  static const String questionLabel = 'Question';
  static const String minutesLabel = 'Minutes';
  static const String noExamsOnSubject = 'No exams available for this subject';

  // Exam details
  static const String instructionsTitle = 'Instructions';
  static const String startButton = 'Start';
  static const String instructionsPlaceholder =
      'Lorem ipsum dolor sit amet consectetur.';

  //Hive
  static const String examResultsBox = 'exam_results';
  static const String examHistoryBox = 'exam_history';
  static const String saveExamHistoryError =
      'We could not save your exam history.';
  static const String loadExamHistoryError =
      'We could not load your exam history.';
  static const int answerLocalModelTypeId = 1;
  static const int questionResultModelTypeId = 2;
  static const String saveExamReviewError =
      'We could not save your answers on this device.';
  static const String loadExamReviewError =
      'We could not load your answers. Please try again.';
}
