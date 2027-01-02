import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_cs.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    ...GlobalMaterialLocalizations.delegates,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('cs'),
    Locale('en')
  ];

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navWork.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get navWork;

  /// No description provided for @navEngineering.
  ///
  /// In en, this message translates to:
  /// **'Engineering'**
  String get navEngineering;

  /// No description provided for @navExperience.
  ///
  /// In en, this message translates to:
  /// **'Experience'**
  String get navExperience;

  /// No description provided for @navStack.
  ///
  /// In en, this message translates to:
  /// **'Skills'**
  String get navStack;

  /// No description provided for @navAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get navAbout;

  /// No description provided for @navContact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get navContact;

  /// No description provided for @coverBrno.
  ///
  /// In en, this message translates to:
  /// **'On-site in Brno from February 2027'**
  String get coverBrno;

  /// No description provided for @roleDetails.
  ///
  /// In en, this message translates to:
  /// **'Role details'**
  String get roleDetails;

  /// No description provided for @engineeringDetails.
  ///
  /// In en, this message translates to:
  /// **'Technical details'**
  String get engineeringDetails;

  /// No description provided for @contactMore.
  ///
  /// In en, this message translates to:
  /// **'More ways to connect'**
  String get contactMore;

  /// No description provided for @roleNatHealth.
  ///
  /// In en, this message translates to:
  /// **'Replaced paper claims with instant NFC card checks and brought live NatRing readings to mobile.'**
  String get roleNatHealth;

  /// No description provided for @roleEskadenia.
  ///
  /// In en, this message translates to:
  /// **'Made clinical screens smoother and rebuilt hospital and university apps without downtime.'**
  String get roleEskadenia;

  /// No description provided for @roleSolutions.
  ///
  /// In en, this message translates to:
  /// **'Launched the rewards and video apps on time with a shared Flutter design system.'**
  String get roleSolutions;

  /// No description provided for @roleFais.
  ///
  /// In en, this message translates to:
  /// **'Helped more shoppers complete checkout and reduced support requests for failed orders.'**
  String get roleFais;

  /// No description provided for @navResume.
  ///
  /// In en, this message translates to:
  /// **'CV'**
  String get navResume;

  /// No description provided for @introLocation.
  ///
  /// In en, this message translates to:
  /// **'Amman, Jordan; Brno from February 2027'**
  String get introLocation;

  /// No description provided for @sectionEducation.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get sectionEducation;

  /// No description provided for @sectionCertifications.
  ///
  /// In en, this message translates to:
  /// **'Certifications'**
  String get sectionCertifications;

  /// No description provided for @contactReplyWindow.
  ///
  /// In en, this message translates to:
  /// **'Replies within 24 hours, in English or Arabic'**
  String get contactReplyWindow;

  /// No description provided for @contactSendEmailBtn.
  ///
  /// In en, this message translates to:
  /// **'Send email'**
  String get contactSendEmailBtn;

  /// No description provided for @contactCopyAddressBtn.
  ///
  /// In en, this message translates to:
  /// **'Copy address'**
  String get contactCopyAddressBtn;

  /// No description provided for @contactCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get contactCopied;

  /// No description provided for @contactCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t copy. Select the email address and copy it manually.'**
  String get contactCopyFailed;

  /// No description provided for @skillsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No skills in this category yet'**
  String get skillsEmptyTitle;

  /// Shown in the Skills section when the search finds nothing.
  ///
  /// In en, this message translates to:
  /// **'No skills match “{query}”'**
  String skillsNoMatch(String query);

  /// No description provided for @skillsNoMatchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by tool or topic, for example Kotlin or offline sync.'**
  String get skillsNoMatchHint;

  /// No description provided for @skillsEmptyShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show all skills'**
  String get skillsEmptyShowAll;

  /// No description provided for @keyboardHintTitle.
  ///
  /// In en, this message translates to:
  /// **'Keyboard shortcuts'**
  String get keyboardHintTitle;

  /// No description provided for @keyboardHintDigits.
  ///
  /// In en, this message translates to:
  /// **'1–7   Jump to section'**
  String get keyboardHintDigits;

  /// No description provided for @keyboardHintArrows.
  ///
  /// In en, this message translates to:
  /// **'Scroll up or down'**
  String get keyboardHintArrows;

  /// No description provided for @keyboardHintHome.
  ///
  /// In en, this message translates to:
  /// **'Home   First section'**
  String get keyboardHintHome;

  /// No description provided for @keyboardHintEnd.
  ///
  /// In en, this message translates to:
  /// **'End   Last section'**
  String get keyboardHintEnd;

  /// No description provided for @closeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closeTooltip;

  /// No description provided for @shortcutJumpPrimary.
  ///
  /// In en, this message translates to:
  /// **'Jump to Work / Experience / Engineering'**
  String get shortcutJumpPrimary;

  /// No description provided for @shortcutJumpSecondary.
  ///
  /// In en, this message translates to:
  /// **'Jump to Skills / About / Contact'**
  String get shortcutJumpSecondary;

  /// No description provided for @shortcutToggleTheme.
  ///
  /// In en, this message translates to:
  /// **'Toggle theme mode'**
  String get shortcutToggleTheme;

  /// No description provided for @shortcutToggleAudio.
  ///
  /// In en, this message translates to:
  /// **'Mute / unmute audio'**
  String get shortcutToggleAudio;

  /// No description provided for @shortcutViewCv.
  ///
  /// In en, this message translates to:
  /// **'View CV'**
  String get shortcutViewCv;

  /// No description provided for @showHelpShortcut.
  ///
  /// In en, this message translates to:
  /// **'Show this help'**
  String get showHelpShortcut;

  /// No description provided for @changeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change language'**
  String get changeLanguage;

  /// No description provided for @changeLanguageCurrent.
  ///
  /// In en, this message translates to:
  /// **'Change language. Current: {code}'**
  String changeLanguageCurrent(String code);

  /// No description provided for @switchToLightMode.
  ///
  /// In en, this message translates to:
  /// **'Switch to light mode'**
  String get switchToLightMode;

  /// No description provided for @switchToDarkMode.
  ///
  /// In en, this message translates to:
  /// **'Switch to dark mode'**
  String get switchToDarkMode;

  /// No description provided for @muteSoundEffects.
  ///
  /// In en, this message translates to:
  /// **'Mute sound effects'**
  String get muteSoundEffects;

  /// No description provided for @enableSoundEffects.
  ///
  /// In en, this message translates to:
  /// **'Enable sound effects'**
  String get enableSoundEffects;

  /// No description provided for @openNavigationMenu.
  ///
  /// In en, this message translates to:
  /// **'Open navigation menu'**
  String get openNavigationMenu;

  /// No description provided for @menuLabel.
  ///
  /// In en, this message translates to:
  /// **'MENU'**
  String get menuLabel;

  /// No description provided for @sectionNavigationLabel.
  ///
  /// In en, this message translates to:
  /// **'Section navigation'**
  String get sectionNavigationLabel;

  /// No description provided for @downloadResumePdf.
  ///
  /// In en, this message translates to:
  /// **'Download CV (PDF)'**
  String get downloadResumePdf;

  /// No description provided for @previousSection.
  ///
  /// In en, this message translates to:
  /// **'Previous section'**
  String get previousSection;

  /// No description provided for @engineeringTopic.
  ///
  /// In en, this message translates to:
  /// **'Topic'**
  String get engineeringTopic;

  /// No description provided for @previousTopic.
  ///
  /// In en, this message translates to:
  /// **'Previous topic'**
  String get previousTopic;

  /// No description provided for @nextTopic.
  ///
  /// In en, this message translates to:
  /// **'Next topic'**
  String get nextTopic;

  /// No description provided for @nextSection.
  ///
  /// In en, this message translates to:
  /// **'Next section'**
  String get nextSection;

  /// No description provided for @scrollToTop.
  ///
  /// In en, this message translates to:
  /// **'Scroll to top'**
  String get scrollToTop;

  /// No description provided for @resumeOpenError.
  ///
  /// In en, this message translates to:
  /// **'Could not open resume — visit {publicUrl}'**
  String resumeOpenError(Object publicUrl);

  /// No description provided for @projectOpenError.
  ///
  /// In en, this message translates to:
  /// **'Could not open {url}'**
  String projectOpenError(Object url);

  /// No description provided for @viewMyWork.
  ///
  /// In en, this message translates to:
  /// **'View work'**
  String get viewMyWork;

  /// No description provided for @downloadResume.
  ///
  /// In en, this message translates to:
  /// **'Download CV'**
  String get downloadResume;

  /// Intro cover copy (the original design); downloadResume carries the site-wide wording.
  ///
  /// In en, this message translates to:
  /// **'Download CV'**
  String get introDownloadResume;

  /// No description provided for @introSeniorEngineer.
  ///
  /// In en, this message translates to:
  /// **'Senior mobile engineer'**
  String get introSeniorEngineer;

  /// No description provided for @introSummary.
  ///
  /// In en, this message translates to:
  /// **'I build secure mobile apps that are easy to use.'**
  String get introSummary;

  /// No description provided for @introAvailability.
  ///
  /// In en, this message translates to:
  /// **'Based in Amman. Available now for remote and contract work.'**
  String get introAvailability;

  /// No description provided for @introEmailMe.
  ///
  /// In en, this message translates to:
  /// **'Start a conversation'**
  String get introEmailMe;

  /// Intro cover copy (the original design); introSeniorEngineer carries the site-wide wording.
  ///
  /// In en, this message translates to:
  /// **'Senior Flutter & Android engineer'**
  String get introRoleLine;

  /// No description provided for @introWorkEligibility.
  ///
  /// In en, this message translates to:
  /// **'Moving to Brno in February 2027'**
  String get introWorkEligibility;

  /// No description provided for @introAvailableContracts.
  ///
  /// In en, this message translates to:
  /// **'Available for contracts'**
  String get introAvailableContracts;

  /// No description provided for @footerRightsReserved.
  ///
  /// In en, this message translates to:
  /// **'© 2027 Abdallah Alhyari'**
  String get footerRightsReserved;

  /// No description provided for @contactCall.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get contactCall;

  /// No description provided for @contactWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get contactWhatsapp;

  /// No description provided for @cardFactStudyValue.
  ///
  /// In en, this message translates to:
  /// **'M.Sc. Open Informatics, Mendel University, from February 2027'**
  String get cardFactStudyValue;

  /// No description provided for @cardFactPermitValue.
  ///
  /// In en, this message translates to:
  /// **'Not needed in Czechia while studying full-time'**
  String get cardFactPermitValue;

  /// No description provided for @contactVcard.
  ///
  /// In en, this message translates to:
  /// **'Contact card'**
  String get contactVcard;

  /// No description provided for @contactLinkedin.
  ///
  /// In en, this message translates to:
  /// **'LinkedIn'**
  String get contactLinkedin;

  /// No description provided for @contactGithub.
  ///
  /// In en, this message translates to:
  /// **'GitHub'**
  String get contactGithub;

  /// No description provided for @semanticPortrait.
  ///
  /// In en, this message translates to:
  /// **'Portrait of Abdallah Alhyari'**
  String get semanticPortrait;

  /// No description provided for @semanticTitle.
  ///
  /// In en, this message translates to:
  /// **'Abdallah Alhyari, Senior Mobile Engineer'**
  String get semanticTitle;

  /// No description provided for @introTechStack.
  ///
  /// In en, this message translates to:
  /// **'Flutter, Android (Kotlin), iOS, Clean Architecture, BLoC & GoRouter, offline-first SQLCipher, NFC APDU, BLE & ECG telemetry, JWT security, CI design-system guardrails'**
  String get introTechStack;

  /// No description provided for @introBasedIn.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get introBasedIn;

  /// No description provided for @introStatus.
  ///
  /// In en, this message translates to:
  /// **'Availability'**
  String get introStatus;

  /// No description provided for @introOpenForRoles.
  ///
  /// In en, this message translates to:
  /// **'Open to senior mobile roles'**
  String get introOpenForRoles;

  /// No description provided for @navSectionCover.
  ///
  /// In en, this message translates to:
  /// **'Cover'**
  String get navSectionCover;

  /// No description provided for @navSubCover.
  ///
  /// In en, this message translates to:
  /// **'Senior Flutter & Android engineer'**
  String get navSubCover;

  /// No description provided for @navSectionExperience.
  ///
  /// In en, this message translates to:
  /// **'Experience'**
  String get navSectionExperience;

  /// No description provided for @navSubExperience.
  ///
  /// In en, this message translates to:
  /// **'Five years of enterprise mobile work'**
  String get navSubExperience;

  /// No description provided for @navSectionWork.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get navSectionWork;

  /// No description provided for @navSubWork.
  ///
  /// In en, this message translates to:
  /// **'Case studies from production apps'**
  String get navSubWork;

  /// No description provided for @navSectionStack.
  ///
  /// In en, this message translates to:
  /// **'Skills'**
  String get navSectionStack;

  /// No description provided for @navSubStack.
  ///
  /// In en, this message translates to:
  /// **'Tools and disciplines'**
  String get navSubStack;

  /// No description provided for @navSectionEngineering.
  ///
  /// In en, this message translates to:
  /// **'Engineering'**
  String get navSectionEngineering;

  /// No description provided for @navSubEngineering.
  ///
  /// In en, this message translates to:
  /// **'How the apps are built'**
  String get navSubEngineering;

  /// No description provided for @navSectionAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get navSectionAbout;

  /// No description provided for @navSubAbout.
  ///
  /// In en, this message translates to:
  /// **'Background and availability'**
  String get navSubAbout;

  /// No description provided for @navSectionContact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get navSectionContact;

  /// No description provided for @navSubContact.
  ///
  /// In en, this message translates to:
  /// **'Email, phone and profiles'**
  String get navSubContact;

  /// Screen reader announcement when copying text to clipboard
  ///
  /// In en, this message translates to:
  /// **'Copied {value} to clipboard'**
  String copiedToClipboard(String value);

  /// No description provided for @projectDossierDecision.
  ///
  /// In en, this message translates to:
  /// **'Key decision'**
  String get projectDossierDecision;

  /// No description provided for @readCaseStudyFor.
  ///
  /// In en, this message translates to:
  /// **'Read case study for {project}'**
  String readCaseStudyFor(String project);

  /// No description provided for @projectTaglineNatHealth.
  ///
  /// In en, this message translates to:
  /// **'Insurance card checks, smart-ring readings and complaint tracking.'**
  String get projectTaglineNatHealth;

  /// No description provided for @projectTaglineEskadenia.
  ///
  /// In en, this message translates to:
  /// **'Mobile access to patient records and student rosters.'**
  String get projectTaglineEskadenia;

  /// No description provided for @projectTaglineSolutions.
  ///
  /// In en, this message translates to:
  /// **'Two apps for redeeming loyalty points and sharing short video stories.'**
  String get projectTaglineSolutions;

  /// No description provided for @projectTaglineFais.
  ///
  /// In en, this message translates to:
  /// **'Mobile checkout and workout playback on unreliable connections.'**
  String get projectTaglineFais;

  /// No description provided for @projectOutcomeNatHealth.
  ///
  /// In en, this message translates to:
  /// **'With E-Health Gate, clinics replaced paper forms with a tap of an insurance card.'**
  String get projectOutcomeNatHealth;

  /// No description provided for @projectOutcomeEskadenia.
  ///
  /// In en, this message translates to:
  /// **'Clinical staff could scroll through long patient histories with fewer crashes.'**
  String get projectOutcomeEskadenia;

  /// No description provided for @projectOutcomeFais.
  ///
  /// In en, this message translates to:
  /// **'Shoppers could retry payments safely. Workout audio kept playing with the screen locked.'**
  String get projectOutcomeFais;

  /// No description provided for @contactTemplates.
  ///
  /// In en, this message translates to:
  /// **'Email drafts'**
  String get contactTemplates;

  /// No description provided for @contactRoleDraft.
  ///
  /// In en, this message translates to:
  /// **'Job opportunity'**
  String get contactRoleDraft;

  /// No description provided for @contactAuditDraft.
  ///
  /// In en, this message translates to:
  /// **'Architecture review'**
  String get contactAuditDraft;

  /// No description provided for @contactAppDraft.
  ///
  /// In en, this message translates to:
  /// **'App development'**
  String get contactAppDraft;

  /// No description provided for @contactAdviceDraft.
  ///
  /// In en, this message translates to:
  /// **'Technical advice'**
  String get contactAdviceDraft;

  /// No description provided for @contactMailFailure.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t open your email app. Copy the address instead.'**
  String get contactMailFailure;

  /// No description provided for @workImplementation.
  ///
  /// In en, this message translates to:
  /// **'How I built it'**
  String get workImplementation;

  /// No description provided for @projectOutcomeSolutions.
  ///
  /// In en, this message translates to:
  /// **'Shoppers could redeem vouchers offline. Creators could resume interrupted uploads.'**
  String get projectOutcomeSolutions;

  /// No description provided for @workSwipe.
  ///
  /// In en, this message translates to:
  /// **'Swipe up for more projects'**
  String get workSwipe;

  /// No description provided for @workPosition.
  ///
  /// In en, this message translates to:
  /// **'Project {current} of {total}'**
  String workPosition(int current, int total);

  /// No description provided for @contactHeaderTitle.
  ///
  /// In en, this message translates to:
  /// **'Start a conversation'**
  String get contactHeaderTitle;

  /// No description provided for @skillsHeaderTitle.
  ///
  /// In en, this message translates to:
  /// **'Skills'**
  String get skillsHeaderTitle;

  /// Desktop footer link to the next section.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get folioNext;

  /// No description provided for @folioBackToStart.
  ///
  /// In en, this message translates to:
  /// **'Back to start'**
  String get folioBackToStart;

  /// Toast for a returning visitor, offering to jump back to the section they last viewed.
  ///
  /// In en, this message translates to:
  /// **'Welcome back — continue at {section}?'**
  String welcomeBack(String section);

  /// No description provided for @continueAction.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueAction;

  /// No description provided for @quickProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Hiring summary'**
  String get quickProfileTitle;

  /// No description provided for @quickProfileRole.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get quickProfileRole;

  /// No description provided for @quickProfileExperience.
  ///
  /// In en, this message translates to:
  /// **'Experience'**
  String get quickProfileExperience;

  /// Years of professional experience.
  ///
  /// In en, this message translates to:
  /// **'{years}+ years in mobile engineering'**
  String quickProfileYears(int years);

  /// No description provided for @quickProfileStack.
  ///
  /// In en, this message translates to:
  /// **'Core stack'**
  String get quickProfileStack;

  /// No description provided for @quickProfileRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent roles'**
  String get quickProfileRecent;

  /// No description provided for @quickProfileEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get quickProfileEmail;

  /// No description provided for @quickProfileCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy summary'**
  String get quickProfileCopy;

  /// No description provided for @quickProfileCopied.
  ///
  /// In en, this message translates to:
  /// **'Profile summary copied'**
  String get quickProfileCopied;

  /// No description provided for @quickProfileVcard.
  ///
  /// In en, this message translates to:
  /// **'vCard QR'**
  String get quickProfileVcard;

  /// No description provided for @vcardDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Recruiter contact card'**
  String get vcardDialogTitle;

  /// No description provided for @vcardScanHint.
  ///
  /// In en, this message translates to:
  /// **'Scan with your phone camera'**
  String get vcardScanHint;

  /// No description provided for @vcardCopyText.
  ///
  /// In en, this message translates to:
  /// **'Copy contact card'**
  String get vcardCopyText;

  /// No description provided for @vcardCopied.
  ///
  /// In en, this message translates to:
  /// **'Contact card copied to clipboard'**
  String get vcardCopied;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @studyCaseStudy.
  ///
  /// In en, this message translates to:
  /// **'{company} case study'**
  String studyCaseStudy(String company);

  /// No description provided for @studyProblem.
  ///
  /// In en, this message translates to:
  /// **'The problem'**
  String get studyProblem;

  /// No description provided for @studyRole.
  ///
  /// In en, this message translates to:
  /// **'My role'**
  String get studyRole;

  /// No description provided for @studyArchitecture.
  ///
  /// In en, this message translates to:
  /// **'System architecture'**
  String get studyArchitecture;

  /// No description provided for @studyOutcomes.
  ///
  /// In en, this message translates to:
  /// **'Outcomes'**
  String get studyOutcomes;

  /// No description provided for @studyLessons.
  ///
  /// In en, this message translates to:
  /// **'Lessons'**
  String get studyLessons;

  /// No description provided for @studyNext.
  ///
  /// In en, this message translates to:
  /// **'Read next'**
  String get studyNext;

  /// No description provided for @studyMore.
  ///
  /// In en, this message translates to:
  /// **'Other case studies'**
  String get studyMore;

  /// No description provided for @studyDockProblem.
  ///
  /// In en, this message translates to:
  /// **'Problem'**
  String get studyDockProblem;

  /// No description provided for @studyDockProblemShort.
  ///
  /// In en, this message translates to:
  /// **'Problem'**
  String get studyDockProblemShort;

  /// No description provided for @studyDockRole.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get studyDockRole;

  /// No description provided for @studyDockArch.
  ///
  /// In en, this message translates to:
  /// **'Design'**
  String get studyDockArch;

  /// No description provided for @studyDockOutcomes.
  ///
  /// In en, this message translates to:
  /// **'Outcomes'**
  String get studyDockOutcomes;

  /// No description provided for @studyDockOutcomesShort.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get studyDockOutcomesShort;

  /// No description provided for @studyDockLessons.
  ///
  /// In en, this message translates to:
  /// **'Lessons'**
  String get studyDockLessons;

  /// No description provided for @studyBackToPortfolio.
  ///
  /// In en, this message translates to:
  /// **'Back to portfolio'**
  String get studyBackToPortfolio;

  /// No description provided for @studyTop.
  ///
  /// In en, this message translates to:
  /// **'Top'**
  String get studyTop;

  /// No description provided for @studyBackToTop.
  ///
  /// In en, this message translates to:
  /// **'Back to top'**
  String get studyBackToTop;

  /// No description provided for @studyChooseChapter.
  ///
  /// In en, this message translates to:
  /// **'Choose a chapter'**
  String get studyChooseChapter;

  /// No description provided for @studyJumpTo.
  ///
  /// In en, this message translates to:
  /// **'Jump to {chapter}'**
  String studyJumpTo(String chapter);

  /// No description provided for @studyChapter.
  ///
  /// In en, this message translates to:
  /// **'Chapter {chapter}'**
  String studyChapter(String chapter);

  /// No description provided for @studyCompanySources.
  ///
  /// In en, this message translates to:
  /// **'Company background and sources'**
  String get studyCompanySources;

  /// No description provided for @studyNatBackground.
  ///
  /// In en, this message translates to:
  /// **'With NatHealth’s E-Health Gate, a doctor taps the patient’s insurance card on a tablet, orders a test or writes a prescription, then receives approval electronically.'**
  String get studyNatBackground;

  /// No description provided for @studyEskBackground.
  ///
  /// In en, this message translates to:
  /// **'ESKA Carenet connects hospital teams from admission to discharge, including labs, radiology and pharmacy. ESKA Universities covers student records from registration to graduation.'**
  String get studyEskBackground;

  /// No description provided for @studySolBackground.
  ///
  /// In en, this message translates to:
  /// **'Solutions Now builds iOS and Android apps with Flutter. One example from its catalogue is Yalla, where shoppers earn points in stores and exchange them for rewards.'**
  String get studySolBackground;

  /// No description provided for @studyFaisBackground.
  ///
  /// In en, this message translates to:
  /// **'Future Advanced Internet Solutions (FuAIS) is a web and mobile development company based in Amman, Jordan.'**
  String get studyFaisBackground;

  /// No description provided for @studyMobileServices.
  ///
  /// In en, this message translates to:
  /// **'Mobile development'**
  String get studyMobileServices;

  /// No description provided for @studyCardWorkflow.
  ///
  /// In en, this message translates to:
  /// **'How E-Health Gate works'**
  String get studyCardWorkflow;

  /// No description provided for @studyLoyaltyExample.
  ///
  /// In en, this message translates to:
  /// **'Yalla loyalty program'**
  String get studyLoyaltyExample;

  /// No description provided for @studyOfficialWebsite.
  ///
  /// In en, this message translates to:
  /// **'Company website'**
  String get studyOfficialWebsite;

  /// No description provided for @studyVisitWebsite.
  ///
  /// In en, this message translates to:
  /// **'Visit {company} official website'**
  String studyVisitWebsite(String company);

  /// No description provided for @studyCompanyLinkedIn.
  ///
  /// In en, this message translates to:
  /// **'Company LinkedIn'**
  String get studyCompanyLinkedIn;

  /// No description provided for @studyViewOnLinkedIn.
  ///
  /// In en, this message translates to:
  /// **'View {company} on LinkedIn'**
  String studyViewOnLinkedIn(String company);

  /// No description provided for @studyShareButton.
  ///
  /// In en, this message translates to:
  /// **'Share case study link'**
  String get studyShareButton;

  /// No description provided for @studyLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Case study link copied: {url}'**
  String studyLinkCopied(String url);

  /// No description provided for @studyGlance.
  ///
  /// In en, this message translates to:
  /// **'At a glance'**
  String get studyGlance;

  /// No description provided for @studyChallenge.
  ///
  /// In en, this message translates to:
  /// **'Challenge'**
  String get studyChallenge;

  /// No description provided for @studyBuilt.
  ///
  /// In en, this message translates to:
  /// **'What I built'**
  String get studyBuilt;

  /// No description provided for @studyResult.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get studyResult;

  /// No description provided for @studySwitch.
  ///
  /// In en, this message translates to:
  /// **'Switch project'**
  String get studySwitch;

  /// No description provided for @studyShowDemo.
  ///
  /// In en, this message translates to:
  /// **'Try demo'**
  String get studyShowDemo;

  /// No description provided for @studyReplay.
  ///
  /// In en, this message translates to:
  /// **'Replay'**
  String get studyReplay;

  /// No description provided for @studyNextStep.
  ///
  /// In en, this message translates to:
  /// **'Next step'**
  String get studyNextStep;

  /// No description provided for @studyPreviousStep.
  ///
  /// In en, this message translates to:
  /// **'Previous step'**
  String get studyPreviousStep;

  /// No description provided for @studyNfcDemo.
  ///
  /// In en, this message translates to:
  /// **'Smart-card claim'**
  String get studyNfcDemo;

  /// No description provided for @studyGateMode.
  ///
  /// In en, this message translates to:
  /// **'E-Health Gate · NFC APDU'**
  String get studyGateMode;

  /// No description provided for @studyRingMode.
  ///
  /// In en, this message translates to:
  /// **'NatRing · BLE Telemetry'**
  String get studyRingMode;

  /// No description provided for @studyNfc1.
  ///
  /// In en, this message translates to:
  /// **'NFC Tap'**
  String get studyNfc1;

  /// No description provided for @studyNfc1Body.
  ///
  /// In en, this message translates to:
  /// **'The provider taps a smart card. Native Android and iOS code connects the reader to Flutter.'**
  String get studyNfc1Body;

  /// No description provided for @studyNfc2.
  ///
  /// In en, this message translates to:
  /// **'APDU Sequence'**
  String get studyNfc2;

  /// No description provided for @studyNfc2Body.
  ///
  /// In en, this message translates to:
  /// **'The reader selects the card application, verifies the PIN and reads the record.'**
  String get studyNfc2Body;

  /// No description provided for @studyNfc3.
  ///
  /// In en, this message translates to:
  /// **'Sign the request'**
  String get studyNfc3;

  /// No description provided for @studyNfc3Body.
  ///
  /// In en, this message translates to:
  /// **'The phone signs the token with a device key held in Android Keystore or the iOS Secure Enclave.'**
  String get studyNfc3Body;

  /// No description provided for @studyNfc4.
  ///
  /// In en, this message translates to:
  /// **'Send the claim'**
  String get studyNfc4;

  /// No description provided for @studyNfc4Body.
  ///
  /// In en, this message translates to:
  /// **'The app sends the signed claim over HTTPS for the provider’s workflow.'**
  String get studyNfc4Body;

  /// No description provided for @studyRingDemo.
  ///
  /// In en, this message translates to:
  /// **'NatRing signal'**
  String get studyRingDemo;

  /// No description provided for @studyRing1.
  ///
  /// In en, this message translates to:
  /// **'Receive readings'**
  String get studyRing1;

  /// No description provided for @studyRing1Body.
  ///
  /// In en, this message translates to:
  /// **'The ring sends heart readings to the phone over Bluetooth Low Energy.'**
  String get studyRing1Body;

  /// No description provided for @studyRing2.
  ///
  /// In en, this message translates to:
  /// **'Check each packet'**
  String get studyRing2;

  /// No description provided for @studyRing2Body.
  ///
  /// In en, this message translates to:
  /// **'TelemetryMapper checks incoming packets and converts them into readings the app can use.'**
  String get studyRing2Body;

  /// No description provided for @studyRing3.
  ///
  /// In en, this message translates to:
  /// **'Save in batches'**
  String get studyRing3;

  /// No description provided for @studyRing3Body.
  ///
  /// In en, this message translates to:
  /// **'Every two seconds, a single writer saves an encrypted batch in SQLCipher.'**
  String get studyRing3Body;

  /// No description provided for @studyRing4.
  ///
  /// In en, this message translates to:
  /// **'Draw the ECG'**
  String get studyRing4;

  /// No description provided for @studyRing4Body.
  ///
  /// In en, this message translates to:
  /// **'TelemetryBloc updates the live 30-second ECG while storage runs separately.'**
  String get studyRing4Body;

  /// No description provided for @studySafetyDemo.
  ///
  /// In en, this message translates to:
  /// **'Family safety'**
  String get studySafetyDemo;

  /// No description provided for @studySafety1.
  ///
  /// In en, this message translates to:
  /// **'Share a location'**
  String get studySafety1;

  /// No description provided for @studySafety1Body.
  ///
  /// In en, this message translates to:
  /// **'An Android foreground service sends GPS updates to the linked family in Firebase.'**
  String get studySafety1Body;

  /// No description provided for @studySafety2.
  ///
  /// In en, this message translates to:
  /// **'Check the boundary'**
  String get studySafety2;

  /// No description provided for @studySafety2Body.
  ///
  /// In en, this message translates to:
  /// **'MapsActivity checks the distance between the two phones against the safety radius set by the parent.'**
  String get studySafety2Body;

  /// No description provided for @studySafety3.
  ///
  /// In en, this message translates to:
  /// **'Notify the family'**
  String get studySafety3;

  /// No description provided for @studySafety3Body.
  ///
  /// In en, this message translates to:
  /// **'Crossing the boundary or tapping SOS triggers a notification to the linked parent.'**
  String get studySafety3Body;

  /// No description provided for @studySafety4.
  ///
  /// In en, this message translates to:
  /// **'Check in together'**
  String get studySafety4;

  /// No description provided for @studySafety4Body.
  ///
  /// In en, this message translates to:
  /// **'The parent can respond in the family chat or start a voice or video call using WebRTC.'**
  String get studySafety4Body;

  /// No description provided for @studyRecordDemo.
  ///
  /// In en, this message translates to:
  /// **'Record lookup'**
  String get studyRecordDemo;

  /// No description provided for @studyRecord1.
  ///
  /// In en, this message translates to:
  /// **'Open a record'**
  String get studyRecord1;

  /// No description provided for @studyRecord1Body.
  ///
  /// In en, this message translates to:
  /// **'A staff member opens a record. The screen asks its view model for the data.'**
  String get studyRecord1Body;

  /// No description provided for @studyRecord2.
  ///
  /// In en, this message translates to:
  /// **'Check the cache'**
  String get studyRecord2;

  /// No description provided for @studyRecord2Body.
  ///
  /// In en, this message translates to:
  /// **'The repository checks memory and local SQLite storage for a saved copy.'**
  String get studyRecord2Body;

  /// No description provided for @studyRecord3.
  ///
  /// In en, this message translates to:
  /// **'Fetch missing data'**
  String get studyRecord3;

  /// No description provided for @studyRecord3Body.
  ///
  /// In en, this message translates to:
  /// **'On a cache miss, the app requests the record from the API and checks the response format.'**
  String get studyRecord3Body;

  /// No description provided for @studyRecord4.
  ///
  /// In en, this message translates to:
  /// **'Show visible rows'**
  String get studyRecord4;

  /// No description provided for @studyRecord4Body.
  ///
  /// In en, this message translates to:
  /// **'Flutter builds rows as they come into view. A repeat lookup can use the cached data.'**
  String get studyRecord4Body;

  /// No description provided for @studyPhotoDemo.
  ///
  /// In en, this message translates to:
  /// **'Story upload'**
  String get studyPhotoDemo;

  /// No description provided for @studyPhoto1.
  ///
  /// In en, this message translates to:
  /// **'Capture a photo'**
  String get studyPhoto1;

  /// No description provided for @studyPhoto1Body.
  ///
  /// In en, this message translates to:
  /// **'The camera sends the captured image to Flutter through a native platform channel.'**
  String get studyPhoto1Body;

  /// No description provided for @studyPhoto2.
  ///
  /// In en, this message translates to:
  /// **'Prepare the image'**
  String get studyPhoto2;

  /// No description provided for @studyPhoto2Body.
  ///
  /// In en, this message translates to:
  /// **'A background isolate resizes and encodes the image while the camera stays responsive.'**
  String get studyPhoto2Body;

  /// No description provided for @studyPhoto3.
  ///
  /// In en, this message translates to:
  /// **'Upload in parts'**
  String get studyPhoto3;

  /// No description provided for @studyPhoto3Body.
  ///
  /// In en, this message translates to:
  /// **'The app sends parts of the file directly to Amazon S3 using presigned URLs.'**
  String get studyPhoto3Body;

  /// No description provided for @studyPhoto4.
  ///
  /// In en, this message translates to:
  /// **'Resume after a drop'**
  String get studyPhoto4;

  /// No description provided for @studyPhoto4Body.
  ///
  /// In en, this message translates to:
  /// **'When the connection returns, the upload resumes from the remaining parts.'**
  String get studyPhoto4Body;

  /// No description provided for @studyOrderDemo.
  ///
  /// In en, this message translates to:
  /// **'Checkout recovery'**
  String get studyOrderDemo;

  /// No description provided for @studyOrder1.
  ///
  /// In en, this message translates to:
  /// **'Save the order'**
  String get studyOrder1;

  /// No description provided for @studyOrder1Body.
  ///
  /// In en, this message translates to:
  /// **'The app saves the order on the phone and assigns a unique key to the payment.'**
  String get studyOrder1Body;

  /// No description provided for @studyOrder2.
  ///
  /// In en, this message translates to:
  /// **'Lose the connection'**
  String get studyOrder2;

  /// No description provided for @studyOrder2Body.
  ///
  /// In en, this message translates to:
  /// **'The payment goes through, but the network drops before the phone gets confirmation.'**
  String get studyOrder2Body;

  /// No description provided for @studyOrder3.
  ///
  /// In en, this message translates to:
  /// **'Retry safely'**
  String get studyOrder3;

  /// No description provided for @studyOrder3Body.
  ///
  /// In en, this message translates to:
  /// **'The phone sends the same payment key again. The server recognizes the original request.'**
  String get studyOrder3Body;

  /// No description provided for @studyOrder4.
  ///
  /// In en, this message translates to:
  /// **'Confirm one payment'**
  String get studyOrder4;

  /// No description provided for @studyOrder4Body.
  ///
  /// In en, this message translates to:
  /// **'The app confirms the existing order without charging the shopper a second time.'**
  String get studyOrder4Body;

  /// No description provided for @studySeeOutcomes.
  ///
  /// In en, this message translates to:
  /// **'All outcomes'**
  String get studySeeOutcomes;

  /// No description provided for @studyPresent.
  ///
  /// In en, this message translates to:
  /// **'Present'**
  String get studyPresent;

  /// No description provided for @studyRoleMobileDev.
  ///
  /// In en, this message translates to:
  /// **'Mobile developer'**
  String get studyRoleMobileDev;

  /// No description provided for @studyRoleFlutterDev.
  ///
  /// In en, this message translates to:
  /// **'Flutter developer'**
  String get studyRoleFlutterDev;

  /// No description provided for @currencyCacheSample.
  ///
  /// In en, this message translates to:
  /// **'GitHub sample · Caching currencies in SQLite'**
  String get currencyCacheSample;

  /// No description provided for @aboutRecommendation.
  ///
  /// In en, this message translates to:
  /// **'“His work is always on top, and he welcomes any feedback and improvement.”'**
  String get aboutRecommendation;

  /// No description provided for @aboutRecommendationSource.
  ///
  /// In en, this message translates to:
  /// **'LinkedIn recommendation'**
  String get aboutRecommendationSource;

  /// No description provided for @studyRingIntro.
  ///
  /// In en, this message translates to:
  /// **'I connected a Bluetooth ring to a phone so people could follow their heart activity and sleep.'**
  String get studyRingIntro;

  /// No description provided for @studyRingResult.
  ///
  /// In en, this message translates to:
  /// **'Users could see a live 30-second ECG and review sleep stages in the same app.'**
  String get studyRingResult;

  /// No description provided for @studyRingChallenge.
  ///
  /// In en, this message translates to:
  /// **'Saving every reading separately could interrupt the live waveform.'**
  String get studyRingChallenge;

  /// No description provided for @studyRingBuilt.
  ///
  /// In en, this message translates to:
  /// **'I separated the live display from storage and batched encrypted writes every two seconds.'**
  String get studyRingBuilt;

  /// No description provided for @studyNatRoleBrief.
  ///
  /// In en, this message translates to:
  /// **'I designed a single reader interface for multiple smart-card types. I also worked with security officers to tie each claim to the phone that sent it.'**
  String get studyNatRoleBrief;

  /// No description provided for @studyRingRoleBrief.
  ///
  /// In en, this message translates to:
  /// **'I designed how the phone receives and stores readings from NatRing. I kept the live ECG display independent of database writes.'**
  String get studyRingRoleBrief;

  /// No description provided for @studyNatOtherClaims.
  ///
  /// In en, this message translates to:
  /// **'How E-Health Gate reads insurance cards'**
  String get studyNatOtherClaims;

  /// No description provided for @studyNatOtherRing.
  ///
  /// In en, this message translates to:
  /// **'How NatRing records a live ECG'**
  String get studyNatOtherRing;

  /// No description provided for @studyNatTicketsTitle.
  ///
  /// In en, this message translates to:
  /// **'Insurer complaint tracking'**
  String get studyNatTicketsTitle;

  /// No description provided for @studyNatTickets.
  ///
  /// In en, this message translates to:
  /// **'In the Compliance System, insurance partners can file a complaint and follow it by ticket ID. The ticket shows when it was opened, its status and the department handling it. Partners can filter the list by status or department.'**
  String get studyNatTickets;

  /// No description provided for @studyNatIntro.
  ///
  /// In en, this message translates to:
  /// **'I built E-Health Gate’s mobile reader so clinical teams could verify insurance cards on Android and iOS. My other NatHealth projects include NatRing, IrisGuard and the Compliance System.'**
  String get studyNatIntro;

  /// No description provided for @studyNatChallenge.
  ///
  /// In en, this message translates to:
  /// **'Paper claims delayed reimbursements and increased the risk of fraud.'**
  String get studyNatChallenge;

  /// No description provided for @studyNatBuilt.
  ///
  /// In en, this message translates to:
  /// **'I connected the same NFC reader to prescriptions, lab orders and pharmacy claims.'**
  String get studyNatBuilt;

  /// No description provided for @studyNatResult.
  ///
  /// In en, this message translates to:
  /// **'Clinics could verify a health card instantly with a tap, even on budget phones.'**
  String get studyNatResult;

  /// No description provided for @studyRingOutcome.
  ///
  /// In en, this message translates to:
  /// **'The live ECG kept moving while the phone saved encrypted readings in two-second batches.'**
  String get studyRingOutcome;

  /// No description provided for @studyNatLesson.
  ///
  /// In en, this message translates to:
  /// **'A patient can pull the card away mid-read. Separating the reader from the claim screen let me test that interruption without a physical card.'**
  String get studyNatLesson;

  /// No description provided for @studyRingLesson.
  ///
  /// In en, this message translates to:
  /// **'A live chart and a database work at different speeds. Giving each its own update schedule kept the ECG responsive during writes.'**
  String get studyRingLesson;

  /// No description provided for @studyEskLesson.
  ///
  /// In en, this message translates to:
  /// **'Moving one module at a time let us check for regressions on ward tablets while staff kept using the app.'**
  String get studyEskLesson;

  /// No description provided for @studySolLesson.
  ///
  /// In en, this message translates to:
  /// **'The camera had to be ready for the next shot while the previous photo was still saving. That made background processing essential.'**
  String get studySolLesson;

  /// No description provided for @studyFaisLesson.
  ///
  /// In en, this message translates to:
  /// **'A timeout tells us the phone missed a reply. The payment may already have gone through. I saved the order and reused its key on every retry.'**
  String get studyFaisLesson;

  /// No description provided for @studyRaqibLesson.
  ///
  /// In en, this message translates to:
  /// **'Continuous GPS drained the battery. Today I’d use Android geofencing for alerts, stop listeners when tracking ends, send notifications through authenticated Cloud Functions and use native WebRTC.'**
  String get studyRaqibLesson;

  /// No description provided for @studyNatOutcome1.
  ///
  /// In en, this message translates to:
  /// **'One card tap replaced manual entry for prescriptions, lab tests and pharmacy claims.'**
  String get studyNatOutcome1;

  /// No description provided for @studyNatOutcome2.
  ///
  /// In en, this message translates to:
  /// **'Automated checks kept NatRing screens consistent as the team added features.'**
  String get studyNatOutcome2;

  /// No description provided for @studyNatOutcome3.
  ///
  /// In en, this message translates to:
  /// **'Device-bound tokens let the service verify which phone sent a claim.'**
  String get studyNatOutcome3;

  /// No description provided for @studyNatOutcome4.
  ///
  /// In en, this message translates to:
  /// **'E-Health Gate, NatRing and the Compliance System share a modular architecture.'**
  String get studyNatOutcome4;

  /// No description provided for @studyEskIntro.
  ///
  /// In en, this message translates to:
  /// **'I rebuilt Flutter screens for clinical teams reviewing lab results and university staff managing class lists.'**
  String get studyEskIntro;

  /// No description provided for @studyEskChallenge.
  ///
  /// In en, this message translates to:
  /// **'Large patient records slowed screens and crashed older ward tablets during long shifts.'**
  String get studyEskChallenge;

  /// No description provided for @studyEskBuilt.
  ///
  /// In en, this message translates to:
  /// **'I split features into independent modules and cached frequently used records.'**
  String get studyEskBuilt;

  /// No description provided for @studyEskResult.
  ///
  /// In en, this message translates to:
  /// **'Hospital teams could scroll through dense tables at 60 FPS, with fewer crashes on long shifts.'**
  String get studyEskResult;

  /// No description provided for @studyEskOutcome1.
  ///
  /// In en, this message translates to:
  /// **'Long lists stayed responsive because the app built only the rows coming into view.'**
  String get studyEskOutcome1;

  /// No description provided for @studyEskOutcome2.
  ///
  /// In en, this message translates to:
  /// **'Staff could look up a recently viewed medicine or grade again without waiting for the network.'**
  String get studyEskOutcome2;

  /// No description provided for @studyEskOutcome4.
  ///
  /// In en, this message translates to:
  /// **'Teams kept shipping updates to hospitals, clinics, universities and schools during the migration.'**
  String get studyEskOutcome4;

  /// No description provided for @studySolIntro.
  ///
  /// In en, this message translates to:
  /// **'I built two Flutter apps for iOS and Android, one for shoppers and one for people sharing short videos.'**
  String get studySolIntro;

  /// No description provided for @studySolChallenge.
  ///
  /// In en, this message translates to:
  /// **'With both launches approaching, the camera leaked memory and distorted video on some Android phones.'**
  String get studySolChallenge;

  /// No description provided for @studySolBuilt.
  ///
  /// In en, this message translates to:
  /// **'I built voucher scanning, background photo uploads and shared Flutter controls.'**
  String get studySolBuilt;

  /// No description provided for @studySolResult.
  ///
  /// In en, this message translates to:
  /// **'Cashiers could scan and redeem a voucher in under 300 ms. Both apps launched on time.'**
  String get studySolResult;

  /// No description provided for @studySolOutcome1.
  ///
  /// In en, this message translates to:
  /// **'Shoppers could use saved vouchers even when a store lost connectivity.'**
  String get studySolOutcome1;

  /// No description provided for @studySolOutcome2.
  ///
  /// In en, this message translates to:
  /// **'Both teams could ship a fix to a shared control with a single change.'**
  String get studySolOutcome2;

  /// No description provided for @studySolOutcome3.
  ///
  /// In en, this message translates to:
  /// **'People could swipe smoothly between stories while photos uploaded in the background.'**
  String get studySolOutcome3;

  /// No description provided for @studySolOutcome4.
  ///
  /// In en, this message translates to:
  /// **'After a connection dropped, the app resumed the upload from the last completed part.'**
  String get studySolOutcome4;

  /// No description provided for @studyFaisIntro.
  ///
  /// In en, this message translates to:
  /// **'At FuAIS, I built checkout for a shopping app and workout streaming for a fitness app. Both had to handle dropped connections.'**
  String get studyFaisIntro;

  /// No description provided for @studyFaisChallenge.
  ///
  /// In en, this message translates to:
  /// **'A lost payment confirmation could lead to a second charge. Battery saving could stop a workout.'**
  String get studyFaisChallenge;

  /// No description provided for @studyFaisBuilt.
  ///
  /// In en, this message translates to:
  /// **'I made checkout safe to retry and kept streams playing in the background.'**
  String get studyFaisBuilt;

  /// No description provided for @studyFaisResult.
  ///
  /// In en, this message translates to:
  /// **'More shoppers completed checkout and fewer needed help with failed orders.'**
  String get studyFaisResult;

  /// No description provided for @studyFaisOutcome1.
  ///
  /// In en, this message translates to:
  /// **'More shoppers finished checkout and fewer abandoned their carts.'**
  String get studyFaisOutcome1;

  /// No description provided for @studyFaisOutcome2.
  ///
  /// In en, this message translates to:
  /// **'Support teams received fewer requests about failed orders.'**
  String get studyFaisOutcome2;

  /// No description provided for @studyFaisOutcome3.
  ///
  /// In en, this message translates to:
  /// **'Playback logs helped me find and fix stalls during live workouts.'**
  String get studyFaisOutcome3;

  /// No description provided for @archBriefMedia.
  ///
  /// In en, this message translates to:
  /// **'I kept photo uploads in the background and workout audio playing when the screen locked.'**
  String get archBriefMedia;

  /// No description provided for @archBriefGeoSafety.
  ///
  /// In en, this message translates to:
  /// **'Families can share their location, make calls and send emergency alerts in RaqibJo.'**
  String get archBriefGeoSafety;

  /// No description provided for @archBriefPerf.
  ///
  /// In en, this message translates to:
  /// **'I traced slow screens and crashes, then tested fixes without needing the physical devices.'**
  String get archBriefPerf;

  /// No description provided for @archBriefClean.
  ///
  /// In en, this message translates to:
  /// **'I separated insurance rules from the card reader so I could test claims without a physical card.'**
  String get archBriefClean;

  /// No description provided for @archBriefOffline.
  ///
  /// In en, this message translates to:
  /// **'People can open saved records and rewards offline. The app syncs changes when the connection returns.'**
  String get archBriefOffline;

  /// No description provided for @archBriefAuth.
  ///
  /// In en, this message translates to:
  /// **'I tied sign-in to the user’s phone to protect patient data if a session token is copied.'**
  String get archBriefAuth;

  /// No description provided for @archBriefState.
  ///
  /// In en, this message translates to:
  /// **'I gave the live dashboard one source of data so readings stay consistent across screens.'**
  String get archBriefState;

  /// No description provided for @archBriefDesign.
  ///
  /// In en, this message translates to:
  /// **'I built shared screen templates so loading, errors and retries work the same way throughout the app.'**
  String get archBriefDesign;

  /// No description provided for @skillsCore.
  ///
  /// In en, this message translates to:
  /// **'Core skills'**
  String get skillsCore;

  /// No description provided for @skillsAll.
  ///
  /// In en, this message translates to:
  /// **'All skills'**
  String get skillsAll;

  /// No description provided for @skillsTools.
  ///
  /// In en, this message translates to:
  /// **'Tools and techniques'**
  String get skillsTools;

  /// No description provided for @skillPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous skill'**
  String get skillPrevious;

  /// No description provided for @skillNext.
  ///
  /// In en, this message translates to:
  /// **'Next skill'**
  String get skillNext;

  /// No description provided for @engineeringDiagram.
  ///
  /// In en, this message translates to:
  /// **'Interactive diagram'**
  String get engineeringDiagram;

  /// No description provided for @archPlainClean.
  ///
  /// In en, this message translates to:
  /// **'I isolated card readers, BLE streams and database models behind clean repositories at NatHealth and modular feature packages at ESKADENIA Software.'**
  String get archPlainClean;

  /// No description provided for @archPlainOffline.
  ///
  /// In en, this message translates to:
  /// **'Clinical rosters, loyalty vouchers and staged checkout orders persist locally in encrypted SQLite and reconcile safely with UUID idempotency keys.'**
  String get archPlainOffline;

  /// No description provided for @archPlainNfc.
  ///
  /// In en, this message translates to:
  /// **'Clinic staff can verify an insurance card with a tap instead of typing in patient details.'**
  String get archPlainNfc;

  /// No description provided for @archPlainRing.
  ///
  /// In en, this message translates to:
  /// **'The phone displays a live ECG while it saves readings from the smart ring in the background.'**
  String get archPlainRing;

  /// No description provided for @archPlainAuth.
  ///
  /// In en, this message translates to:
  /// **'From hardware-bound Keystore JWTs at NatHealth to clinical scopes at ESKADENIA and family role verification in RaqibJo.'**
  String get archPlainAuth;

  /// No description provided for @archPlainState.
  ///
  /// In en, this message translates to:
  /// **'From strict BLoC telemetry streams at NatHealth to MVVM view models driving 60 FPS hospital rosters at ESKADENIA Software.'**
  String get archPlainState;

  /// No description provided for @archPlainDesign.
  ///
  /// In en, this message translates to:
  /// **'I enforced semantic tokens and screen templates at NatHealth alongside white-label merchant theme kits at Solutions Now IT.'**
  String get archPlainDesign;

  /// No description provided for @archPlainMedia.
  ///
  /// In en, this message translates to:
  /// **'Background Dart isolates encode camera photos for presigned S3 multipart uploads, while adaptive buffers keep workout audio playing under lock screens.'**
  String get archPlainMedia;

  /// No description provided for @archPlainGeoSafety.
  ///
  /// In en, this message translates to:
  /// **'Built for RaqibJo: a persistent Android foreground location service, map safety-radius geofencing, FCM emergency SOS alerts and WebRTC family calls.'**
  String get archPlainGeoSafety;

  /// No description provided for @archPlainPerf.
  ///
  /// In en, this message translates to:
  /// **'DevTools memory and frame profiling, network latency interceptors, server-log crash triage and fake-hardware test suites across all five teams.'**
  String get archPlainPerf;

  /// No description provided for @skillWearables.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth wearables'**
  String get skillWearables;

  /// No description provided for @skillOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline sync'**
  String get skillOffline;

  /// No description provided for @skillSecurity.
  ///
  /// In en, this message translates to:
  /// **'Secure sign-in'**
  String get skillSecurity;

  /// No description provided for @skillNfc.
  ///
  /// In en, this message translates to:
  /// **'NFC cards'**
  String get skillNfc;

  /// No description provided for @skillFlutterBrief.
  ///
  /// In en, this message translates to:
  /// **'I build iOS and Android apps with Flutter, from patient records to loyalty rewards.'**
  String get skillFlutterBrief;

  /// No description provided for @skillAndroidBrief.
  ///
  /// In en, this message translates to:
  /// **'I use Kotlin and Java to read smart cards and keep background tasks running on Android.'**
  String get skillAndroidBrief;

  /// No description provided for @skillRingBrief.
  ///
  /// In en, this message translates to:
  /// **'I connected a smart ring to a phone so people could follow their heart activity and sleep.'**
  String get skillRingBrief;

  /// No description provided for @skillOfflineBrief.
  ///
  /// In en, this message translates to:
  /// **'I keep data available when the connection drops and sync it when the phone is back online.'**
  String get skillOfflineBrief;

  /// No description provided for @skillNfcBrief.
  ///
  /// In en, this message translates to:
  /// **'I built the card reader that clinics use to verify insurance and submit claims.'**
  String get skillNfcBrief;

  /// No description provided for @skillAuthBrief.
  ///
  /// In en, this message translates to:
  /// **'I protect patient records by linking each sign-in to the device that started it.'**
  String get skillAuthBrief;

  /// No description provided for @skillQrBrief.
  ///
  /// In en, this message translates to:
  /// **'I add QR and barcode scanning to mobile apps.'**
  String get skillQrBrief;

  /// No description provided for @skillAlgoBrief.
  ///
  /// In en, this message translates to:
  /// **'I use algorithms and data structures to test and speed up mobile apps.'**
  String get skillAlgoBrief;

  /// No description provided for @skillIosBrief.
  ///
  /// In en, this message translates to:
  /// **'I use basic Swift to connect Flutter to native iOS features.'**
  String get skillIosBrief;

  /// No description provided for @skillArchBrief.
  ///
  /// In en, this message translates to:
  /// **'I separate screens from business rules so teams can test changes independently.'**
  String get skillArchBrief;

  /// No description provided for @skillDesignBrief.
  ///
  /// In en, this message translates to:
  /// **'I build reusable components so teams can ship consistent screens faster.'**
  String get skillDesignBrief;

  /// No description provided for @skillGitBrief.
  ///
  /// In en, this message translates to:
  /// **'I review code and test changes before release.'**
  String get skillGitBrief;

  /// No description provided for @skillSqlBrief.
  ///
  /// In en, this message translates to:
  /// **'I work with SQL databases on the server and SQLite on the phone.'**
  String get skillSqlBrief;

  /// No description provided for @skillCryptoBrief.
  ///
  /// In en, this message translates to:
  /// **'I use encryption to protect sensitive data stored on phones.'**
  String get skillCryptoBrief;

  /// No description provided for @skillApiBrief.
  ///
  /// In en, this message translates to:
  /// **'I connect mobile apps to business systems and handle interrupted requests.'**
  String get skillApiBrief;

  /// No description provided for @skillFirebaseBrief.
  ///
  /// In en, this message translates to:
  /// **'I use Firebase in mobile apps shipped to customers.'**
  String get skillFirebaseBrief;

  /// No description provided for @skillCdnBrief.
  ///
  /// In en, this message translates to:
  /// **'I use CloudFront to deliver media and app files.'**
  String get skillCdnBrief;

  /// No description provided for @skillHealthBrief.
  ///
  /// In en, this message translates to:
  /// **'I build tools for insurance claims, patient records and wearable health devices.'**
  String get skillHealthBrief;

  /// No description provided for @skillCommerceBrief.
  ///
  /// In en, this message translates to:
  /// **'I work on shopping, inventory and business apps in Arabic and English.'**
  String get skillCommerceBrief;

  /// No description provided for @skillLanguageBrief.
  ///
  /// In en, this message translates to:
  /// **'I work with international teams in English and speak Arabic natively.'**
  String get skillLanguageBrief;

  /// No description provided for @skillCatAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get skillCatAll;

  /// No description provided for @skillCatDomain.
  ///
  /// In en, this message translates to:
  /// **'Domain expertise'**
  String get skillCatDomain;

  /// No description provided for @skillCatMobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile systems'**
  String get skillCatMobile;

  /// No description provided for @skillCatSecurity.
  ///
  /// In en, this message translates to:
  /// **'Security & protocols'**
  String get skillCatSecurity;

  /// No description provided for @skillCatArchitecture.
  ///
  /// In en, this message translates to:
  /// **'Architecture & state'**
  String get skillCatArchitecture;

  /// No description provided for @skillCatCloud.
  ///
  /// In en, this message translates to:
  /// **'Cloud & infrastructure'**
  String get skillCatCloud;

  /// No description provided for @skillCatLanguages.
  ///
  /// In en, this message translates to:
  /// **'Languages & communication'**
  String get skillCatLanguages;

  /// No description provided for @archTopicClean.
  ///
  /// In en, this message translates to:
  /// **'Clean architecture'**
  String get archTopicClean;

  /// No description provided for @archTopicOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline-first sync'**
  String get archTopicOffline;

  /// No description provided for @archTopicNfc.
  ///
  /// In en, this message translates to:
  /// **'NFC smart cards'**
  String get archTopicNfc;

  /// No description provided for @archTopicKeystore.
  ///
  /// In en, this message translates to:
  /// **'Secure sign-in'**
  String get archTopicKeystore;

  /// No description provided for @archTopicState.
  ///
  /// In en, this message translates to:
  /// **'App state'**
  String get archTopicState;

  /// No description provided for @archTopicTelemetry.
  ///
  /// In en, this message translates to:
  /// **'Wearable devices'**
  String get archTopicTelemetry;

  /// No description provided for @archTopicDesignSystem.
  ///
  /// In en, this message translates to:
  /// **'Design systems'**
  String get archTopicDesignSystem;

  /// No description provided for @archTopicMediaIsolates.
  ///
  /// In en, this message translates to:
  /// **'Isolate media & streaming'**
  String get archTopicMediaIsolates;

  /// No description provided for @archTopicGeoSafety.
  ///
  /// In en, this message translates to:
  /// **'Real-time GPS & WebRTC'**
  String get archTopicGeoSafety;

  /// No description provided for @archTopicPerfObservability.
  ///
  /// In en, this message translates to:
  /// **'Profiling & test guardrails'**
  String get archTopicPerfObservability;

  /// No description provided for @uiReadCaseStudy.
  ///
  /// In en, this message translates to:
  /// **'Read case study'**
  String get uiReadCaseStudy;

  /// No description provided for @natHealthCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Healthcare projects'**
  String get natHealthCardTitle;

  /// No description provided for @natHealthCardProjects.
  ///
  /// In en, this message translates to:
  /// **'E-Health Gate, NatRing, IrisGuard and insurer complaint tracking.'**
  String get natHealthCardProjects;

  /// No description provided for @projectNameNatHealth.
  ///
  /// In en, this message translates to:
  /// **'E-Health Gate claims'**
  String get projectNameNatHealth;

  /// No description provided for @projectNameEskadenia.
  ///
  /// In en, this message translates to:
  /// **'Hospital and university apps'**
  String get projectNameEskadenia;

  /// No description provided for @projectNameSolutions.
  ///
  /// In en, this message translates to:
  /// **'Loyalty rewards and video stories'**
  String get projectNameSolutions;

  /// No description provided for @projectNameFais.
  ///
  /// In en, this message translates to:
  /// **'Checkout and fitness streaming'**
  String get projectNameFais;

  /// No description provided for @uiPortfolioSections.
  ///
  /// In en, this message translates to:
  /// **'Sections'**
  String get uiPortfolioSections;

  /// No description provided for @uiDownloadResumePdf.
  ///
  /// In en, this message translates to:
  /// **'Download CV (PDF)'**
  String get uiDownloadResumePdf;

  /// No description provided for @uiRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get uiRetry;

  /// No description provided for @uiWebsite.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get uiWebsite;

  /// No description provided for @expRoleAtCompany.
  ///
  /// In en, this message translates to:
  /// **'{role} at {company}, {period}'**
  String expRoleAtCompany(String role, String company, String period);

  /// No description provided for @uiArchRationale.
  ///
  /// In en, this message translates to:
  /// **'Why this choice'**
  String get uiArchRationale;

  /// No description provided for @uiKeySafeguards.
  ///
  /// In en, this message translates to:
  /// **'Safeguards'**
  String get uiKeySafeguards;

  /// No description provided for @cardSurname.
  ///
  /// In en, this message translates to:
  /// **'Alhyari'**
  String get cardSurname;

  /// No description provided for @cardGivenName.
  ///
  /// In en, this message translates to:
  /// **'Abdallah'**
  String get cardGivenName;

  /// No description provided for @heroFactPermitLabel.
  ///
  /// In en, this message translates to:
  /// **'Work permit'**
  String get heroFactPermitLabel;

  /// No description provided for @heroFactLanguagesLabel.
  ///
  /// In en, this message translates to:
  /// **'Languages'**
  String get heroFactLanguagesLabel;

  /// No description provided for @heroFactLanguagesValue.
  ///
  /// In en, this message translates to:
  /// **'English (professional), Arabic (native)'**
  String get heroFactLanguagesValue;

  /// No description provided for @heroFactStudyLabel.
  ///
  /// In en, this message translates to:
  /// **'Studying'**
  String get heroFactStudyLabel;

  /// No description provided for @aboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutTitle;

  /// No description provided for @aboutExperienceValue.
  ///
  /// In en, this message translates to:
  /// **'{years}+ years in mobile'**
  String aboutExperienceValue(int years);

  /// No description provided for @projectLblProblem.
  ///
  /// In en, this message translates to:
  /// **'Problem'**
  String get projectLblProblem;

  /// No description provided for @projectLblSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get projectLblSystem;

  /// No description provided for @projectLblRole.
  ///
  /// In en, this message translates to:
  /// **'My role'**
  String get projectLblRole;

  /// No description provided for @projectProblemNatHealth.
  ///
  /// In en, this message translates to:
  /// **'Staff retyped insurance details while patients waited.'**
  String get projectProblemNatHealth;

  /// No description provided for @projectSystemNatHealth.
  ///
  /// In en, this message translates to:
  /// **'Flutter uses one card reader interface for Kotlin and Swift.'**
  String get projectSystemNatHealth;

  /// No description provided for @projectRoleNatHealth.
  ///
  /// In en, this message translates to:
  /// **'I led the NFC integration for prescriptions, lab tests and claims.'**
  String get projectRoleNatHealth;

  /// No description provided for @projectProblemEskadenia.
  ///
  /// In en, this message translates to:
  /// **'Long patient histories and class lists slowed older tablets.'**
  String get projectProblemEskadenia;

  /// No description provided for @projectSystemEskadenia.
  ///
  /// In en, this message translates to:
  /// **'Lists load visible rows first and reuse cached records.'**
  String get projectSystemEskadenia;

  /// No description provided for @projectRoleEskadenia.
  ///
  /// In en, this message translates to:
  /// **'I profiled slow screens and rebuilt one feature at a time.'**
  String get projectRoleEskadenia;

  /// No description provided for @projectProblemSolutions.
  ///
  /// In en, this message translates to:
  /// **'Cashiers needed quick scans. Large uploads could freeze the camera.'**
  String get projectProblemSolutions;

  /// No description provided for @projectSystemSolutions.
  ///
  /// In en, this message translates to:
  /// **'Both apps share Flutter components. Photo uploads resume after a dropped connection.'**
  String get projectSystemSolutions;

  /// No description provided for @projectRoleSolutions.
  ///
  /// In en, this message translates to:
  /// **'I built the voucher scanner and moved photo processing off the main thread.'**
  String get projectRoleSolutions;

  /// No description provided for @projectProblemFais.
  ///
  /// In en, this message translates to:
  /// **'A dropped connection could hide a successful payment or stall a workout.'**
  String get projectProblemFais;

  /// No description provided for @projectSystemFais.
  ///
  /// In en, this message translates to:
  /// **'Retries reuse the original payment key. Video buffering adapts to network speed.'**
  String get projectSystemFais;

  /// No description provided for @projectRoleFais.
  ///
  /// In en, this message translates to:
  /// **'I made payment retries safe and kept workout audio playing with the screen locked.'**
  String get projectRoleFais;

  /// No description provided for @engTiers.
  ///
  /// In en, this message translates to:
  /// **'{count} tiers'**
  String engTiers(int count);

  /// No description provided for @aboutStoryShort.
  ///
  /// In en, this message translates to:
  /// **'I’ve built apps for healthcare, education and commerce since 2021. Today I connect phones to health cards and smart rings.'**
  String get aboutStoryShort;

  /// No description provided for @projectCopyCaseStudyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link to the {project} case study'**
  String projectCopyCaseStudyLink(String project);

  /// No description provided for @brandBackToTop.
  ///
  /// In en, this message translates to:
  /// **'Abdallah Alhyari, back to top'**
  String get brandBackToTop;

  /// No description provided for @archCostLabel.
  ///
  /// In en, this message translates to:
  /// **'What it costs'**
  String get archCostLabel;

  /// No description provided for @archUsedAtLabel.
  ///
  /// In en, this message translates to:
  /// **'Used at'**
  String get archUsedAtLabel;

  /// No description provided for @demoPreviewEn.
  ///
  /// In en, this message translates to:
  /// **'Preview the sales dashboard in English'**
  String get demoPreviewEn;

  /// No description provided for @demoPreviewAr.
  ///
  /// In en, this message translates to:
  /// **'Preview the sales dashboard in Arabic'**
  String get demoPreviewAr;

  /// No description provided for @demoDashboard.
  ///
  /// In en, this message translates to:
  /// **'Mizan sales dashboard'**
  String get demoDashboard;

  /// No description provided for @demoLiveEyebrow.
  ///
  /// In en, this message translates to:
  /// **'Flutter Web demo'**
  String get demoLiveEyebrow;

  /// No description provided for @demoJordanErpTitle.
  ///
  /// In en, this message translates to:
  /// **'Mizan ERP'**
  String get demoJordanErpTitle;

  /// No description provided for @demoJordanErpDesc.
  ///
  /// In en, this message translates to:
  /// **'Switch roles to explore sales, inventory and simulated JoFotara invoicing for a distributor in Jordan.'**
  String get demoJordanErpDesc;

  /// No description provided for @demoLaunchLive.
  ///
  /// In en, this message translates to:
  /// **'Launch live demo'**
  String get demoLaunchLive;

  /// No description provided for @demoSourceRepo.
  ///
  /// In en, this message translates to:
  /// **'GitHub repository'**
  String get demoSourceRepo;

  /// No description provided for @demoSimulatedNote.
  ///
  /// In en, this message translates to:
  /// **'Sample data'**
  String get demoSimulatedNote;

  /// No description provided for @workLiveDemoBadge.
  ///
  /// In en, this message translates to:
  /// **'LIVE'**
  String get workLiveDemoBadge;

  /// No description provided for @workHeaderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Commercial case studies, live demo and capstone'**
  String get workHeaderSubtitle;

  /// No description provided for @studyDiscussProject.
  ///
  /// In en, this message translates to:
  /// **'Discuss a similar project'**
  String get studyDiscussProject;

  /// No description provided for @engTraceRequest.
  ///
  /// In en, this message translates to:
  /// **'Request'**
  String get engTraceRequest;

  /// No description provided for @engTraceRecovery.
  ///
  /// In en, this message translates to:
  /// **'Recovery'**
  String get engTraceRecovery;

  /// No description provided for @engExpandAll.
  ///
  /// In en, this message translates to:
  /// **'Expand all'**
  String get engExpandAll;

  /// No description provided for @engCollapseAll.
  ///
  /// In en, this message translates to:
  /// **'Collapse all'**
  String get engCollapseAll;

  /// No description provided for @quickProfileSummaryTab.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get quickProfileSummaryTab;

  /// No description provided for @quickProfileCvTab.
  ///
  /// In en, this message translates to:
  /// **'CV preview'**
  String get quickProfileCvTab;

  /// No description provided for @quickProfileEducation.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get quickProfileEducation;

  /// No description provided for @quickProfileCertifications.
  ///
  /// In en, this message translates to:
  /// **'Certifications'**
  String get quickProfileCertifications;

  /// No description provided for @raqibEyebrow.
  ///
  /// In en, this message translates to:
  /// **'Android Graduation Project'**
  String get raqibEyebrow;

  /// No description provided for @raqibUniversity.
  ///
  /// In en, this message translates to:
  /// **'Al-Hussein Bin Talal University · 2021'**
  String get raqibUniversity;

  /// No description provided for @raqibTitle.
  ///
  /// In en, this message translates to:
  /// **'RaqibJo'**
  String get raqibTitle;

  /// No description provided for @raqibDesc.
  ///
  /// In en, this message translates to:
  /// **'Child-safety and parental control app pairing live foreground GPS tracking, safety-radius geofence alerts, one-tap SOS pushes and family chat/video.'**
  String get raqibDesc;

  /// No description provided for @raqibFrameBadge.
  ///
  /// In en, this message translates to:
  /// **'CAPSTONE'**
  String get raqibFrameBadge;

  /// No description provided for @raqibEduAction.
  ///
  /// In en, this message translates to:
  /// **'Read RaqibJo graduation case study'**
  String get raqibEduAction;

  /// No description provided for @studyRaqibIntro.
  ///
  /// In en, this message translates to:
  /// **'I built RaqibJo for my graduation project so families could share locations and request help in one Android app.'**
  String get studyRaqibIntro;

  /// No description provided for @studyRaqibChallenge.
  ///
  /// In en, this message translates to:
  /// **'Location updates and emergency alerts had to keep working when the phone screen was off.'**
  String get studyRaqibChallenge;

  /// No description provided for @studyRaqibBuilt.
  ///
  /// In en, this message translates to:
  /// **'I combined a location service with a safety map, one-tap SOS, chat and video calls.'**
  String get studyRaqibBuilt;

  /// No description provided for @studyRaqibResult.
  ///
  /// In en, this message translates to:
  /// **'Parents could see a child’s location, receive boundary alerts and respond to an SOS.'**
  String get studyRaqibResult;

  /// No description provided for @studyRaqibOutcome1.
  ///
  /// In en, this message translates to:
  /// **'Parents and children could sign in with separate roles and stay linked as a family.'**
  String get studyRaqibOutcome1;

  /// No description provided for @studyRaqibOutcome2.
  ///
  /// In en, this message translates to:
  /// **'Parents could set a safe area on the map and get an alert when their child left it.'**
  String get studyRaqibOutcome2;

  /// No description provided for @studyRaqibOutcome3.
  ///
  /// In en, this message translates to:
  /// **'Children could send an SOS with one tap. Families could follow up by chat, voice or video.'**
  String get studyRaqibOutcome3;

  /// No description provided for @workBandClientEyebrow.
  ///
  /// In en, this message translates to:
  /// **'Client systems'**
  String get workBandClientEyebrow;

  /// No description provided for @workBandIndependentEyebrow.
  ///
  /// In en, this message translates to:
  /// **'Live prototype & capstone'**
  String get workBandIndependentEyebrow;

  /// No description provided for @projectNameNatRing.
  ///
  /// In en, this message translates to:
  /// **'NatRing smart-ring companion'**
  String get projectNameNatRing;

  /// No description provided for @projectOutcomeNatRing.
  ///
  /// In en, this message translates to:
  /// **'People could watch a 30-second ECG live and review their sleep stages.'**
  String get projectOutcomeNatRing;

  /// No description provided for @raqibPreviewHeader.
  ///
  /// In en, this message translates to:
  /// **'Safety architecture & telemetry'**
  String get raqibPreviewHeader;

  /// No description provided for @commandPaletteTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick jump'**
  String get commandPaletteTitle;

  /// No description provided for @commandPaletteHint.
  ///
  /// In en, this message translates to:
  /// **'Search sections, case studies, or actions...'**
  String get commandPaletteHint;

  /// No description provided for @commandPaletteTrigger.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get commandPaletteTrigger;

  /// No description provided for @commandPaletteEmpty.
  ///
  /// In en, this message translates to:
  /// **'No matching items found.'**
  String get commandPaletteEmpty;

  /// No description provided for @commandPaletteShortcut.
  ///
  /// In en, this message translates to:
  /// **'Quick jump & command palette'**
  String get commandPaletteShortcut;

  /// No description provided for @commandPaletteCategorySections.
  ///
  /// In en, this message translates to:
  /// **'Sections'**
  String get commandPaletteCategorySections;

  /// No description provided for @commandPaletteCategoryStudies.
  ///
  /// In en, this message translates to:
  /// **'Case studies & work'**
  String get commandPaletteCategoryStudies;

  /// No description provided for @commandPaletteCategoryActions.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get commandPaletteCategoryActions;

  /// No description provided for @studyNatProblem1.
  ///
  /// In en, this message translates to:
  /// **'Before E-Health Gate, clinic and pharmacy staff retyped insurance details from paper vouchers. A patient could be waiting while the provider checked a prescription or requested approval for a test.'**
  String get studyNatProblem1;

  /// No description provided for @studyNatProblem2.
  ///
  /// In en, this message translates to:
  /// **'The same card check had to work across diagnosis, lab, radiology and pharmacy screens on Android and iOS. Pulling a card away early could interrupt any of those checks.'**
  String get studyNatProblem2;

  /// No description provided for @studyRingProblem1.
  ///
  /// In en, this message translates to:
  /// **'NatRing had to draw a live 30-second ECG while saving readings from a Bluetooth ring. Writing each packet separately could interrupt the waveform.'**
  String get studyRingProblem1;

  /// No description provided for @studyRingProblem2.
  ///
  /// In en, this message translates to:
  /// **'A Bluetooth connection can drop halfway through a reading. I needed to handle reconnection and encrypted storage without blocking the live display.'**
  String get studyRingProblem2;

  /// No description provided for @studyNatArchIntro.
  ///
  /// In en, this message translates to:
  /// **'Kotlin and Swift pass card data to Flutter through platform channels. Device keys sign each claim before it travels over HTTPS. WorkManager handles background jobs, and startup checks verify that each module loads after its dependencies.'**
  String get studyNatArchIntro;

  /// No description provided for @studyNatCh1Title.
  ///
  /// In en, this message translates to:
  /// **'ISO-7816 APDU protocol'**
  String get studyNatCh1Title;

  /// No description provided for @studyNatCh1S1Layer.
  ///
  /// In en, this message translates to:
  /// **'Hardware'**
  String get studyNatCh1S1Layer;

  /// No description provided for @studyNatCh1S1Title.
  ///
  /// In en, this message translates to:
  /// **'Raw APDU & E-Health Gate workflows'**
  String get studyNatCh1S1Title;

  /// No description provided for @studyNatCh1S1Body.
  ///
  /// In en, this message translates to:
  /// **'I built NFCCardReader around three ISO-7816 commands. The reader selects the application, verifies the PIN and reads the data. Kotlin and Swift return the result to Flutter for prescriptions, lab tests, radiology, physiotherapy, pharmacy and claims.'**
  String get studyNatCh1S1Body;

  /// No description provided for @studyNatCh1S2Layer.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get studyNatCh1S2Layer;

  /// No description provided for @studyNatCh1S2Title.
  ///
  /// In en, this message translates to:
  /// **'Hardware-backed signing'**
  String get studyNatCh1S2Title;

  /// No description provided for @studyNatCh1S2Body.
  ///
  /// In en, this message translates to:
  /// **'I kept private keys in Android Keystore or the iOS Secure Enclave. Each read produces a signed token tied to the device so the service can check where it came from.'**
  String get studyNatCh1S2Body;

  /// No description provided for @studyNatCh1S3Layer.
  ///
  /// In en, this message translates to:
  /// **'Resilience'**
  String get studyNatCh1S3Layer;

  /// No description provided for @studyNatCh1S3Title.
  ///
  /// In en, this message translates to:
  /// **'Recovering from a card pulled away early'**
  String get studyNatCh1S3Title;

  /// No description provided for @studyNatCh1S3Body.
  ///
  /// In en, this message translates to:
  /// **'If the card leaves the reader mid-command, the app times out, reconciles its state and retries the interrupted exchange.'**
  String get studyNatCh1S3Body;

  /// No description provided for @studyRingArchIntro.
  ///
  /// In en, this message translates to:
  /// **'NatRing sends Bluetooth readings to TelemetryBloc for the live display. A single writer saves encrypted batches every two seconds so the ECG can keep moving while the phone writes to storage.'**
  String get studyRingArchIntro;

  /// No description provided for @studyNatCh2Title.
  ///
  /// In en, this message translates to:
  /// **'NatRing BLE telemetry & TelemetryBloc'**
  String get studyNatCh2Title;

  /// No description provided for @studyNatCh2S1Layer.
  ///
  /// In en, this message translates to:
  /// **'Ingestion'**
  String get studyNatCh2S1Layer;

  /// No description provided for @studyNatCh2S1Title.
  ///
  /// In en, this message translates to:
  /// **'Single-writer batched SQLCipher (ADR-0001)'**
  String get studyNatCh2S1Title;

  /// No description provided for @studyNatCh2S1Body.
  ///
  /// In en, this message translates to:
  /// **'VitalsIngestionService collects readings for two seconds. TelemetryMapper converts packets into measurements and a single writer commits each batch to SQLCipher. A build flag lets the team roll back the change.'**
  String get studyNatCh2S1Body;

  /// No description provided for @studyNatCh2S2Layer.
  ///
  /// In en, this message translates to:
  /// **'Biometrics'**
  String get studyNatCh2S2Layer;

  /// No description provided for @studyNatCh2S2Title.
  ///
  /// In en, this message translates to:
  /// **'Live 30s ECG, workouts & FHIR medical export'**
  String get studyNatCh2S2Title;

  /// No description provided for @studyNatCh2S2Body.
  ///
  /// In en, this message translates to:
  /// **'The app checks signal quality during a 30-second ECG and handles sinus rhythm, AFib and unclassified results. It also tracks heart rate, oxygen saturation, HRV, sleep and 12 workout modes. Users can export data as PDF, CSV or FHIR.'**
  String get studyNatCh2S2Body;

  /// No description provided for @studyNatCh2S3Layer.
  ///
  /// In en, this message translates to:
  /// **'Consolidation'**
  String get studyNatCh2S3Layer;

  /// No description provided for @studyNatCh2S3Title.
  ///
  /// In en, this message translates to:
  /// **'Phased telemetry unification (ADR-0004)'**
  String get studyNatCh2S3Title;

  /// No description provided for @studyNatCh2S3Body.
  ///
  /// In en, this message translates to:
  /// **'On-demand measurements and continuous Bluetooth updates used separate code paths. I moved them into TelemetryBloc in stages so we could test each change independently.'**
  String get studyNatCh2S3Body;

  /// No description provided for @studyNatCh3Title.
  ///
  /// In en, this message translates to:
  /// **'Background sync & architecture governance'**
  String get studyNatCh3Title;

  /// No description provided for @studyNatCh3S1Layer.
  ///
  /// In en, this message translates to:
  /// **'Background Sync'**
  String get studyNatCh3S1Layer;

  /// No description provided for @studyNatCh3S1Title.
  ///
  /// In en, this message translates to:
  /// **'Encrypted SQLCipher & WorkManager jobs'**
  String get studyNatCh3S1Title;

  /// No description provided for @studyNatCh3S1Body.
  ///
  /// In en, this message translates to:
  /// **'SQLCipher encrypts local data with AES-256. WorkManager and BGTaskScheduler handle status checks, token refresh and scheduled sync. Failed jobs wait progressively longer between retries.'**
  String get studyNatCh3S1Body;

  /// No description provided for @studyNatCh3S2Layer.
  ///
  /// In en, this message translates to:
  /// **'Governance'**
  String get studyNatCh3S2Layer;

  /// No description provided for @studyNatCh3S2Title.
  ///
  /// In en, this message translates to:
  /// **'Glass-dark UI & canonical AppScreen templates (ADR-0003)'**
  String get studyNatCh3S2Title;

  /// No description provided for @studyNatCh3S2Body.
  ///
  /// In en, this message translates to:
  /// **'I standardized screens on AppScreen templates and added CI checks. The dashboard uses the same components for readings, readiness and milestones. Startup checks enforce dependency order.'**
  String get studyNatCh3S2Body;

  /// No description provided for @studyNatCh3S3Layer.
  ///
  /// In en, this message translates to:
  /// **'A11y & Tests'**
  String get studyNatCh3S3Layer;

  /// No description provided for @studyNatCh3S3Title.
  ///
  /// In en, this message translates to:
  /// **'Reduce-motion ECG bloom & fake hardware tests (ADR-0002)'**
  String get studyNatCh3S3Title;

  /// No description provided for @studyNatCh3S3Body.
  ///
  /// In en, this message translates to:
  /// **'I used a mock NFC channel to test interrupted reads. The ECG view respects reduced motion and limits repaints to the changing trace. AppLogger excludes personal data.'**
  String get studyNatCh3S3Body;

  /// No description provided for @studyEskProblem1.
  ///
  /// In en, this message translates to:
  /// **'A clinician opening a lab result and a university administrator checking a class list faced the same delay. Long lists stuttered as they scrolled. On older ward tablets, memory use could build up until the app crashed.'**
  String get studyEskProblem1;

  /// No description provided for @studyEskProblem2.
  ///
  /// In en, this message translates to:
  /// **'In the existing Flutter apps, screens depended directly on database models. A change to a shared data format could break an unrelated screen. We needed to replace those dependencies while the apps stayed in use.'**
  String get studyEskProblem2;

  /// No description provided for @studyEskRole1.
  ///
  /// In en, this message translates to:
  /// **'I led the Flutter refactor across hospital, clinic, laboratory, radiology and pharmacy screens, as well as school, university and training centre apps.'**
  String get studyEskRole1;

  /// No description provided for @studyEskRole2.
  ///
  /// In en, this message translates to:
  /// **'I used Flutter DevTools and Android Profiler to find memory growth and unnecessary redraws on ward tablets.'**
  String get studyEskRole2;

  /// No description provided for @studyEskRole3.
  ///
  /// In en, this message translates to:
  /// **'I moved one feature at a time into a separate package with a view model, typed API responses and a cache. Teams could keep releasing updates during the migration.'**
  String get studyEskRole3;

  /// No description provided for @studyEskArchIntro.
  ///
  /// In en, this message translates to:
  /// **'Views listen to their view models through streams and ValueNotifiers. A repository handles each request, reading from the local cache or calling a REST service. A service locator lets tests swap in a fake repository without changing the screen.'**
  String get studyEskArchIntro;

  /// No description provided for @studyEskCh1Title.
  ///
  /// In en, this message translates to:
  /// **'Modular package extraction'**
  String get studyEskCh1Title;

  /// No description provided for @studyEskCh1S1Layer.
  ///
  /// In en, this message translates to:
  /// **'Audit'**
  String get studyEskCh1S1Layer;

  /// No description provided for @studyEskCh1S1Title.
  ///
  /// In en, this message translates to:
  /// **'Mapping the dependencies'**
  String get studyEskCh1S1Title;

  /// No description provided for @studyEskCh1S1Body.
  ///
  /// In en, this message translates to:
  /// **'I mapped circular dependencies and shared state before separating clinical features such as pharmacy and radiology from administrative screens.'**
  String get studyEskCh1S1Body;

  /// No description provided for @studyEskCh1S2Layer.
  ///
  /// In en, this message translates to:
  /// **'Decoupling'**
  String get studyEskCh1S2Layer;

  /// No description provided for @studyEskCh1S2Title.
  ///
  /// In en, this message translates to:
  /// **'One package per feature'**
  String get studyEskCh1S2Title;

  /// No description provided for @studyEskCh1S2Body.
  ///
  /// In en, this message translates to:
  /// **'Each feature became a Dart package with a small public interface. A shared package handled authentication, networking, styling and storage.'**
  String get studyEskCh1S2Body;

  /// No description provided for @studyEskCh1S3Layer.
  ///
  /// In en, this message translates to:
  /// **'Injection'**
  String get studyEskCh1S3Layer;

  /// No description provided for @studyEskCh1S3Title.
  ///
  /// In en, this message translates to:
  /// **'Service locator & repositories'**
  String get studyEskCh1S3Title;

  /// No description provided for @studyEskCh1S3Body.
  ///
  /// In en, this message translates to:
  /// **'I put the REST client behind a repository. Tests could substitute a fake repository and run a single feature without starting the entire app.'**
  String get studyEskCh1S3Body;

  /// No description provided for @studyEskCh2Title.
  ///
  /// In en, this message translates to:
  /// **'Rendering dense screens'**
  String get studyEskCh2Title;

  /// No description provided for @studyEskCh2S1Layer.
  ///
  /// In en, this message translates to:
  /// **'Viewport'**
  String get studyEskCh2S1Layer;

  /// No description provided for @studyEskCh2S1Title.
  ///
  /// In en, this message translates to:
  /// **'Custom slivers & lazy loading'**
  String get studyEskCh2S1Title;

  /// No description provided for @studyEskCh2S1Body.
  ///
  /// In en, this message translates to:
  /// **'I replaced nested lists with CustomScrollView and SliverList. A long roster, a set of lab results or a course catalogue builds rows as they enter the viewport.'**
  String get studyEskCh2S1Body;

  /// No description provided for @studyEskCh2S2Layer.
  ///
  /// In en, this message translates to:
  /// **'Cache'**
  String get studyEskCh2S2Layer;

  /// No description provided for @studyEskCh2S2Title.
  ///
  /// In en, this message translates to:
  /// **'Two-level cache & duplicate queries'**
  String get studyEskCh2S2Title;

  /// No description provided for @studyEskCh2S2Body.
  ///
  /// In en, this message translates to:
  /// **'The app checks a small in-memory cache first, then an indexed SQLite store. Repeat lookups for doctors, medicines and grades avoid an extra network request.'**
  String get studyEskCh2S2Body;

  /// No description provided for @studyEskCh2S3Layer.
  ///
  /// In en, this message translates to:
  /// **'Raster'**
  String get studyEskCh2S3Layer;

  /// No description provided for @studyEskCh2S3Title.
  ///
  /// In en, this message translates to:
  /// **'Cheaper painting & clipping'**
  String get studyEskCh2S3Title;

  /// No description provided for @studyEskCh2S3Body.
  ///
  /// In en, this message translates to:
  /// **'I removed unnecessary opacity and clipping layers. A RepaintBoundary keeps static headers out of the work needed for each scroll frame. Dense hospital tables maintained 60 FPS.'**
  String get studyEskCh2S3Body;

  /// No description provided for @studyEskCh3Title.
  ///
  /// In en, this message translates to:
  /// **'Error handling'**
  String get studyEskCh3Title;

  /// No description provided for @studyEskCh3S1Layer.
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get studyEskCh3S1Layer;

  /// No description provided for @studyEskCh3S1Title.
  ///
  /// In en, this message translates to:
  /// **'Network interceptors'**
  String get studyEskCh3S1Title;

  /// No description provided for @studyEskCh3S1Body.
  ///
  /// In en, this message translates to:
  /// **'I added timeouts, token refresh and retries with increasing delays to handle unreliable Wi-Fi on hospital wards.'**
  String get studyEskCh3S1Body;

  /// No description provided for @studyEskCh3S2Layer.
  ///
  /// In en, this message translates to:
  /// **'Validation'**
  String get studyEskCh3S2Layer;

  /// No description provided for @studyEskCh3S2Title.
  ///
  /// In en, this message translates to:
  /// **'Typed API contracts'**
  String get studyEskCh3S2Title;

  /// No description provided for @studyEskCh3S2Body.
  ///
  /// In en, this message translates to:
  /// **'Generated Dart models validate responses before they reach the screen. The repository can report an invalid field without the view failing during rendering.'**
  String get studyEskCh3S2Body;

  /// No description provided for @studyEskCh3S3Layer.
  ///
  /// In en, this message translates to:
  /// **'Diagnostics'**
  String get studyEskCh3S3Layer;

  /// No description provided for @studyEskCh3S3Title.
  ///
  /// In en, this message translates to:
  /// **'Crash reporting & logging'**
  String get studyEskCh3S3Title;

  /// No description provided for @studyEskCh3S3Body.
  ///
  /// In en, this message translates to:
  /// **'Crash reports include the sequence of events leading up to a failure. That gave us a way to investigate issues that appeared only after hours of use.'**
  String get studyEskCh3S3Body;

  /// No description provided for @studySolProblem1.
  ///
  /// In en, this message translates to:
  /// **'A shopper presents a voucher at the register. The cashier needs to scan it and confirm it is valid, even when store reception is poor. Different merchants also need their own branding on phones and tablets.'**
  String get studySolProblem1;

  /// No description provided for @studySolProblem2.
  ///
  /// In en, this message translates to:
  /// **'The second app had a different bottleneck. Capturing a story could freeze the preview on a mid-range phone. Uploading several high-resolution photos together could exhaust memory. Both apps had to launch on schedule.'**
  String get studySolProblem2;

  /// No description provided for @studySolRole1.
  ///
  /// In en, this message translates to:
  /// **'I built barcode and QR scanning for vouchers and cached rewards in encrypted storage for use when coverage dropped.'**
  String get studySolRole1;

  /// No description provided for @studySolRole2.
  ///
  /// In en, this message translates to:
  /// **'I built the camera preview and flash controls, moved compression and metadata cleanup off the main thread, and added resumable uploads to S3.'**
  String get studySolRole2;

  /// No description provided for @studySolRole3.
  ///
  /// In en, this message translates to:
  /// **'I created shared Flutter controls and typed REST models. Merchants could change their branding without rebuilding the app.'**
  String get studySolRole3;

  /// No description provided for @studySolArchIntro.
  ///
  /// In en, this message translates to:
  /// **'The camera sends raw frames through a platform channel. Background isolates resize, watermark and encode images while the interface stays responsive. In the loyalty app, only the widgets that use a changed brand token need to rebuild.'**
  String get studySolArchIntro;

  /// No description provided for @studySolCh1Title.
  ///
  /// In en, this message translates to:
  /// **'Background isolate compression & camera pipeline'**
  String get studySolCh1Title;

  /// No description provided for @studySolCh1S1Layer.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get studySolCh1S1Layer;

  /// No description provided for @studySolCh1S1Title.
  ///
  /// In en, this message translates to:
  /// **'Hardware-accelerated camera'**
  String get studySolCh1S1Title;

  /// No description provided for @studySolCh1S1Body.
  ///
  /// In en, this message translates to:
  /// **'I connected the preview to the camera controller and added tap-to-focus, exposure lock and flash controls for low-light recording.'**
  String get studySolCh1S1Body;

  /// No description provided for @studySolCh1S2Layer.
  ///
  /// In en, this message translates to:
  /// **'Isolates'**
  String get studySolCh1S2Layer;

  /// No description provided for @studySolCh1S2Title.
  ///
  /// In en, this message translates to:
  /// **'Encoding in a background isolate'**
  String get studySolCh1S2Title;

  /// No description provided for @studySolCh1S2Body.
  ///
  /// In en, this message translates to:
  /// **'A Dart isolate corrects orientation, resizes the image and encodes it as JPEG. The camera screen stays responsive while that work runs.'**
  String get studySolCh1S2Body;

  /// No description provided for @studySolCh1S3Layer.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get studySolCh1S3Layer;

  /// No description provided for @studySolCh1S3Title.
  ///
  /// In en, this message translates to:
  /// **'Direct S3 multipart uploads'**
  String get studySolCh1S3Title;

  /// No description provided for @studySolCh1S3Body.
  ///
  /// In en, this message translates to:
  /// **'The app uploads images directly to S3 in parts using presigned URLs. A dropped connection only interrupts the unfinished parts.'**
  String get studySolCh1S3Body;

  /// No description provided for @studySolCh2Title.
  ///
  /// In en, this message translates to:
  /// **'Multi-tenant design system & loyalty engine'**
  String get studySolCh2Title;

  /// No description provided for @studySolCh2S1Layer.
  ///
  /// In en, this message translates to:
  /// **'Tokens'**
  String get studySolCh2S1Layer;

  /// No description provided for @studySolCh2S1Title.
  ///
  /// In en, this message translates to:
  /// **'Per-tenant theme tokens'**
  String get studySolCh2S1Title;

  /// No description provided for @studySolCh2S1Body.
  ///
  /// In en, this message translates to:
  /// **'The merchant configuration supplies colors, type sizes and corner radii at runtime. Only components affected by a change need to rebuild.'**
  String get studySolCh2S1Body;

  /// No description provided for @studySolCh2S2Layer.
  ///
  /// In en, this message translates to:
  /// **'Barcode'**
  String get studySolCh2S2Layer;

  /// No description provided for @studySolCh2S2Title.
  ///
  /// In en, this message translates to:
  /// **'Barcode & QR scanning'**
  String get studySolCh2S2Title;

  /// No description provided for @studySolCh2S2Body.
  ///
  /// In en, this message translates to:
  /// **'The camera reads the voucher code and checks its checksum locally. Cashiers could scan and redeem a voucher in under 300 milliseconds.'**
  String get studySolCh2S2Body;

  /// No description provided for @studySolCh2S3Layer.
  ///
  /// In en, this message translates to:
  /// **'Cache'**
  String get studySolCh2S3Layer;

  /// No description provided for @studySolCh2S3Title.
  ///
  /// In en, this message translates to:
  /// **'Offline coupon storage'**
  String get studySolCh2S3Title;

  /// No description provided for @studySolCh2S3Body.
  ///
  /// In en, this message translates to:
  /// **'The app stores earned rewards and barcode tokens in encrypted local storage so redemption can continue when a store loses coverage.'**
  String get studySolCh2S3Body;

  /// No description provided for @studySolCh3Title.
  ///
  /// In en, this message translates to:
  /// **'Performance profiling & UI polish'**
  String get studySolCh3Title;

  /// No description provided for @studySolCh3S1Layer.
  ///
  /// In en, this message translates to:
  /// **'Raster'**
  String get studySolCh3S1Layer;

  /// No description provided for @studySolCh3S1Title.
  ///
  /// In en, this message translates to:
  /// **'Social feed virtualization'**
  String get studySolCh3S1Title;

  /// No description provided for @studySolCh3S1Body.
  ///
  /// In en, this message translates to:
  /// **'I limited how many images the feed keeps in memory and built story cards as they entered the viewport.'**
  String get studySolCh3S1Body;

  /// No description provided for @studySolCh3S2Layer.
  ///
  /// In en, this message translates to:
  /// **'Animation'**
  String get studySolCh3S2Layer;

  /// No description provided for @studySolCh3S2Title.
  ///
  /// In en, this message translates to:
  /// **'Gesture feedback'**
  String get studySolCh3S2Title;

  /// No description provided for @studySolCh3S2Body.
  ///
  /// In en, this message translates to:
  /// **'Short animations and haptic feedback confirm when someone redeems a voucher, likes a story or flips a reward card.'**
  String get studySolCh3S2Body;

  /// No description provided for @studySolCh3S3Layer.
  ///
  /// In en, this message translates to:
  /// **'Governance'**
  String get studySolCh3S3Layer;

  /// No description provided for @studySolCh3S3Title.
  ///
  /// In en, this message translates to:
  /// **'Shared component library'**
  String get studySolCh3S3Title;

  /// No description provided for @studySolCh3S3Body.
  ///
  /// In en, this message translates to:
  /// **'Both teams used the same buttons, inputs, sheets and notifications. We could ship a fix once and use it in both apps.'**
  String get studySolCh3S3Body;

  /// No description provided for @studyFaisProblem1.
  ///
  /// In en, this message translates to:
  /// **'At Future Advanced Internet Solutions (FuAIS), a shopper could pay successfully and lose the connection before the confirmation appeared. Retrying risked a second charge. Leaving the app could mean starting over.'**
  String get studyFaisProblem1;

  /// No description provided for @studyFaisProblem2.
  ///
  /// In en, this message translates to:
  /// **'For someone following a workout, locking the phone could stop the audio. A sudden drop in network speed could also stall the video mid-exercise.'**
  String get studyFaisProblem2;

  /// No description provided for @studyFaisRole1.
  ///
  /// In en, this message translates to:
  /// **'I connected Flutter and native Android checkout screens to the payment APIs. I saved each order locally and reused its payment key on retries.'**
  String get studyFaisRole1;

  /// No description provided for @studyFaisRole2.
  ///
  /// In en, this message translates to:
  /// **'I built WebRTC streaming features for the fitness app, adapted buffering to network speed and used an Android foreground service for playback.'**
  String get studyFaisRole2;

  /// No description provided for @studyFaisRole3.
  ///
  /// In en, this message translates to:
  /// **'I matched crash reports with server logs and playback timings to find failures that only appeared in production.'**
  String get studyFaisRole3;

  /// No description provided for @studyFaisArchIntro.
  ///
  /// In en, this message translates to:
  /// **'Checkout saves each state change in local SQL so an interrupted order can resume. For playback, Flutter talks to native Android audio and video APIs over platform channels. The buffer adapts as network speed changes.'**
  String get studyFaisArchIntro;

  /// No description provided for @studyFaisCh1Title.
  ///
  /// In en, this message translates to:
  /// **'Transactional checkout funnel & idempotency'**
  String get studyFaisCh1Title;

  /// No description provided for @studyFaisCh1S1Layer.
  ///
  /// In en, this message translates to:
  /// **'Integrity'**
  String get studyFaisCh1S1Layer;

  /// No description provided for @studyFaisCh1S1Title.
  ///
  /// In en, this message translates to:
  /// **'Client-generated idempotency keys'**
  String get studyFaisCh1S1Title;

  /// No description provided for @studyFaisCh1S1Body.
  ///
  /// In en, this message translates to:
  /// **'The app generates a UUID for each new payment. If the response times out, the retry carries the original UUID so the server can recognize the same payment.'**
  String get studyFaisCh1S1Body;

  /// No description provided for @studyFaisCh1S2Layer.
  ///
  /// In en, this message translates to:
  /// **'State machine'**
  String get studyFaisCh1S2Layer;

  /// No description provided for @studyFaisCh1S2Title.
  ///
  /// In en, this message translates to:
  /// **'Predictable checkout navigation'**
  String get studyFaisCh1S2Title;

  /// No description provided for @studyFaisCh1S2Body.
  ///
  /// In en, this message translates to:
  /// **'I modeled cart, delivery, payment and confirmation as separate states. While a payment is pending, navigation cannot accidentally start another payment.'**
  String get studyFaisCh1S2Body;

  /// No description provided for @studyFaisCh1S3Layer.
  ///
  /// In en, this message translates to:
  /// **'Persistence'**
  String get studyFaisCh1S3Layer;

  /// No description provided for @studyFaisCh1S3Title.
  ///
  /// In en, this message translates to:
  /// **'Orders staged locally first'**
  String get studyFaisCh1S3Title;

  /// No description provided for @studyFaisCh1S3Body.
  ///
  /// In en, this message translates to:
  /// **'The app saves the cart and order in SQLite before making a request. If Android stops the process, checkout can resume with the same order.'**
  String get studyFaisCh1S3Body;

  /// No description provided for @studyFaisCh2Title.
  ///
  /// In en, this message translates to:
  /// **'Media streaming that keeps playing'**
  String get studyFaisCh2Title;

  /// No description provided for @studyFaisCh2S1Layer.
  ///
  /// In en, this message translates to:
  /// **'Lifecycle'**
  String get studyFaisCh2S1Layer;

  /// No description provided for @studyFaisCh2S1Title.
  ///
  /// In en, this message translates to:
  /// **'Foreground service & audio focus'**
  String get studyFaisCh2S1Title;

  /// No description provided for @studyFaisCh2S1Body.
  ///
  /// In en, this message translates to:
  /// **'I used a foreground service, playback notification and audio-focus listener to keep audio playing when someone switched apps or locked the phone.'**
  String get studyFaisCh2S1Body;

  /// No description provided for @studyFaisCh2S2Layer.
  ///
  /// In en, this message translates to:
  /// **'Buffering'**
  String get studyFaisCh2S2Layer;

  /// No description provided for @studyFaisCh2S2Title.
  ///
  /// In en, this message translates to:
  /// **'Adaptive buffering'**
  String get studyFaisCh2S2Title;

  /// No description provided for @studyFaisCh2S2Body.
  ///
  /// In en, this message translates to:
  /// **'The player estimates connection speed from recent transfers. It adjusts the audio and video buffers as throughput changes to avoid pauses.'**
  String get studyFaisCh2S2Body;

  /// No description provided for @studyFaisCh2S3Layer.
  ///
  /// In en, this message translates to:
  /// **'Telemetry'**
  String get studyFaisCh2S3Layer;

  /// No description provided for @studyFaisCh2S3Title.
  ///
  /// In en, this message translates to:
  /// **'Playback quality telemetry'**
  String get studyFaisCh2S3Title;

  /// No description provided for @studyFaisCh2S3Body.
  ///
  /// In en, this message translates to:
  /// **'I tracked playback start time, bitrate and buffer underruns. Those measurements helped isolate network bottlenecks and tune content delivery.'**
  String get studyFaisCh2S3Body;

  /// No description provided for @studyFaisCh3Title.
  ///
  /// In en, this message translates to:
  /// **'Data-driven triage & resolution'**
  String get studyFaisCh3Title;

  /// No description provided for @studyFaisCh3S1Layer.
  ///
  /// In en, this message translates to:
  /// **'Monitoring'**
  String get studyFaisCh3S1Layer;

  /// No description provided for @studyFaisCh3S1Title.
  ///
  /// In en, this message translates to:
  /// **'Network interceptors'**
  String get studyFaisCh3S1Title;

  /// No description provided for @studyFaisCh3S1Body.
  ///
  /// In en, this message translates to:
  /// **'I recorded response times, payload sizes and status codes to find slow endpoints before customers reported them.'**
  String get studyFaisCh3S1Body;

  /// No description provided for @studyFaisCh3S2Layer.
  ///
  /// In en, this message translates to:
  /// **'Triage'**
  String get studyFaisCh3S2Layer;

  /// No description provided for @studyFaisCh3S2Title.
  ///
  /// In en, this message translates to:
  /// **'Root-cause diagnosis'**
  String get studyFaisCh3S2Title;

  /// No description provided for @studyFaisCh3S2Body.
  ///
  /// In en, this message translates to:
  /// **'I matched crash reports with server logs to find cases where the app and older services interpreted the same response differently.'**
  String get studyFaisCh3S2Body;

  /// No description provided for @studyFaisCh3S3Layer.
  ///
  /// In en, this message translates to:
  /// **'Efficiency'**
  String get studyFaisCh3S3Layer;

  /// No description provided for @studyFaisCh3S3Title.
  ///
  /// In en, this message translates to:
  /// **'Faster JSON parsing'**
  String get studyFaisCh3S3Title;

  /// No description provided for @studyFaisCh3S3Body.
  ///
  /// In en, this message translates to:
  /// **'I decoded catalogue fields only as the screen needed them. Large search results used less memory.'**
  String get studyFaisCh3S3Body;

  /// No description provided for @studyRaqibShareTitle.
  ///
  /// In en, this message translates to:
  /// **'RaqibJo — Android Graduation Project'**
  String get studyRaqibShareTitle;

  /// No description provided for @studyRaqibProblem1.
  ///
  /// In en, this message translates to:
  /// **'For my Software Engineering graduation project at Al-Hussein Bin Talal University, I built RaqibJo around a family’s response to an alert. A parent needed to check the map, see whether a child had left a safe area and start a chat or video call in the same app.'**
  String get studyRaqibProblem1;

  /// No description provided for @studyRaqibProblem2.
  ///
  /// In en, this message translates to:
  /// **'Location updates had to continue with the screen off. A foreground service with a persistent notification handled tracking, while the two devices needed to keep family membership, notification tokens, safety boundaries and messages in sync.'**
  String get studyRaqibProblem2;

  /// No description provided for @studyRaqibRole1.
  ///
  /// In en, this message translates to:
  /// **'I built the native Android app in Java, from registration and family pairing to live location sharing.'**
  String get studyRaqibRole1;

  /// No description provided for @studyRaqibRole2.
  ///
  /// In en, this message translates to:
  /// **'I connected the foreground GPS service to Firebase and built the live map, adjustable safety radius and boundary checks in MapsActivity.'**
  String get studyRaqibRole2;

  /// No description provided for @studyRaqibRole3.
  ///
  /// In en, this message translates to:
  /// **'I added one-tap SOS alerts, family chat and audio and video calls with PeerJS and WebRTC.'**
  String get studyRaqibRole3;

  /// No description provided for @studyRaqibArchIntro.
  ///
  /// In en, this message translates to:
  /// **'After email verification, Firestore stores each person’s role and family ID. Firebase Realtime Database keeps the map coordinates, safety radius, messaging tokens and family chat in sync.'**
  String get studyRaqibArchIntro;

  /// No description provided for @studyRaqibCh1Title.
  ///
  /// In en, this message translates to:
  /// **'Foreground GPS tracking & family pairing'**
  String get studyRaqibCh1Title;

  /// No description provided for @studyRaqibCh1S1Layer.
  ///
  /// In en, this message translates to:
  /// **'Auth & Roles'**
  String get studyRaqibCh1S1Layer;

  /// No description provided for @studyRaqibCh1S1Title.
  ///
  /// In en, this message translates to:
  /// **'Parent-child account linking'**
  String get studyRaqibCh1S1Title;

  /// No description provided for @studyRaqibCh1S1Body.
  ///
  /// In en, this message translates to:
  /// **'Registration splits accounts into parent and child roles backed by Firebase Authentication email verification and Firestore user documents indexed by a shared family parentid.'**
  String get studyRaqibCh1S1Body;

  /// No description provided for @studyRaqibCh1S2Layer.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get studyRaqibCh1S2Layer;

  /// No description provided for @studyRaqibCh1S2Title.
  ///
  /// In en, this message translates to:
  /// **'Persistent foreground service'**
  String get studyRaqibCh1S2Title;

  /// No description provided for @studyRaqibCh1S2Body.
  ///
  /// In en, this message translates to:
  /// **'Started LocationServices on a dedicated Android NotificationChannel using FusedLocationProviderClient at high accuracy so active location updates survive background navigation.'**
  String get studyRaqibCh1S2Body;

  /// No description provided for @studyRaqibCh1S3Layer.
  ///
  /// In en, this message translates to:
  /// **'Realtime Sync'**
  String get studyRaqibCh1S3Layer;

  /// No description provided for @studyRaqibCh1S3Title.
  ///
  /// In en, this message translates to:
  /// **'Scoped Realtime Database paths'**
  String get studyRaqibCh1S3Title;

  /// No description provided for @studyRaqibCh1S3Body.
  ///
  /// In en, this message translates to:
  /// **'Published live child latitude and longitude nodes under the parent family subtree so guardian devices observing that group reflect movement as updates arrive.'**
  String get studyRaqibCh1S3Body;

  /// No description provided for @studyRaqibCh2Title.
  ///
  /// In en, this message translates to:
  /// **'Google Maps perimeter & safety-radius alerts'**
  String get studyRaqibCh2Title;

  /// No description provided for @studyRaqibCh2S1Layer.
  ///
  /// In en, this message translates to:
  /// **'Visualization'**
  String get studyRaqibCh2S1Layer;

  /// No description provided for @studyRaqibCh2S1Title.
  ///
  /// In en, this message translates to:
  /// **'Hybrid map & safety circle overlay'**
  String get studyRaqibCh2S1Title;

  /// No description provided for @studyRaqibCh2S1Body.
  ///
  /// In en, this message translates to:
  /// **'Configured Google Maps with hybrid satellite imagery, per-member markers, and a red translucent Circle overlay dynamically sized from the parent\'s chosen kilometer perimeter.'**
  String get studyRaqibCh2S1Body;

  /// No description provided for @studyRaqibCh2S2Layer.
  ///
  /// In en, this message translates to:
  /// **'Controls'**
  String get studyRaqibCh2S2Layer;

  /// No description provided for @studyRaqibCh2S2Title.
  ///
  /// In en, this message translates to:
  /// **'Role-gated perimeter configuration'**
  String get studyRaqibCh2S2Title;

  /// No description provided for @studyRaqibCh2S2Body.
  ///
  /// In en, this message translates to:
  /// **'Restricted the perimeter radius selector in the UI to parent accounts and synchronized the chosen radius node across Firebase Realtime Database.'**
  String get studyRaqibCh2S2Body;

  /// No description provided for @studyRaqibCh2S3Layer.
  ///
  /// In en, this message translates to:
  /// **'Detection'**
  String get studyRaqibCh2S3Layer;

  /// No description provided for @studyRaqibCh2S3Title.
  ///
  /// In en, this message translates to:
  /// **'Great-circle distance checks'**
  String get studyRaqibCh2S3Title;

  /// No description provided for @studyRaqibCh2S3Body.
  ///
  /// In en, this message translates to:
  /// **'Evaluated surface distance in meters between parent and child coordinates against the active perimeter radius and dispatched high-priority notifications whenever a boundary breach occurred.'**
  String get studyRaqibCh2S3Body;

  /// No description provided for @studyRaqibCh3Title.
  ///
  /// In en, this message translates to:
  /// **'One-tap SOS alerts, family chat & WebRTC calls'**
  String get studyRaqibCh3Title;

  /// No description provided for @studyRaqibCh3S1Layer.
  ///
  /// In en, this message translates to:
  /// **'SOS Trigger'**
  String get studyRaqibCh3S1Layer;

  /// No description provided for @studyRaqibCh3S1Title.
  ///
  /// In en, this message translates to:
  /// **'Instant family push fan-out'**
  String get studyRaqibCh3S1Title;

  /// No description provided for @studyRaqibCh3S1Body.
  ///
  /// In en, this message translates to:
  /// **'Help_Press resolves registered family FCM tokens under the parent node (excluding the sender) and dispatches high-priority Firebase Cloud Messaging alerts displayed immediately on guardian lock screens.'**
  String get studyRaqibCh3S1Body;

  /// No description provided for @studyRaqibCh3S2Layer.
  ///
  /// In en, this message translates to:
  /// **'Messaging'**
  String get studyRaqibCh3S2Layer;

  /// No description provided for @studyRaqibCh3S2Title.
  ///
  /// In en, this message translates to:
  /// **'Family chat room & photo sharing'**
  String get studyRaqibCh3S2Title;

  /// No description provided for @studyRaqibCh3S2Body.
  ///
  /// In en, this message translates to:
  /// **'Implemented group messaging inside ChatRoom using Firebase Realtime Database listeners, custom list adapters, Camera/Storage FileProvider image capture, and Firebase Storage uploads.'**
  String get studyRaqibCh3S2Body;

  /// No description provided for @studyRaqibCh3S3Layer.
  ///
  /// In en, this message translates to:
  /// **'Audio / Video'**
  String get studyRaqibCh3S3Layer;

  /// No description provided for @studyRaqibCh3S3Title.
  ///
  /// In en, this message translates to:
  /// **'PeerJS WebRTC calling bridge'**
  String get studyRaqibCh3S3Title;

  /// No description provided for @studyRaqibCh3S3Body.
  ///
  /// In en, this message translates to:
  /// **'Built a WebView JavascriptInterface bridge running PeerJS local and remote video streams with native microphone and camera mute toggles.'**
  String get studyRaqibCh3S3Body;

  /// No description provided for @skillTierPrimary.
  ///
  /// In en, this message translates to:
  /// **'Primary craft'**
  String get skillTierPrimary;

  /// No description provided for @skillTierProduction.
  ///
  /// In en, this message translates to:
  /// **'Daily production'**
  String get skillTierProduction;

  /// No description provided for @skillTierFoundations.
  ///
  /// In en, this message translates to:
  /// **'Cross-stack foundations'**
  String get skillTierFoundations;

  /// No description provided for @skillsProvenInLabel.
  ///
  /// In en, this message translates to:
  /// **'Verified in production'**
  String get skillsProvenInLabel;

  /// No description provided for @skillsViewBlueprint.
  ///
  /// In en, this message translates to:
  /// **'Architecture blueprint'**
  String get skillsViewBlueprint;

  /// Accessibility label for jumping from a skill dossier to an engineering blueprint.
  ///
  /// In en, this message translates to:
  /// **'Open engineering blueprint for {topic}'**
  String skillsViewBlueprintSemantics(String topic);

  /// No description provided for @skillsContractLabel.
  ///
  /// In en, this message translates to:
  /// **'Production pattern'**
  String get skillsContractLabel;

  /// No description provided for @skillDetailFlutter.
  ///
  /// In en, this message translates to:
  /// **'Production Flutter and Dart across healthcare, wearable telemetry, e-learning, commerce and media apps: BLoC/Cubit state boundaries, GoRouter StatefulShellRoute navigation, custom painters (ECG & sleep hypnograms), platform channels, CI-enforced screen templates, and DevTools profiling.'**
  String get skillDetailFlutter;

  /// No description provided for @skillDetailBle.
  ///
  /// In en, this message translates to:
  /// **'Continuous BLE smart-ring discovery, pairing, connection-gate recovery, and real-time biometric streaming: live 30s ECG waveform capture & rhythm classification, TripleHealthRing readiness, stepped sleep hypnograms, 12-mode HR-zone/GPS workouts, and 2s single-writer batched SQLCipher ingestion.'**
  String get skillDetailBle;

  /// No description provided for @skillDetailAndroid.
  ///
  /// In en, this message translates to:
  /// **'Native Android in Kotlin and Java: NFC and smart-card access, background services with WorkManager, and the platform code that Flutter calls through channels.'**
  String get skillDetailAndroid;

  /// No description provided for @skillDetailQr.
  ///
  /// In en, this message translates to:
  /// **'QR and 1D/2D barcode scanning and generation inside mobile workflows.'**
  String get skillDetailQr;

  /// No description provided for @skillDetailAlgo.
  ///
  /// In en, this message translates to:
  /// **'Algorithms and data structures, applied to testing and optimising mobile code.'**
  String get skillDetailAlgo;

  /// No description provided for @skillDetailIos.
  ///
  /// In en, this message translates to:
  /// **'Swift basics and iOS platform channels for bridging Flutter to native iOS.'**
  String get skillDetailIos;

  /// No description provided for @skillDetailArch.
  ///
  /// In en, this message translates to:
  /// **'MVVM and Clean Architecture with explicit BLoC-vs-Cubit policies, ordered modular dependency-injection graphs, written ADRs, and CI-enforced canonical screen templates that keep multi-app suites maintainable and testable.'**
  String get skillDetailArch;

  /// No description provided for @skillDetailOffline.
  ///
  /// In en, this message translates to:
  /// **'Encrypted SQLCipher local persistence and background synchronization: single-writer 2s-batched wearable ingestion (ADR-0001) eliminating write races under high-frequency BLE streams, paired with WorkManager background jobs and exponential-backoff retries.'**
  String get skillDetailOffline;

  /// No description provided for @skillDetailDesign.
  ///
  /// In en, this message translates to:
  /// **'3-tier semantic token systems (ThemeExtension), canonical AppScreen templates with 4-state matrices (ADR-0003), WCAG AA / RTL / reduce-motion discipline, and automated CI guardrail tests blocking raw scaffolds or un-tokenized styles.'**
  String get skillDetailDesign;

  /// No description provided for @skillDetailGit.
  ///
  /// In en, this message translates to:
  /// **'Git, GitHub and Bitbucket workflows with code review and testing before release.'**
  String get skillDetailGit;

  /// No description provided for @skillDetailSql.
  ///
  /// In en, this message translates to:
  /// **'MySQL and SQL Server on the backend side of integrations, and SQLite for local storage in offline-first apps.'**
  String get skillDetailSql;

  /// No description provided for @skillDetailNfc.
  ///
  /// In en, this message translates to:
  /// **'NFC integration and smart-card reading over ISO 7816 APDUs. Designed the NFCCardReader interface so multiple smart-card technologies sit behind one contract across clinical provider workflows.'**
  String get skillDetailNfc;

  /// No description provided for @skillDetailAuth.
  ///
  /// In en, this message translates to:
  /// **'Token lifecycle: two-step JWT issuance, secure token storage and GUID-based device binding for sensitive patient data.'**
  String get skillDetailAuth;

  /// No description provided for @skillDetailCrypto.
  ///
  /// In en, this message translates to:
  /// **'RSA, AES and PBKDF2 with careful key handling, alongside hardware-bound token storage for sensitive data.'**
  String get skillDetailCrypto;

  /// No description provided for @skillDetailApi.
  ///
  /// In en, this message translates to:
  /// **'RESTful and SOAP service integration: typed data layers, request interceptors, retry policies and consistent error handling for enterprise backends.'**
  String get skillDetailApi;

  /// No description provided for @skillDetailFirebase.
  ///
  /// In en, this message translates to:
  /// **'Firebase in production mobile apps.'**
  String get skillDetailFirebase;

  /// No description provided for @skillDetailCdn.
  ///
  /// In en, this message translates to:
  /// **'AWS CloudFront for delivering app assets and media.'**
  String get skillDetailCdn;

  /// No description provided for @skillDetailHealth.
  ///
  /// In en, this message translates to:
  /// **'Healthcare, wearable biometrics, and government smart-ID systems: ISO-7816 NFC smart-card claims, clinical provider modules (diagnosis, lab, radiology, pharmacy), continuous smart-ring ECG & vitals monitoring, and PDF/CSV/FHIR medical export.'**
  String get skillDetailHealth;

  /// No description provided for @skillDetailCommerce.
  ///
  /// In en, this message translates to:
  /// **'Commerce, ERP and e-learning: bilingual Arabic/English ERP workflows (sales, inventory & vans, cheques, accounting, JoFotara e-invoicing), m-commerce checkout, and virtual-lab e-learning apps.'**
  String get skillDetailCommerce;

  /// No description provided for @skillDetailLanguage.
  ///
  /// In en, this message translates to:
  /// **'Professional English and native Arabic, working inside international teams.'**
  String get skillDetailLanguage;

  /// No description provided for @skillScopeCommerce.
  ///
  /// In en, this message translates to:
  /// **'Enterprise and commerce apps'**
  String get skillScopeCommerce;

  /// No description provided for @skillScopeFoundations.
  ///
  /// In en, this message translates to:
  /// **'Algorithms and mobile optimization'**
  String get skillScopeFoundations;

  /// No description provided for @skillScopeCrossPlatform.
  ///
  /// In en, this message translates to:
  /// **'Cross-platform work'**
  String get skillScopeCrossPlatform;

  /// No description provided for @skillScopeBackends.
  ///
  /// In en, this message translates to:
  /// **'Enterprise backends & SQLite'**
  String get skillScopeBackends;

  /// No description provided for @skillScopeFirebase.
  ///
  /// In en, this message translates to:
  /// **'Production apps'**
  String get skillScopeFirebase;

  /// No description provided for @skillScopeCdn.
  ///
  /// In en, this message translates to:
  /// **'Media and asset delivery'**
  String get skillScopeCdn;

  /// No description provided for @skillScopeInternational.
  ///
  /// In en, this message translates to:
  /// **'International teams'**
  String get skillScopeInternational;

  /// No description provided for @engTraceLayersSemantics.
  ///
  /// In en, this message translates to:
  /// **'Trace layers L1 to L{count}'**
  String engTraceLayersSemantics(int count);

  /// No description provided for @engTraceRecoverySemantics.
  ///
  /// In en, this message translates to:
  /// **'Trace recovery L{count} to L1'**
  String engTraceRecoverySemantics(int count);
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
      <String>['ar', 'cs', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'cs':
      return AppLocalizationsCs();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
