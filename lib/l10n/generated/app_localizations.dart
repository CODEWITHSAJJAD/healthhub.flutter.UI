import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ur.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ur'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'HealthHub'**
  String get appName;

  /// No description provided for @loadingSession.
  ///
  /// In en, this message translates to:
  /// **'Loading your health space...'**
  String get loadingSession;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @select.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get select;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchHint;

  /// No description provided for @noResults.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get noResults;

  /// No description provided for @notProvided.
  ///
  /// In en, this message translates to:
  /// **'Not provided'**
  String get notProvided;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoon;

  /// No description provided for @showPasswordTooltip.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPasswordTooltip;

  /// No description provided for @hidePasswordTooltip.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePasswordTooltip;

  /// No description provided for @switchLanguageTooltip.
  ///
  /// In en, this message translates to:
  /// **'Switch language'**
  String get switchLanguageTooltip;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageUrdu.
  ///
  /// In en, this message translates to:
  /// **'اردو'**
  String get languageUrdu;

  /// No description provided for @validationRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get validationRequired;

  /// No description provided for @validationEmailOrPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email or Pakistani mobile number'**
  String get validationEmailOrPhone;

  /// No description provided for @validationPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid Pakistani mobile number'**
  String get validationPhone;

  /// No description provided for @validationPasswordMin.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get validationPasswordMin;

  /// No description provided for @validationPasswordStrong.
  ///
  /// In en, this message translates to:
  /// **'Use upper case, lower case, and a number'**
  String get validationPasswordStrong;

  /// No description provided for @validationPasswordMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get validationPasswordMatch;

  /// No description provided for @validationCnic.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid CNIC in xxxxx-xxxxxxx-x format'**
  String get validationCnic;

  /// No description provided for @validationName.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get validationName;

  /// No description provided for @validationAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter your street address'**
  String get validationAddress;

  /// No description provided for @validationProvince.
  ///
  /// In en, this message translates to:
  /// **'Select your province'**
  String get validationProvince;

  /// No description provided for @validationCity.
  ///
  /// In en, this message translates to:
  /// **'Select your city'**
  String get validationCity;

  /// No description provided for @validationGender.
  ///
  /// In en, this message translates to:
  /// **'Select your gender'**
  String get validationGender;

  /// No description provided for @validationDob.
  ///
  /// In en, this message translates to:
  /// **'Select your date of birth'**
  String get validationDob;

  /// No description provided for @validationDobFuture.
  ///
  /// In en, this message translates to:
  /// **'Date of birth cannot be in the future'**
  String get validationDobFuture;

  /// No description provided for @validationOtp.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6 digit verification code'**
  String get validationOtp;

  /// No description provided for @validationRole.
  ///
  /// In en, this message translates to:
  /// **'Select doctor or patient'**
  String get validationRole;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Login to continue to your health dashboard'**
  String get loginSubtitle;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'you@example.com'**
  String get emailHint;

  /// No description provided for @phoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneLabel;

  /// No description provided for @phoneHint.
  ///
  /// In en, this message translates to:
  /// **'03xxxxxxxxx'**
  String get phoneHint;

  /// No description provided for @emailOrPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Email or phone'**
  String get emailOrPhoneLabel;

  /// No description provided for @emailOrPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'you@example.com or 03xxxxxxxxx'**
  String get emailOrPhoneHint;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get passwordHint;

  /// No description provided for @loginButton.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get loginButton;

  /// No description provided for @forgotPasswordLink.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPasswordLink;

  /// No description provided for @noAccountPrompt.
  ///
  /// In en, this message translates to:
  /// **'New to HealthHub?'**
  String get noAccountPrompt;

  /// No description provided for @signupLink.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get signupLink;

  /// No description provided for @signupTitle.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get signupTitle;

  /// No description provided for @signupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Join as a doctor or patient. Admin accounts are created by the organization.'**
  String get signupSubtitle;

  /// No description provided for @signupRoleLabel.
  ///
  /// In en, this message translates to:
  /// **'I am a'**
  String get signupRoleLabel;

  /// No description provided for @roleDoctor.
  ///
  /// In en, this message translates to:
  /// **'Doctor'**
  String get roleDoctor;

  /// No description provided for @rolePatient.
  ///
  /// In en, this message translates to:
  /// **'Patient'**
  String get rolePatient;

  /// No description provided for @roleDoctorDescription.
  ///
  /// In en, this message translates to:
  /// **'Manage patients and appointments'**
  String get roleDoctorDescription;

  /// No description provided for @rolePatientDescription.
  ///
  /// In en, this message translates to:
  /// **'Book visits and track your health'**
  String get rolePatientDescription;

  /// No description provided for @signupButton.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get signupButton;

  /// No description provided for @haveAccountPrompt.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get haveAccountPrompt;

  /// No description provided for @loginLink.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get loginLink;

  /// No description provided for @passwordRuleHint.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters with upper case, lower case, and a number'**
  String get passwordRuleHint;

  /// No description provided for @profileSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Complete your profile'**
  String get profileSetupTitle;

  /// No description provided for @profileSetupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We need a few details before you can use your dashboard.'**
  String get profileSetupSubtitle;

  /// No description provided for @fullNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullNameLabel;

  /// No description provided for @fullNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get fullNameHint;

  /// No description provided for @cnicLabel.
  ///
  /// In en, this message translates to:
  /// **'CNIC'**
  String get cnicLabel;

  /// No description provided for @cnicHint.
  ///
  /// In en, this message translates to:
  /// **'xxxxx-xxxxxxx-x'**
  String get cnicHint;

  /// No description provided for @genderLabel.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get genderLabel;

  /// No description provided for @genderHint.
  ///
  /// In en, this message translates to:
  /// **'Select gender'**
  String get genderHint;

  /// No description provided for @genderMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get genderMale;

  /// No description provided for @genderFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get genderFemale;

  /// No description provided for @genderOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get genderOther;

  /// No description provided for @dobLabel.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get dobLabel;

  /// No description provided for @dobHint.
  ///
  /// In en, this message translates to:
  /// **'Select date of birth'**
  String get dobHint;

  /// No description provided for @provinceLabel.
  ///
  /// In en, this message translates to:
  /// **'Province'**
  String get provinceLabel;

  /// No description provided for @provinceHint.
  ///
  /// In en, this message translates to:
  /// **'Select province'**
  String get provinceHint;

  /// No description provided for @cityLabel.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get cityLabel;

  /// No description provided for @cityHint.
  ///
  /// In en, this message translates to:
  /// **'Select city'**
  String get cityHint;

  /// No description provided for @addressLabel.
  ///
  /// In en, this message translates to:
  /// **'Street address'**
  String get addressLabel;

  /// No description provided for @addressHint.
  ///
  /// In en, this message translates to:
  /// **'House, street, area'**
  String get addressHint;

  /// No description provided for @saveProfileButton.
  ///
  /// In en, this message translates to:
  /// **'Save profile'**
  String get saveProfileButton;

  /// No description provided for @logoutButton.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logoutButton;

  /// No description provided for @forgotTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot password'**
  String get forgotTitle;

  /// No description provided for @forgotSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your email or phone and we will send you a 6 digit code.'**
  String get forgotSubtitle;

  /// No description provided for @sendCodeButton.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get sendCodeButton;

  /// No description provided for @otpTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter verification code'**
  String get otpTitle;

  /// No description provided for @otpSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We sent a 6 digit code to {destination}'**
  String otpSubtitle(String destination);

  /// No description provided for @otpLabel.
  ///
  /// In en, this message translates to:
  /// **'Verification code'**
  String get otpLabel;

  /// No description provided for @verifyCodeButton.
  ///
  /// In en, this message translates to:
  /// **'Verify code'**
  String get verifyCodeButton;

  /// No description provided for @resendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get resendCode;

  /// No description provided for @resendInSeconds.
  ///
  /// In en, this message translates to:
  /// **'Resend in {seconds}s'**
  String resendInSeconds(int seconds);

  /// No description provided for @mockOtpCode.
  ///
  /// In en, this message translates to:
  /// **'Mock mode code: {otp}'**
  String mockOtpCode(String otp);

  /// No description provided for @resetTitle.
  ///
  /// In en, this message translates to:
  /// **'Set a new password'**
  String get resetTitle;

  /// No description provided for @resetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a strong password for your account.'**
  String get resetSubtitle;

  /// No description provided for @newPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPasswordLabel;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPasswordLabel;

  /// No description provided for @resetPasswordButton.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get resetPasswordButton;

  /// No description provided for @passwordUpdatedTitle.
  ///
  /// In en, this message translates to:
  /// **'Password updated'**
  String get passwordUpdatedTitle;

  /// No description provided for @passwordUpdatedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You can now login with your new password.'**
  String get passwordUpdatedSubtitle;

  /// No description provided for @backToLoginButton.
  ///
  /// In en, this message translates to:
  /// **'Back to login'**
  String get backToLoginButton;

  /// No description provided for @greetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning, {name}'**
  String greetingMorning(String name);

  /// No description provided for @greetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon, {name}'**
  String greetingAfternoon(String name);

  /// No description provided for @greetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening, {name}'**
  String greetingEvening(String name);

  /// No description provided for @dashboardLocation.
  ///
  /// In en, this message translates to:
  /// **'{city} • {distance} km'**
  String dashboardLocation(String city, String distance);

  /// No description provided for @notificationsTooltip.
  ///
  /// In en, this message translates to:
  /// **'View health notifications'**
  String get notificationsTooltip;

  /// No description provided for @healthReadinessTitle.
  ///
  /// In en, this message translates to:
  /// **'Health Readiness'**
  String get healthReadinessTitle;

  /// No description provided for @healthReadinessSynced.
  ///
  /// In en, this message translates to:
  /// **'Synced {minutes} mins ago'**
  String healthReadinessSynced(int minutes);

  /// No description provided for @healthOptimalBadge.
  ///
  /// In en, this message translates to:
  /// **'{score}% Optimal'**
  String healthOptimalBadge(int score);

  /// No description provided for @vitalHeartRate.
  ///
  /// In en, this message translates to:
  /// **'Heart Rate'**
  String get vitalHeartRate;

  /// No description provided for @vitalHeartRateValue.
  ///
  /// In en, this message translates to:
  /// **'{value} bpm'**
  String vitalHeartRateValue(int value);

  /// No description provided for @vitalBloodO2.
  ///
  /// In en, this message translates to:
  /// **'Blood O2'**
  String get vitalBloodO2;

  /// No description provided for @vitalBloodO2Value.
  ///
  /// In en, this message translates to:
  /// **'{value}% SpO2'**
  String vitalBloodO2Value(int value);

  /// No description provided for @vitalTemp.
  ///
  /// In en, this message translates to:
  /// **'Temp'**
  String get vitalTemp;

  /// No description provided for @vitalTempValue.
  ///
  /// In en, this message translates to:
  /// **'{value} °F'**
  String vitalTempValue(String value);

  /// No description provided for @aiTriageTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Symptom Triage'**
  String get aiTriageTitle;

  /// No description provided for @aiTriageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Instant AI guidance & doctor match'**
  String get aiTriageSubtitle;

  /// No description provided for @aiTriageReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get aiTriageReady;

  /// No description provided for @aiTriageAnalyzing.
  ///
  /// In en, this message translates to:
  /// **'Analyzing'**
  String get aiTriageAnalyzing;

  /// No description provided for @aiTriageInputHint.
  ///
  /// In en, this message translates to:
  /// **'Describe symptoms or ask AI...'**
  String get aiTriageInputHint;

  /// No description provided for @aiTriageAnalyzeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Analyze symptoms'**
  String get aiTriageAnalyzeTooltip;

  /// No description provided for @aiTriageVoiceTooltip.
  ///
  /// In en, this message translates to:
  /// **'Start voice symptom input'**
  String get aiTriageVoiceTooltip;

  /// No description provided for @quickSymptomCheck.
  ///
  /// In en, this message translates to:
  /// **'Quick symptom check'**
  String get quickSymptomCheck;

  /// No description provided for @aiTriageVoiceComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Voice symptom input is coming soon.'**
  String get aiTriageVoiceComingSoon;

  /// No description provided for @aiTriageEmptyPrompt.
  ///
  /// In en, this message translates to:
  /// **'Select a symptom or describe how you feel.'**
  String get aiTriageEmptyPrompt;

  /// No description provided for @aiTriageError.
  ///
  /// In en, this message translates to:
  /// **'Could not analyze symptoms. Please try again.'**
  String get aiTriageError;

  /// No description provided for @bestMatchesTitle.
  ///
  /// In en, this message translates to:
  /// **'Best Matches Near You'**
  String get bestMatchesTitle;

  /// No description provided for @bestMatchesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ranked by AI symptom fit & distance'**
  String get bestMatchesSubtitle;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See All'**
  String get seeAll;

  /// No description provided for @doctorMatchBadge.
  ///
  /// In en, this message translates to:
  /// **'{score}% Match'**
  String doctorMatchBadge(int score);

  /// No description provided for @doctorMeta.
  ///
  /// In en, this message translates to:
  /// **'{specialty} • {distance} km away'**
  String doctorMeta(String specialty, String distance);

  /// No description provided for @bookAtTime.
  ///
  /// In en, this message translates to:
  /// **'Book {time}'**
  String bookAtTime(String time);

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navDoctors.
  ///
  /// In en, this message translates to:
  /// **'Doctors'**
  String get navDoctors;

  /// No description provided for @navAi.
  ///
  /// In en, this message translates to:
  /// **'AI Assistant'**
  String get navAi;

  /// No description provided for @navVisits.
  ///
  /// In en, this message translates to:
  /// **'Visits'**
  String get navVisits;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @navPatients.
  ///
  /// In en, this message translates to:
  /// **'Patients'**
  String get navPatients;

  /// No description provided for @navAppointments.
  ///
  /// In en, this message translates to:
  /// **'Appointments'**
  String get navAppointments;

  /// No description provided for @navUsers.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get navUsers;

  /// No description provided for @navReports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get navReports;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @drawerOpenTooltip.
  ///
  /// In en, this message translates to:
  /// **'Open navigation menu'**
  String get drawerOpenTooltip;

  /// No description provided for @drawerCloseTooltip.
  ///
  /// In en, this message translates to:
  /// **'Close navigation menu'**
  String get drawerCloseTooltip;

  /// No description provided for @drawerSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get drawerSettings;

  /// No description provided for @drawerLogout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get drawerLogout;

  /// No description provided for @roleAdmin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get roleAdmin;

  /// No description provided for @roleDoctorSingular.
  ///
  /// In en, this message translates to:
  /// **'Doctor'**
  String get roleDoctorSingular;

  /// No description provided for @rolePatientSingular.
  ///
  /// In en, this message translates to:
  /// **'Patient'**
  String get rolePatientSingular;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @profilePersonalInfo.
  ///
  /// In en, this message translates to:
  /// **'Personal information'**
  String get profilePersonalInfo;

  /// No description provided for @profileEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get profileEmail;

  /// No description provided for @profilePhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get profilePhone;

  /// No description provided for @profileCnic.
  ///
  /// In en, this message translates to:
  /// **'CNIC'**
  String get profileCnic;

  /// No description provided for @profileGender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get profileGender;

  /// No description provided for @profileDob.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get profileDob;

  /// No description provided for @profileLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get profileLocation;

  /// No description provided for @profileRole.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get profileRole;

  /// No description provided for @profileAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get profileAddress;

  /// No description provided for @dashboardLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your dashboard.'**
  String get dashboardLoadError;

  /// No description provided for @doctorsPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Doctor discovery will be available in the next release.'**
  String get doctorsPlaceholder;

  /// No description provided for @visitsPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Your visits and appointments will appear here.'**
  String get visitsPlaceholder;

  /// No description provided for @doctorHomePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'The doctor dashboard design is coming next.'**
  String get doctorHomePlaceholder;

  /// No description provided for @patientsPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Your patient list will appear here.'**
  String get patientsPlaceholder;

  /// No description provided for @appointmentsPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Your appointment schedule will appear here.'**
  String get appointmentsPlaceholder;

  /// No description provided for @adminHomePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'The admin dashboard design is coming next.'**
  String get adminHomePlaceholder;

  /// No description provided for @usersPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'User management will appear here.'**
  String get usersPlaceholder;

  /// No description provided for @reportsPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Platform reports will appear here.'**
  String get reportsPlaceholder;

  /// No description provided for @settingsPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Settings will be available in the next release.'**
  String get settingsPlaceholder;

  /// No description provided for @aiAssistantPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'The AI assistant will open from here.'**
  String get aiAssistantPlaceholder;

  /// No description provided for @notificationsPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Health notifications are coming soon.'**
  String get notificationsPlaceholder;

  /// No description provided for @bookingPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Booking flow is coming soon.'**
  String get bookingPlaceholder;

  /// No description provided for @visitDetailsPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Visit details are coming soon.'**
  String get visitDetailsPlaceholder;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ur'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
