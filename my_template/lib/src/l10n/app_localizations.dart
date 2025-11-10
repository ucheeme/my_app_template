import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// The Current Language
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get language;

  /// No description provided for @hello.
  ///
  /// In en, this message translates to:
  /// **'Hellooooo'**
  String get hello;

  /// No description provided for @unlockYourPotential.
  ///
  /// In en, this message translates to:
  /// **'Unlock Your Potential'**
  String get unlockYourPotential;

  /// No description provided for @yourOneStopAppForTopNotchAcademicSuccessAndBeyond.
  ///
  /// In en, this message translates to:
  /// **'Your one-stop app for top notch academic success and beyond.'**
  String get yourOneStopAppForTopNotchAcademicSuccessAndBeyond;

  /// No description provided for @connectLearnGrow.
  ///
  /// In en, this message translates to:
  /// **'Connect, Learn, Grow'**
  String get connectLearnGrow;

  /// No description provided for @joinACommunityThatSupportsYourAcademicSocial.
  ///
  /// In en, this message translates to:
  /// **'Join a community that supports your academic, social, and personal needs.'**
  String get joinACommunityThatSupportsYourAcademicSocial;

  /// No description provided for @yourFutureAmplified.
  ///
  /// In en, this message translates to:
  /// **'Your Future, Amplified'**
  String get yourFutureAmplified;

  /// No description provided for @experienceAHolisticApproachToEducation.
  ///
  /// In en, this message translates to:
  /// **'Experience a holistic approach to education, tailored to your needs.'**
  String get experienceAHolisticApproachToEducation;

  /// No description provided for @signUpForFree.
  ///
  /// In en, this message translates to:
  /// **'Sign up for free'**
  String get signUpForFree;

  /// No description provided for @logIn.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get logIn;

  /// No description provided for @continueText.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueText;

  /// No description provided for @startYourFinancialJourney.
  ///
  /// In en, this message translates to:
  /// **'Start your financial journey'**
  String get startYourFinancialJourney;

  /// No description provided for @kindlyFillInYourEmailAddressToProceed.
  ///
  /// In en, this message translates to:
  /// **'Kindly fill in your email address to proceed'**
  String get kindlyFillInYourEmailAddressToProceed;

  /// No description provided for @kindlyFillInYourDetailsToGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Kindly fill in your details to get started'**
  String get kindlyFillInYourDetailsToGetStarted;

  /// No description provided for @emailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailAddress;

  /// No description provided for @emailProvidedIsNotValid.
  ///
  /// In en, this message translates to:
  /// **'Email provided is not valid'**
  String get emailProvidedIsNotValid;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordProvidedIsIncorrect.
  ///
  /// In en, this message translates to:
  /// **'Password provided is incorrect'**
  String get passwordProvidedIsIncorrect;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @continueWithApple.
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get continueWithApple;

  /// No description provided for @byContinuingYouAgreeToOur.
  ///
  /// In en, this message translates to:
  /// **'By continuing, you agree to our'**
  String get byContinuingYouAgreeToOur;

  /// No description provided for @terms.
  ///
  /// In en, this message translates to:
  /// **'Terms '**
  String get terms;

  /// No description provided for @and.
  ///
  /// In en, this message translates to:
  /// **'and '**
  String get and;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Policy'**
  String get privacyPolicy;

  /// No description provided for @verifyYourEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Verify  email address'**
  String get verifyYourEmailAddress;

  /// No description provided for @enterThe6DigitCodeSentToYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code sent to your email'**
  String get enterThe6DigitCodeSentToYourEmail;

  /// No description provided for @resendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get resendCode;

  /// No description provided for @letsGetToKnowYou.
  ///
  /// In en, this message translates to:
  /// **'Let’s get to know you'**
  String get letsGetToKnowYou;

  /// No description provided for @kindlyFillInYourDetailsToProceed.
  ///
  /// In en, this message translates to:
  /// **'Kindly fill in your details to proceed'**
  String get kindlyFillInYourDetailsToProceed;

  /// No description provided for @pleaseEnsureYourDetilsAreCorrect.
  ///
  /// In en, this message translates to:
  /// **'Please ensure your details are correct'**
  String get pleaseEnsureYourDetilsAreCorrect;

  /// No description provided for @dateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date of Birth'**
  String get dateOfBirth;

  /// No description provided for @preferNotToSay.
  ///
  /// In en, this message translates to:
  /// **'Prefer not to say'**
  String get preferNotToSay;

  /// No description provided for @addPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add photo'**
  String get addPhoto;

  /// No description provided for @firstName.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get firstName;

  /// No description provided for @lastName.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get lastName;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @tellUsAboutYourSchool.
  ///
  /// In en, this message translates to:
  /// **'Tell us about your school'**
  String get tellUsAboutYourSchool;

  /// No description provided for @institution.
  ///
  /// In en, this message translates to:
  /// **'Institution'**
  String get institution;

  /// No description provided for @faculty.
  ///
  /// In en, this message translates to:
  /// **'Faculty'**
  String get faculty;

  /// No description provided for @department.
  ///
  /// In en, this message translates to:
  /// **'Department'**
  String get department;

  /// No description provided for @levelYear.
  ///
  /// In en, this message translates to:
  /// **'Level/Year'**
  String get levelYear;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @skipForNow.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get skipForNow;

  /// No description provided for @selectInstitution.
  ///
  /// In en, this message translates to:
  /// **'Select institution'**
  String get selectInstitution;

  /// No description provided for @logInToYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Log in to your account'**
  String get logInToYourAccount;

  /// No description provided for @kindlyFillInYourCredentialsToProceed.
  ///
  /// In en, this message translates to:
  /// **'Kindly fill in your credentials to proceed'**
  String get kindlyFillInYourCredentialsToProceed;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @selectYourGender.
  ///
  /// In en, this message translates to:
  /// **'Select your gender'**
  String get selectYourGender;

  /// No description provided for @enterYourPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number'**
  String get enterYourPhone;

  /// No description provided for @enterYourLastName.
  ///
  /// In en, this message translates to:
  /// **'Enter your last name'**
  String get enterYourLastName;

  /// No description provided for @enterYourFirstName.
  ///
  /// In en, this message translates to:
  /// **'Enter your first name'**
  String get enterYourFirstName;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @selectGender.
  ///
  /// In en, this message translates to:
  /// **'Select Gender'**
  String get selectGender;

  /// No description provided for @editProfilePicture.
  ///
  /// In en, this message translates to:
  /// **'Edit profile picture'**
  String get editProfilePicture;

  /// No description provided for @choosePhoto.
  ///
  /// In en, this message translates to:
  /// **'Choose photo'**
  String get choosePhoto;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get takePhoto;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @oops.
  ///
  /// In en, this message translates to:
  /// **'Oop\'s'**
  String get oops;

  /// No description provided for @lookUpYourUniversityHere.
  ///
  /// In en, this message translates to:
  /// **'Look up your university here'**
  String get lookUpYourUniversityHere;

  /// No description provided for @resetYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset your password'**
  String get resetYourPassword;

  /// No description provided for @enterTheEmailAddressLinkedWithYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Enter the email address linked with your account'**
  String get enterTheEmailAddressLinkedWithYourAccount;

  /// No description provided for @enterVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Enter verification code'**
  String get enterVerificationCode;

  /// No description provided for @setNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Set new password'**
  String get setNewPassword;

  /// No description provided for @thisShouldBeAUniqueCombinationYouCanAlwaysRemember.
  ///
  /// In en, this message translates to:
  /// **'This should be a unique combination you can always remember'**
  String get thisShouldBeAUniqueCombinationYouCanAlwaysRemember;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPassword;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get resetPassword;

  /// No description provided for @passwordChanged.
  ///
  /// In en, this message translates to:
  /// **'Password changed'**
  String get passwordChanged;

  /// No description provided for @youCanNowLogInWithYourNewPassword.
  ///
  /// In en, this message translates to:
  /// **'You can now log in with your new password.'**
  String get youCanNowLogInWithYourNewPassword;

  /// No description provided for @goToLogin.
  ///
  /// In en, this message translates to:
  /// **'Go to Login'**
  String get goToLogin;

  /// No description provided for @passwordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Password Mismatch'**
  String get passwordMismatch;

  /// No description provided for @selectFaculty.
  ///
  /// In en, this message translates to:
  /// **'Select Your Faculty'**
  String get selectFaculty;

  /// No description provided for @selectYourDepartment.
  ///
  /// In en, this message translates to:
  /// **'Select Your Department'**
  String get selectYourDepartment;

  /// No description provided for @lookUpYourDepartmentHere.
  ///
  /// In en, this message translates to:
  /// **'Look up your department here'**
  String get lookUpYourDepartmentHere;

  /// No description provided for @lookUpYourFacultyHere.
  ///
  /// In en, this message translates to:
  /// **'Look up your faculty here'**
  String get lookUpYourFacultyHere;

  /// No description provided for @hundred.
  ///
  /// In en, this message translates to:
  /// **'100'**
  String get hundred;

  /// No description provided for @twoHundred.
  ///
  /// In en, this message translates to:
  /// **'200'**
  String get twoHundred;

  /// No description provided for @threeHundred.
  ///
  /// In en, this message translates to:
  /// **'300'**
  String get threeHundred;

  /// No description provided for @fourHundred.
  ///
  /// In en, this message translates to:
  /// **'400'**
  String get fourHundred;

  /// No description provided for @fiveHundred.
  ///
  /// In en, this message translates to:
  /// **'500'**
  String get fiveHundred;

  /// No description provided for @enableNotifications.
  ///
  /// In en, this message translates to:
  /// **'Enable notifications'**
  String get enableNotifications;

  /// No description provided for @youReceivePersonalised.
  ///
  /// In en, this message translates to:
  /// **'You’ll receive personalised notifications about transactions, account changes, and security alerts.'**
  String get youReceivePersonalised;

  /// No description provided for @setUpBiometrics.
  ///
  /// In en, this message translates to:
  /// **'Set up biometrics'**
  String get setUpBiometrics;

  /// No description provided for @logInFaster.
  ///
  /// In en, this message translates to:
  /// **'Log in faster and more securely with your biometrics.'**
  String get logInFaster;

  /// No description provided for @logInWithBiometrics.
  ///
  /// In en, this message translates to:
  /// **'Log in with biometrics'**
  String get logInWithBiometrics;

  /// No description provided for @allDone.
  ///
  /// In en, this message translates to:
  /// **'All done'**
  String get allDone;

  /// No description provided for @yourAccountIsAllSet.
  ///
  /// In en, this message translates to:
  /// **'Your account is all set!'**
  String get yourAccountIsAllSet;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @welcomeAboard.
  ///
  /// In en, this message translates to:
  /// **'Welcome aboard!'**
  String get welcomeAboard;

  /// No description provided for @kindlySelectAService.
  ///
  /// In en, this message translates to:
  /// **'Kindly select a service to start with'**
  String get kindlySelectAService;

  /// No description provided for @academics.
  ///
  /// In en, this message translates to:
  /// **'Academics'**
  String get academics;

  /// No description provided for @marketplace.
  ///
  /// In en, this message translates to:
  /// **'Marketplace'**
  String get marketplace;

  /// No description provided for @housing.
  ///
  /// In en, this message translates to:
  /// **'Housing'**
  String get housing;

  /// No description provided for @events.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get events;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming Soon'**
  String get comingSoon;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @groups.
  ///
  /// In en, this message translates to:
  /// **'Groups'**
  String get groups;

  /// No description provided for @studentBuz.
  ///
  /// In en, this message translates to:
  /// **'Study Buz'**
  String get studentBuz;

  /// No description provided for @files.
  ///
  /// In en, this message translates to:
  /// **'Files'**
  String get files;

  /// No description provided for @createStudyGroup.
  ///
  /// In en, this message translates to:
  /// **'Create study group'**
  String get createStudyGroup;

  /// No description provided for @file.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get file;

  /// No description provided for @collaborateDiscussAndBoostYour.
  ///
  /// In en, this message translates to:
  /// **'Collaborate, discuss, and boost your learning experience by creating a study group'**
  String get collaborateDiscussAndBoostYour;

  /// No description provided for @groupName.
  ///
  /// In en, this message translates to:
  /// **'Group Name'**
  String get groupName;

  /// No description provided for @groupType.
  ///
  /// In en, this message translates to:
  /// **'Group Type'**
  String get groupType;

  /// No description provided for @groupDescription.
  ///
  /// In en, this message translates to:
  /// **'Group Description'**
  String get groupDescription;

  /// No description provided for @createGroup.
  ///
  /// In en, this message translates to:
  /// **'Create group'**
  String get createGroup;

  /// No description provided for @joinGroup.
  ///
  /// In en, this message translates to:
  /// **'Join group'**
  String get joinGroup;

  /// No description provided for @selectGroupType.
  ///
  /// In en, this message translates to:
  /// **'Select group type'**
  String get selectGroupType;

  /// No description provided for @public.
  ///
  /// In en, this message translates to:
  /// **'Public'**
  String get public;

  /// No description provided for @private.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get private;

  /// No description provided for @pleaseSelectAValidGroupType.
  ///
  /// In en, this message translates to:
  /// **'Please select a valid group type'**
  String get pleaseSelectAValidGroupType;

  /// No description provided for @inviteMembers.
  ///
  /// In en, this message translates to:
  /// **'Invite members'**
  String get inviteMembers;

  /// No description provided for @groupCreated.
  ///
  /// In en, this message translates to:
  /// **'Group created'**
  String get groupCreated;

  /// No description provided for @pleaseEnterAValidGroupDescription.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid group description'**
  String get pleaseEnterAValidGroupDescription;

  /// No description provided for @pleaseEnterAValidGroupName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid group name'**
  String get pleaseEnterAValidGroupName;

  /// No description provided for @noStudyGroups.
  ///
  /// In en, this message translates to:
  /// **'No study groups'**
  String get noStudyGroups;

  /// No description provided for @youDontBelongToAnyStudyGroups.
  ///
  /// In en, this message translates to:
  /// **'You don’t belong to any study groups yet. Tap on + to join a group or create one yourself.'**
  String get youDontBelongToAnyStudyGroups;

  /// No description provided for @noFilesAvailable.
  ///
  /// In en, this message translates to:
  /// **'No files available'**
  String get noFilesAvailable;

  /// No description provided for @youDontHaveAnyFiles.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have any files here yet.\nTap on + to upload a file or open one from a link'**
  String get youDontHaveAnyFiles;

  /// No description provided for @createFolder.
  ///
  /// In en, this message translates to:
  /// **'Create folder'**
  String get createFolder;

  /// No description provided for @openFileOrFolder.
  ///
  /// In en, this message translates to:
  /// **'Open file or folder'**
  String get openFileOrFolder;

  /// No description provided for @uploadFile.
  ///
  /// In en, this message translates to:
  /// **'Upload file'**
  String get uploadFile;

  /// No description provided for @folderName.
  ///
  /// In en, this message translates to:
  /// **'Folder Name'**
  String get folderName;

  /// No description provided for @folderCreated.
  ///
  /// In en, this message translates to:
  /// **'Folder created'**
  String get folderCreated;

  /// No description provided for @yourFolder200lFile.
  ///
  /// In en, this message translates to:
  /// **'Your folder - 200L Files has been created\n successfully!'**
  String get yourFolder200lFile;

  /// No description provided for @addFiles.
  ///
  /// In en, this message translates to:
  /// **'Add files'**
  String get addFiles;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @rename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get rename;

  /// No description provided for @move.
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get move;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @chooseFromFiles.
  ///
  /// In en, this message translates to:
  /// **'Choose from files'**
  String get chooseFromFiles;

  /// No description provided for @scanDocument.
  ///
  /// In en, this message translates to:
  /// **'Scan document'**
  String get scanDocument;

  /// No description provided for @shareFolder.
  ///
  /// In en, this message translates to:
  /// **'Share folder'**
  String get shareFolder;

  /// No description provided for @shareFolderText.
  ///
  /// In en, this message translates to:
  /// **'Share \"200L Files\" with your friends by sending them the folder ID displayed below.'**
  String get shareFolderText;

  /// No description provided for @folderId.
  ///
  /// In en, this message translates to:
  /// **'Folder ID'**
  String get folderId;

  /// No description provided for @copyId.
  ///
  /// In en, this message translates to:
  /// **'Copy ID'**
  String get copyId;

  /// No description provided for @shareId.
  ///
  /// In en, this message translates to:
  /// **'Share ID'**
  String get shareId;

  /// No description provided for @deleteFolder.
  ///
  /// In en, this message translates to:
  /// **'Delete folder?'**
  String get deleteFolder;

  /// No description provided for @areYouSureYouToLeave.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to leave \"200L Files\"\nfolder? All your files in it will be lost  '**
  String get areYouSureYouToLeave;

  /// No description provided for @folderDetails.
  ///
  /// In en, this message translates to:
  /// **'Folder details'**
  String get folderDetails;

  /// No description provided for @yesDelete.
  ///
  /// In en, this message translates to:
  /// **'Yes, delete'**
  String get yesDelete;

  /// No description provided for @yourStudyGroup.
  ///
  /// In en, this message translates to:
  /// **'Your study group - '**
  String get yourStudyGroup;

  /// No description provided for @hasBeenCreatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'has been created successfully!'**
  String get hasBeenCreatedSuccessfully;

  /// No description provided for @searchUserNameOrEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Search user name or email address'**
  String get searchUserNameOrEmailAddress;

  /// No description provided for @invite.
  ///
  /// In en, this message translates to:
  /// **'Invite'**
  String get invite;

  /// No description provided for @invited.
  ///
  /// In en, this message translates to:
  /// **'Invited'**
  String get invited;

  /// No description provided for @noSearchResult.
  ///
  /// In en, this message translates to:
  /// **'No search result'**
  String get noSearchResult;

  /// No description provided for @kindlyCheckYourSearchQueryAgain.
  ///
  /// In en, this message translates to:
  /// **'Kindly check your search query again'**
  String get kindlyCheckYourSearchQueryAgain;

  /// No description provided for @joinStudyGroup.
  ///
  /// In en, this message translates to:
  /// **'Join study group'**
  String get joinStudyGroup;

  /// No description provided for @searchGroupNameOrCode.
  ///
  /// In en, this message translates to:
  /// **'Search group name or code'**
  String get searchGroupNameOrCode;

  /// No description provided for @joined.
  ///
  /// In en, this message translates to:
  /// **'Joined'**
  String get joined;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @recents.
  ///
  /// In en, this message translates to:
  /// **'Recents'**
  String get recents;

  /// No description provided for @forYou.
  ///
  /// In en, this message translates to:
  /// **'For you'**
  String get forYou;

  /// No description provided for @organiseAndShare.
  ///
  /// In en, this message translates to:
  /// **'Organise and share your files easily'**
  String get organiseAndShare;

  /// No description provided for @addFile.
  ///
  /// In en, this message translates to:
  /// **'Add a file'**
  String get addFile;

  /// No description provided for @addNew.
  ///
  /// In en, this message translates to:
  /// **'Add new'**
  String get addNew;

  /// No description provided for @interactWithColleagues.
  ///
  /// In en, this message translates to:
  /// **'Interact with your colleagues'**
  String get interactWithColleagues;

  /// No description provided for @inviteYourFriends.
  ///
  /// In en, this message translates to:
  /// **'Invite your friends to enjoy the fun'**
  String get inviteYourFriends;

  /// No description provided for @inviteFriends.
  ///
  /// In en, this message translates to:
  /// **'Invite friends'**
  String get inviteFriends;

  /// No description provided for @continueWithKornaAi.
  ///
  /// In en, this message translates to:
  /// **'Continue with CornrAI'**
  String get continueWithKornaAi;

  /// No description provided for @yourRecentSessionsWithKornaAi.
  ///
  /// In en, this message translates to:
  /// **'Your recent sessions with CornrAI will be listed here for easy access'**
  String get yourRecentSessionsWithKornaAi;

  /// No description provided for @groupInfo.
  ///
  /// In en, this message translates to:
  /// **'Group info'**
  String get groupInfo;

  /// No description provided for @leaveGroup.
  ///
  /// In en, this message translates to:
  /// **'Leave group'**
  String get leaveGroup;

  /// No description provided for @members.
  ///
  /// In en, this message translates to:
  /// **'members'**
  String get members;

  /// No description provided for @member.
  ///
  /// In en, this message translates to:
  /// **'member'**
  String get member;

  /// No description provided for @leaveGroupQuestion.
  ///
  /// In en, this message translates to:
  /// **'Leave group?'**
  String get leaveGroupQuestion;

  /// No description provided for @areYouSureYouWantToLeave.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to leave '**
  String get areYouSureYouWantToLeave;

  /// No description provided for @allYourChatsAndFilesWillBeLost.
  ///
  /// In en, this message translates to:
  /// **'All your chats and files will be lost.'**
  String get allYourChatsAndFilesWillBeLost;

  /// No description provided for @yesLeave.
  ///
  /// In en, this message translates to:
  /// **'Yes, leave'**
  String get yesLeave;

  /// No description provided for @noCancel.
  ///
  /// In en, this message translates to:
  /// **'No, cancel'**
  String get noCancel;

  /// No description provided for @removeMember.
  ///
  /// In en, this message translates to:
  /// **'Remove member?'**
  String get removeMember;

  /// No description provided for @areYouSureYouWantToRemove.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to remove '**
  String get areYouSureYouWantToRemove;

  /// No description provided for @yesRemove.
  ///
  /// In en, this message translates to:
  /// **'Yes, remove'**
  String get yesRemove;

  /// No description provided for @memberInfo.
  ///
  /// In en, this message translates to:
  /// **'Member info'**
  String get memberInfo;

  /// No description provided for @makeAdmin.
  ///
  /// In en, this message translates to:
  /// **'Make admin'**
  String get makeAdmin;

  /// No description provided for @removeFromGroup.
  ///
  /// In en, this message translates to:
  /// **'Remove from group'**
  String get removeFromGroup;

  /// No description provided for @editGroupInfo.
  ///
  /// In en, this message translates to:
  /// **'Edit group info'**
  String get editGroupInfo;

  /// No description provided for @yourRecentFiles.
  ///
  /// In en, this message translates to:
  /// **'Your recent files and folders will appear here so they’re easy to find'**
  String get yourRecentFiles;

  /// No description provided for @studyGroupYouCreate.
  ///
  /// In en, this message translates to:
  /// **'Study groups that you create or belong to will appear here'**
  String get studyGroupYouCreate;

  /// No description provided for @switchAppMode.
  ///
  /// In en, this message translates to:
  /// **'Switch app mode'**
  String get switchAppMode;

  /// No description provided for @yourProfile.
  ///
  /// In en, this message translates to:
  /// **'Your profile'**
  String get yourProfile;

  /// No description provided for @accountInfo.
  ///
  /// In en, this message translates to:
  /// **'Account information'**
  String get accountInfo;

  /// No description provided for @updatePersonalDetails.
  ///
  /// In en, this message translates to:
  /// **'Update your personal details'**
  String get updatePersonalDetails;

  /// No description provided for @securitySettings.
  ///
  /// In en, this message translates to:
  /// **'Security settings'**
  String get securitySettings;

  /// No description provided for @changePasswordAndBiometrics.
  ///
  /// In en, this message translates to:
  /// **'Change your password and biometrics'**
  String get changePasswordAndBiometrics;

  /// No description provided for @preferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get preferences;

  /// No description provided for @customiseNotificationsAndAppTheme.
  ///
  /// In en, this message translates to:
  /// **'Customise notifications and app theme'**
  String get customiseNotificationsAndAppTheme;

  /// No description provided for @getHelp.
  ///
  /// In en, this message translates to:
  /// **'Get help'**
  String get getHelp;

  /// No description provided for @contactSupport.
  ///
  /// In en, this message translates to:
  /// **'Contact support and resolve your issues'**
  String get contactSupport;

  /// No description provided for @aboutUs.
  ///
  /// In en, this message translates to:
  /// **'About us'**
  String get aboutUs;

  /// No description provided for @viewFAQs.
  ///
  /// In en, this message translates to:
  /// **'View FAQs, terms, policies and our blog'**
  String get viewFAQs;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logOut;

  /// No description provided for @revokeAdminPermission.
  ///
  /// In en, this message translates to:
  /// **'Revoke admin permission'**
  String get revokeAdminPermission;

  /// No description provided for @inviteMember.
  ///
  /// In en, this message translates to:
  /// **'Invite member'**
  String get inviteMember;

  /// No description provided for @admin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get admin;

  /// No description provided for @personalDetails.
  ///
  /// In en, this message translates to:
  /// **'Personal details'**
  String get personalDetails;

  /// No description provided for @keepYourDetails.
  ///
  /// In en, this message translates to:
  /// **'Keep your details updated'**
  String get keepYourDetails;

  /// No description provided for @institutionInformation.
  ///
  /// In en, this message translates to:
  /// **'Institution information'**
  String get institutionInformation;

  /// No description provided for @updateAcademicsDetails.
  ///
  /// In en, this message translates to:
  /// **'Update your academic details'**
  String get updateAcademicsDetails;

  /// No description provided for @protectYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Protect your account by keeping your details accurate'**
  String get protectYourAccount;

  /// No description provided for @keepYourAcademicProfileUpToDateWithTheLatestInfo.
  ///
  /// In en, this message translates to:
  /// **'Keep your academic profile up-to-date with the latest information'**
  String get keepYourAcademicProfileUpToDateWithTheLatestInfo;

  /// No description provided for @changeYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Change your password'**
  String get changeYourPassword;

  /// No description provided for @biometrics.
  ///
  /// In en, this message translates to:
  /// **'Biometrics'**
  String get biometrics;

  /// No description provided for @useYourDeviceBiometricsToLog.
  ///
  /// In en, this message translates to:
  /// **'Use your device biometrics to log in'**
  String get useYourDeviceBiometricsToLog;

  /// No description provided for @updateYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Update your password to keep your account safe and secure'**
  String get updateYourPassword;

  /// No description provided for @oldPassword.
  ///
  /// In en, this message translates to:
  /// **'Old Password'**
  String get oldPassword;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get changePassword;

  /// No description provided for @atLeastEightChar.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get atLeastEightChar;

  /// No description provided for @oneNumericChar.
  ///
  /// In en, this message translates to:
  /// **'One numeric character'**
  String get oneNumericChar;

  /// No description provided for @oneUppercaseChar.
  ///
  /// In en, this message translates to:
  /// **'One uppercase letter'**
  String get oneUppercaseChar;

  /// No description provided for @oneSpecialChar.
  ///
  /// In en, this message translates to:
  /// **'One special character'**
  String get oneSpecialChar;

  /// No description provided for @notification.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notification;

  /// No description provided for @updateYourNotificationExperience.
  ///
  /// In en, this message translates to:
  /// **'Update your notification experience'**
  String get updateYourNotificationExperience;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @customiseYourAppTheme.
  ///
  /// In en, this message translates to:
  /// **'Customise your app theme'**
  String get customiseYourAppTheme;

  /// No description provided for @pushNotifications.
  ///
  /// In en, this message translates to:
  /// **'Push notifications'**
  String get pushNotifications;

  /// No description provided for @emailNotifications.
  ///
  /// In en, this message translates to:
  /// **'Email notifications'**
  String get emailNotifications;

  /// No description provided for @selectAppTheme.
  ///
  /// In en, this message translates to:
  /// **'Select app theme'**
  String get selectAppTheme;

  /// No description provided for @sameAsDevice.
  ///
  /// In en, this message translates to:
  /// **'Same as device'**
  String get sameAsDevice;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// No description provided for @sendUsAnEmail.
  ///
  /// In en, this message translates to:
  /// **'Send us an email'**
  String get sendUsAnEmail;

  /// No description provided for @contactUsOnWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Contact us on WhatsApp'**
  String get contactUsOnWhatsApp;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @whatsApp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get whatsApp;

  /// No description provided for @call.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get call;

  /// No description provided for @giveUsAPhoneCall.
  ///
  /// In en, this message translates to:
  /// **'Give us a phone call'**
  String get giveUsAPhoneCall;

  /// No description provided for @goThroughOurFAQ.
  ///
  /// In en, this message translates to:
  /// **'Go through our Frequently Asked Questions'**
  String get goThroughOurFAQ;

  /// No description provided for @viewOurTermsAndConditions.
  ///
  /// In en, this message translates to:
  /// **'View our terms and conditions'**
  String get viewOurTermsAndConditions;

  /// No description provided for @readOurBlogPosts.
  ///
  /// In en, this message translates to:
  /// **'Read our blog posts'**
  String get readOurBlogPosts;

  /// No description provided for @faq.
  ///
  /// In en, this message translates to:
  /// **'FAQ'**
  String get faq;

  /// No description provided for @blog.
  ///
  /// In en, this message translates to:
  /// **'Blog'**
  String get blog;

  /// No description provided for @snapToSolve.
  ///
  /// In en, this message translates to:
  /// **'Snap to \nsolve'**
  String get snapToSolve;

  /// No description provided for @documentSummarizer.
  ///
  /// In en, this message translates to:
  /// **'Document \nsummarizer'**
  String get documentSummarizer;

  /// No description provided for @quizGenerator.
  ///
  /// In en, this message translates to:
  /// **'Quiz \ngenerator'**
  String get quizGenerator;

  /// No description provided for @flashCardGenerator.
  ///
  /// In en, this message translates to:
  /// **'Flash card generator'**
  String get flashCardGenerator;

  /// No description provided for @hiHowMayIHelpYouToday.
  ///
  /// In en, this message translates to:
  /// **'Hi, how may I help you today?'**
  String get hiHowMayIHelpYouToday;

  /// No description provided for @uploadDocument.
  ///
  /// In en, this message translates to:
  /// **'Upload document'**
  String get uploadDocument;

  /// No description provided for @tapToUploadFile.
  ///
  /// In en, this message translates to:
  /// **'Tap to upload file'**
  String get tapToUploadFile;

  /// No description provided for @quizTitle.
  ///
  /// In en, this message translates to:
  /// **'Quiz Title'**
  String get quizTitle;

  /// No description provided for @totalQuestions.
  ///
  /// In en, this message translates to:
  /// **'Total Questions'**
  String get totalQuestions;

  /// No description provided for @generateShortQuiz.
  ///
  /// In en, this message translates to:
  /// **'Generate short quiz'**
  String get generateShortQuiz;

  /// No description provided for @generateQuiz.
  ///
  /// In en, this message translates to:
  /// **'Generate quiz'**
  String get generateQuiz;

  /// No description provided for @chooseDocument.
  ///
  /// In en, this message translates to:
  /// **'Choose document'**
  String get chooseDocument;

  /// No description provided for @generatingQuiz.
  ///
  /// In en, this message translates to:
  /// **'Generating quiz'**
  String get generatingQuiz;

  /// No description provided for @thisMayTakeAFewMinutes.
  ///
  /// In en, this message translates to:
  /// **'This may take a few minutes...'**
  String get thisMayTakeAFewMinutes;

  /// No description provided for @quizIsReady.
  ///
  /// In en, this message translates to:
  /// **'Quiz is ready'**
  String get quizIsReady;

  /// No description provided for @options.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get options;

  /// No description provided for @timer.
  ///
  /// In en, this message translates to:
  /// **'Timer'**
  String get timer;

  /// No description provided for @howLongTheQuizWillLast.
  ///
  /// In en, this message translates to:
  /// **'How long the quiz will last'**
  String get howLongTheQuizWillLast;

  /// No description provided for @negativeMarking.
  ///
  /// In en, this message translates to:
  /// **'Negative marking'**
  String get negativeMarking;

  /// No description provided for @deductMarksForWrongAnswers.
  ///
  /// In en, this message translates to:
  /// **'Deduct marks for wrong answers'**
  String get deductMarksForWrongAnswers;

  /// No description provided for @recentSessions.
  ///
  /// In en, this message translates to:
  /// **'Recent sessions'**
  String get recentSessions;

  /// No description provided for @playFlashcards.
  ///
  /// In en, this message translates to:
  /// **'Play flashcards'**
  String get playFlashcards;

  /// No description provided for @flashcardTitle.
  ///
  /// In en, this message translates to:
  /// **'Flashcard Title'**
  String get flashcardTitle;

  /// No description provided for @totalCards.
  ///
  /// In en, this message translates to:
  /// **'Total Cards'**
  String get totalCards;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @tapCardToFlip.
  ///
  /// In en, this message translates to:
  /// **'Tap card to flip'**
  String get tapCardToFlip;

  /// No description provided for @hint.
  ///
  /// In en, this message translates to:
  /// **'Hint'**
  String get hint;

  /// No description provided for @okayThanks.
  ///
  /// In en, this message translates to:
  /// **'Okay, thanks'**
  String get okayThanks;

  /// No description provided for @documentTitle.
  ///
  /// In en, this message translates to:
  /// **'Document Title'**
  String get documentTitle;

  /// No description provided for @summarize.
  ///
  /// In en, this message translates to:
  /// **'Summarize'**
  String get summarize;

  /// No description provided for @shareFile.
  ///
  /// In en, this message translates to:
  /// **'Share file'**
  String get shareFile;

  /// No description provided for @fileId.
  ///
  /// In en, this message translates to:
  /// **'File ID'**
  String get fileId;

  /// No description provided for @fileDetails.
  ///
  /// In en, this message translates to:
  /// **'File details'**
  String get fileDetails;

  /// No description provided for @type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get type;

  /// No description provided for @createdBy.
  ///
  /// In en, this message translates to:
  /// **'Created by'**
  String get createdBy;

  /// No description provided for @size.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get size;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @addedBY.
  ///
  /// In en, this message translates to:
  /// **'Added by'**
  String get addedBY;

  /// No description provided for @created.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get created;

  /// No description provided for @added.
  ///
  /// In en, this message translates to:
  /// **'Added'**
  String get added;

  /// No description provided for @deleteFile.
  ///
  /// In en, this message translates to:
  /// **'Delete file?'**
  String get deleteFile;

  /// No description provided for @renameFolder.
  ///
  /// In en, this message translates to:
  /// **'Rename folder'**
  String get renameFolder;

  /// No description provided for @openFile.
  ///
  /// In en, this message translates to:
  /// **'Open file'**
  String get openFile;

  /// No description provided for @enterFileOrFolderId.
  ///
  /// In en, this message translates to:
  /// **'Enter file or folder ID'**
  String get enterFileOrFolderId;

  /// No description provided for @addFil.
  ///
  /// In en, this message translates to:
  /// **'Add file'**
  String get addFil;

  /// No description provided for @addFolder.
  ///
  /// In en, this message translates to:
  /// **'Add folder'**
  String get addFolder;

  /// No description provided for @moveHere.
  ///
  /// In en, this message translates to:
  /// **'Move here'**
  String get moveHere;

  /// No description provided for @moveFile.
  ///
  /// In en, this message translates to:
  /// **'Move file'**
  String get moveFile;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @fileMoved.
  ///
  /// In en, this message translates to:
  /// **'File moved'**
  String get fileMoved;

  /// No description provided for @tapTheButtonBelowToLogInAgainWithYourFaceID.
  ///
  /// In en, this message translates to:
  /// **'Tap the button below to log in again with your FaceID/Fingerprint.'**
  String get tapTheButtonBelowToLogInAgainWithYourFaceID;

  /// No description provided for @hi.
  ///
  /// In en, this message translates to:
  /// **'Hi'**
  String get hi;

  /// No description provided for @takeAPictureOfYourQuestion.
  ///
  /// In en, this message translates to:
  /// **'Take a picture of your question'**
  String get takeAPictureOfYourQuestion;

  /// No description provided for @snapAndUpload.
  ///
  /// In en, this message translates to:
  /// **'Snap and upload'**
  String get snapAndUpload;

  /// No description provided for @ensureYouGrantStudentCornrThePermissionToUse.
  ///
  /// In en, this message translates to:
  /// **'Ensure you grant StudentCornr the permission to use your camera and microphone to capture the question.'**
  String get ensureYouGrantStudentCornrThePermissionToUse;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @cornrAI.
  ///
  /// In en, this message translates to:
  /// **'CornrAI™'**
  String get cornrAI;

  /// No description provided for @youDidAGreatJob.
  ///
  /// In en, this message translates to:
  /// **'You did a great job! Keep it up and with more practices you\'ll even become better'**
  String get youDidAGreatJob;

  /// No description provided for @greatJob.
  ///
  /// In en, this message translates to:
  /// **'Great Job'**
  String get greatJob;

  /// No description provided for @generatingFlashcards.
  ///
  /// In en, this message translates to:
  /// **'Generating \nFlashcards'**
  String get generatingFlashcards;

  /// No description provided for @summarizingYourFile.
  ///
  /// In en, this message translates to:
  /// **'Summarizing your file'**
  String get summarizingYourFile;

  /// No description provided for @sendDocument.
  ///
  /// In en, this message translates to:
  /// **'Send Document'**
  String get sendDocument;

  /// No description provided for @sendPhoto.
  ///
  /// In en, this message translates to:
  /// **'Send Photo'**
  String get sendPhoto;

  /// No description provided for @groupsYouMightLike.
  ///
  /// In en, this message translates to:
  /// **'Groups you might like'**
  String get groupsYouMightLike;

  /// No description provided for @seeMore.
  ///
  /// In en, this message translates to:
  /// **'See more'**
  String get seeMore;

  /// No description provided for @contactTeamSupport.
  ///
  /// In en, this message translates to:
  /// **'Contact Support'**
  String get contactTeamSupport;

  /// No description provided for @referralCode.
  ///
  /// In en, this message translates to:
  /// **'Referral Code'**
  String get referralCode;

  /// No description provided for @university.
  ///
  /// In en, this message translates to:
  /// **'University'**
  String get university;

  /// No description provided for @polytechnic.
  ///
  /// In en, this message translates to:
  /// **'Polytechnic'**
  String get polytechnic;

  /// No description provided for @collegeOfEducation.
  ///
  /// In en, this message translates to:
  /// **'College of Education'**
  String get collegeOfEducation;

  /// No description provided for @others.
  ///
  /// In en, this message translates to:
  /// **'Others'**
  String get others;

  /// No description provided for @kindlySelectYourSchoolType.
  ///
  /// In en, this message translates to:
  /// **'Kindly select your School Type'**
  String get kindlySelectYourSchoolType;

  /// No description provided for @selectLevel.
  ///
  /// In en, this message translates to:
  /// **'Select Level'**
  String get selectLevel;

  /// No description provided for @yourSubscription.
  ///
  /// In en, this message translates to:
  /// **'Your subscription'**
  String get yourSubscription;

  /// No description provided for @manageYourAccountSubscription.
  ///
  /// In en, this message translates to:
  /// **'Manage your account subscription'**
  String get manageYourAccountSubscription;

  /// No description provided for @premiumSubscription.
  ///
  /// In en, this message translates to:
  /// **'Premium subscription'**
  String get premiumSubscription;

  /// No description provided for @unlimitedCoinsPerMonth.
  ///
  /// In en, this message translates to:
  /// **'Unlimited coins per month'**
  String get unlimitedCoinsPerMonth;

  /// No description provided for @autoRenewSubscription.
  ///
  /// In en, this message translates to:
  /// **'Auto renew subscription'**
  String get autoRenewSubscription;

  /// No description provided for @updateCardDetails.
  ///
  /// In en, this message translates to:
  /// **'Update card details'**
  String get updateCardDetails;

  /// No description provided for @cancelSubscription.
  ///
  /// In en, this message translates to:
  /// **'Cancel subscription'**
  String get cancelSubscription;

  /// No description provided for @yesProceed.
  ///
  /// In en, this message translates to:
  /// **'Yes, proceed'**
  String get yesProceed;

  /// No description provided for @subscriptionCancelled.
  ///
  /// In en, this message translates to:
  /// **'Subscription cancelled'**
  String get subscriptionCancelled;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @referAndEarnCoins.
  ///
  /// In en, this message translates to:
  /// **'Refer and earn coins'**
  String get referAndEarnCoins;

  /// No description provided for @earnUpTo20Coin.
  ///
  /// In en, this message translates to:
  /// **'Earn up to 20 coins when your friends sign up with your referral code and use any CornrAI feature at least 5 times.'**
  String get earnUpTo20Coin;

  /// No description provided for @shareInvite.
  ///
  /// In en, this message translates to:
  /// **'Share invite'**
  String get shareInvite;

  /// No description provided for @viewEarnings.
  ///
  /// In en, this message translates to:
  /// **'View earnings'**
  String get viewEarnings;

  /// No description provided for @yourRewards.
  ///
  /// In en, this message translates to:
  /// **'Your rewards'**
  String get yourRewards;

  /// No description provided for @noReferralsYet.
  ///
  /// In en, this message translates to:
  /// **'No referrals yet'**
  String get noReferralsYet;

  /// No description provided for @yourConfirmedInvitesWillAppearHere.
  ///
  /// In en, this message translates to:
  /// **'Your confirmed invites will appear here.'**
  String get yourConfirmedInvitesWillAppearHere;

  /// No description provided for @referrals.
  ///
  /// In en, this message translates to:
  /// **'Referrals'**
  String get referrals;

  /// No description provided for @milestones.
  ///
  /// In en, this message translates to:
  /// **'Milestones'**
  String get milestones;

  /// No description provided for @claim.
  ///
  /// In en, this message translates to:
  /// **'Claim'**
  String get claim;

  /// No description provided for @claimed.
  ///
  /// In en, this message translates to:
  /// **'Claimed'**
  String get claimed;

  /// No description provided for @oneThousand.
  ///
  /// In en, this message translates to:
  /// **'₦1,000'**
  String get oneThousand;

  /// No description provided for @oneThousandFiveHundred.
  ///
  /// In en, this message translates to:
  /// **'₦1,500'**
  String get oneThousandFiveHundred;

  /// No description provided for @basicSubscription.
  ///
  /// In en, this message translates to:
  /// **'Basic subscription'**
  String get basicSubscription;

  /// No description provided for @fiveHundredCoins.
  ///
  /// In en, this message translates to:
  /// **'500 coins'**
  String get fiveHundredCoins;

  /// No description provided for @availableCoins.
  ///
  /// In en, this message translates to:
  /// **'Available coins'**
  String get availableCoins;

  /// No description provided for @recentActivity.
  ///
  /// In en, this message translates to:
  /// **'Recent activity'**
  String get recentActivity;

  /// No description provided for @watchAnAd.
  ///
  /// In en, this message translates to:
  /// **'Watch an ad'**
  String get watchAnAd;

  /// No description provided for @fiveCoin.
  ///
  /// In en, this message translates to:
  /// **'5 coins'**
  String get fiveCoin;

  /// No description provided for @free.
  ///
  /// In en, this message translates to:
  /// **'FREE'**
  String get free;

  /// No description provided for @addCoins.
  ///
  /// In en, this message translates to:
  /// **'Add coins'**
  String get addCoins;

  /// No description provided for @watchAd.
  ///
  /// In en, this message translates to:
  /// **'Watch ad'**
  String get watchAd;

  /// No description provided for @purchaseSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Purchase successful'**
  String get purchaseSuccessful;

  /// No description provided for @fiveHundredCoinsHaveBeenAdded.
  ///
  /// In en, this message translates to:
  /// **'500 coins have been added to your coin balance'**
  String get fiveHundredCoinsHaveBeenAdded;

  /// No description provided for @youCanEnjoyUnlimitedCoinsTill.
  ///
  /// In en, this message translates to:
  /// **'You can enjoy unlimited coins for one month'**
  String get youCanEnjoyUnlimitedCoinsTill;

  /// No description provided for @purchaseFailed.
  ///
  /// In en, this message translates to:
  /// **'Purchase failed'**
  String get purchaseFailed;

  /// No description provided for @pleaseTryAgainLaterOrContactOurSupportTeam.
  ///
  /// In en, this message translates to:
  /// **'Please try again later or contact our support team.'**
  String get pleaseTryAgainLaterOrContactOurSupportTeam;

  /// No description provided for @noRecentActivity.
  ///
  /// In en, this message translates to:
  /// **'No recent activity'**
  String get noRecentActivity;

  /// No description provided for @yourRecentActivityWillAppearHere.
  ///
  /// In en, this message translates to:
  /// **'Your recent activity will appear here'**
  String get yourRecentActivityWillAppearHere;

  /// No description provided for @unlimited.
  ///
  /// In en, this message translates to:
  /// **'Unlimited ∞'**
  String get unlimited;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;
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
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
