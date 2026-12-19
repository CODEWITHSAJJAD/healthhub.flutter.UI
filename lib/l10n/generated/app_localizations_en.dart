// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'HealthHub';

  @override
  String get loadingSession => 'Loading your health space...';

  @override
  String get retry => 'Retry';

  @override
  String get back => 'Back';

  @override
  String get cancel => 'Cancel';

  @override
  String get select => 'Select';

  @override
  String get searchHint => 'Search';

  @override
  String get noResults => 'No results found';

  @override
  String get notProvided => 'Not provided';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get showPasswordTooltip => 'Show password';

  @override
  String get hidePasswordTooltip => 'Hide password';

  @override
  String get switchLanguageTooltip => 'Switch language';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageUrdu => 'اردو';

  @override
  String get validationRequired => 'This field is required';

  @override
  String get validationEmailOrPhone =>
      'Enter a valid email or Pakistani mobile number';

  @override
  String get validationPhone => 'Enter a valid Pakistani mobile number';

  @override
  String get validationPasswordMin => 'Password must be at least 8 characters';

  @override
  String get validationPasswordStrong =>
      'Use upper case, lower case, and a number';

  @override
  String get validationPasswordMatch => 'Passwords do not match';

  @override
  String get validationCnic => 'Enter a valid CNIC in xxxxx-xxxxxxx-x format';

  @override
  String get validationName => 'Enter your full name';

  @override
  String get validationAddress => 'Enter your street address';

  @override
  String get validationProvince => 'Select your province';

  @override
  String get validationCity => 'Select your city';

  @override
  String get validationGender => 'Select your gender';

  @override
  String get validationDob => 'Select your date of birth';

  @override
  String get validationDobFuture => 'Date of birth cannot be in the future';

  @override
  String get validationOtp => 'Enter the 6 digit verification code';

  @override
  String get validationRole => 'Select doctor or patient';

  @override
  String get loginTitle => 'Welcome back';

  @override
  String get loginSubtitle => 'Login to continue to your health dashboard';

  @override
  String get emailLabel => 'Email';

  @override
  String get emailHint => 'you@example.com';

  @override
  String get phoneLabel => 'Phone number';

  @override
  String get phoneHint => '03xxxxxxxxx';

  @override
  String get emailOrPhoneLabel => 'Email or phone';

  @override
  String get emailOrPhoneHint => 'you@example.com or 03xxxxxxxxx';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordHint => 'Enter your password';

  @override
  String get loginButton => 'Login';

  @override
  String get forgotPasswordLink => 'Forgot password?';

  @override
  String get noAccountPrompt => 'New to HealthHub?';

  @override
  String get signupLink => 'Create account';

  @override
  String get signupTitle => 'Create your account';

  @override
  String get signupSubtitle =>
      'Join as a doctor or patient. Admin accounts are created by the organization.';

  @override
  String get signupRoleLabel => 'I am a';

  @override
  String get roleDoctor => 'Doctor';

  @override
  String get rolePatient => 'Patient';

  @override
  String get roleDoctorDescription => 'Manage patients and appointments';

  @override
  String get rolePatientDescription => 'Book visits and track your health';

  @override
  String get signupButton => 'Create account';

  @override
  String get haveAccountPrompt => 'Already have an account?';

  @override
  String get loginLink => 'Login';

  @override
  String get passwordRuleHint =>
      'At least 8 characters with upper case, lower case, and a number';

  @override
  String get profileSetupTitle => 'Complete your profile';

  @override
  String get profileSetupSubtitle =>
      'We need a few details before you can use your dashboard.';

  @override
  String get fullNameLabel => 'Full name';

  @override
  String get fullNameHint => 'Enter your full name';

  @override
  String get cnicLabel => 'CNIC';

  @override
  String get cnicHint => 'xxxxx-xxxxxxx-x';

  @override
  String get genderLabel => 'Gender';

  @override
  String get genderHint => 'Select gender';

  @override
  String get genderMale => 'Male';

  @override
  String get genderFemale => 'Female';

  @override
  String get genderOther => 'Other';

  @override
  String get dobLabel => 'Date of birth';

  @override
  String get dobHint => 'Select date of birth';

  @override
  String get provinceLabel => 'Province';

  @override
  String get provinceHint => 'Select province';

  @override
  String get cityLabel => 'City';

  @override
  String get cityHint => 'Select city';

  @override
  String get addressLabel => 'Street address';

  @override
  String get addressHint => 'House, street, area';

  @override
  String get saveProfileButton => 'Save profile';

  @override
  String get logoutButton => 'Logout';

  @override
  String get forgotTitle => 'Forgot password';

  @override
  String get forgotSubtitle =>
      'Enter your email or phone and we will send you a 6 digit code.';

  @override
  String get sendCodeButton => 'Send code';

  @override
  String get otpTitle => 'Enter verification code';

  @override
  String otpSubtitle(String destination) {
    return 'We sent a 6 digit code to $destination';
  }

  @override
  String get otpLabel => 'Verification code';

  @override
  String get verifyCodeButton => 'Verify code';

  @override
  String get resendCode => 'Resend code';

  @override
  String resendInSeconds(int seconds) {
    return 'Resend in ${seconds}s';
  }

  @override
  String mockOtpCode(String otp) {
    return 'Mock mode code: $otp';
  }

  @override
  String get resetTitle => 'Set a new password';

  @override
  String get resetSubtitle => 'Choose a strong password for your account.';

  @override
  String get newPasswordLabel => 'New password';

  @override
  String get confirmPasswordLabel => 'Confirm password';

  @override
  String get resetPasswordButton => 'Reset password';

  @override
  String get passwordUpdatedTitle => 'Password updated';

  @override
  String get passwordUpdatedSubtitle =>
      'You can now login with your new password.';

  @override
  String get backToLoginButton => 'Back to login';

  @override
  String greetingMorning(String name) {
    return 'Good morning, $name';
  }

  @override
  String greetingAfternoon(String name) {
    return 'Good afternoon, $name';
  }

  @override
  String greetingEvening(String name) {
    return 'Good evening, $name';
  }

  @override
  String dashboardLocation(String city, String distance) {
    return '$city • $distance km';
  }

  @override
  String get notificationsTooltip => 'View health notifications';

  @override
  String get healthReadinessTitle => 'Health Readiness';

  @override
  String healthReadinessSynced(int minutes) {
    return 'Synced $minutes mins ago';
  }

  @override
  String healthOptimalBadge(int score) {
    return '$score% Optimal';
  }

  @override
  String get vitalHeartRate => 'Heart Rate';

  @override
  String vitalHeartRateValue(int value) {
    return '$value bpm';
  }

  @override
  String get vitalBloodO2 => 'Blood O2';

  @override
  String vitalBloodO2Value(int value) {
    return '$value% SpO2';
  }

  @override
  String get vitalTemp => 'Temp';

  @override
  String vitalTempValue(String value) {
    return '$value °F';
  }

  @override
  String get aiTriageTitle => 'AI Symptom Triage';

  @override
  String get aiTriageSubtitle => 'Instant AI guidance & doctor match';

  @override
  String get aiTriageReady => 'Ready';

  @override
  String get aiTriageAnalyzing => 'Analyzing';

  @override
  String get aiTriageInputHint => 'Describe symptoms or ask AI...';

  @override
  String get aiTriageAnalyzeTooltip => 'Analyze symptoms';

  @override
  String get aiTriageVoiceTooltip => 'Start voice symptom input';

  @override
  String get quickSymptomCheck => 'Quick symptom check';

  @override
  String get aiTriageVoiceComingSoon => 'Voice symptom input is coming soon.';

  @override
  String get aiTriageEmptyPrompt =>
      'Select a symptom or describe how you feel.';

  @override
  String get aiTriageError => 'Could not analyze symptoms. Please try again.';

  @override
  String get bestMatchesTitle => 'Best Matches Near You';

  @override
  String get bestMatchesSubtitle => 'Ranked by AI symptom fit & distance';

  @override
  String get seeAll => 'See All';

  @override
  String doctorMatchBadge(int score) {
    return '$score% Match';
  }

  @override
  String doctorMeta(String specialty, String distance) {
    return '$specialty • $distance km away';
  }

  @override
  String bookAtTime(String time) {
    return 'Book $time';
  }

  @override
  String get navHome => 'Home';

  @override
  String get navDoctors => 'Doctors';

  @override
  String get navAi => 'AI Assistant';

  @override
  String get navVisits => 'Visits';

  @override
  String get navProfile => 'Profile';

  @override
  String get navPatients => 'Patients';

  @override
  String get navAppointments => 'Appointments';

  @override
  String get navUsers => 'Users';

  @override
  String get navReports => 'Reports';

  @override
  String get navSettings => 'Settings';

  @override
  String get drawerOpenTooltip => 'Open navigation menu';

  @override
  String get drawerCloseTooltip => 'Close navigation menu';

  @override
  String get drawerSettings => 'Settings';

  @override
  String get drawerLogout => 'Logout';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleDoctorSingular => 'Doctor';

  @override
  String get rolePatientSingular => 'Patient';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profilePersonalInfo => 'Personal information';

  @override
  String get profileEmail => 'Email';

  @override
  String get profilePhone => 'Phone';

  @override
  String get profileCnic => 'CNIC';

  @override
  String get profileGender => 'Gender';

  @override
  String get profileDob => 'Date of birth';

  @override
  String get profileLocation => 'Location';

  @override
  String get profileRole => 'Role';

  @override
  String get profileAddress => 'Address';

  @override
  String get dashboardLoadError => 'Could not load your dashboard.';

  @override
  String get doctorsPlaceholder =>
      'Doctor discovery will be available in the next release.';

  @override
  String get visitsPlaceholder =>
      'Your visits and appointments will appear here.';

  @override
  String get doctorHomePlaceholder =>
      'The doctor dashboard design is coming next.';

  @override
  String get patientsPlaceholder => 'Your patient list will appear here.';

  @override
  String get appointmentsPlaceholder =>
      'Your appointment schedule will appear here.';

  @override
  String get adminHomePlaceholder =>
      'The admin dashboard design is coming next.';

  @override
  String get usersPlaceholder => 'User management will appear here.';

  @override
  String get reportsPlaceholder => 'Platform reports will appear here.';

  @override
  String get settingsPlaceholder =>
      'Settings will be available in the next release.';

  @override
  String get aiAssistantPlaceholder => 'The AI assistant will open from here.';

  @override
  String get notificationsPlaceholder =>
      'Health notifications are coming soon.';

  @override
  String get bookingPlaceholder => 'Booking flow is coming soon.';

  @override
  String get visitDetailsPlaceholder => 'Visit details are coming soon.';
}
