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
  /// **'Previous or next page'**
  String get keyboardHintArrows;

  /// No description provided for @keyboardHintHome.
  ///
  /// In en, this message translates to:
  /// **'Home   First page'**
  String get keyboardHintHome;

  /// No description provided for @keyboardHintEnd.
  ///
  /// In en, this message translates to:
  /// **'End   Last page'**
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

  /// No description provided for @soundEffectsOnTooltip.
  ///
  /// In en, this message translates to:
  /// **'Sound Effects: ON (Click to mute)'**
  String get soundEffectsOnTooltip;

  /// No description provided for @soundEffectsMutedTooltip.
  ///
  /// In en, this message translates to:
  /// **'Sound Effects: MUTED (Click to enable)'**
  String get soundEffectsMutedTooltip;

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
  /// **'© 2026 Abdallah Alhyari'**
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
  /// **'Health insurance claims, smart-ring readings and compliance tools.'**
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
  /// **'Clinics replaced paper forms with a contactless smart-card check.'**
  String get projectOutcomeNatHealth;

  /// No description provided for @projectOutcomeEskadenia.
  ///
  /// In en, this message translates to:
  /// **'Staff could scroll through patient records with fewer crashes on long shifts.'**
  String get projectOutcomeEskadenia;

  /// No description provided for @projectOutcomeFais.
  ///
  /// In en, this message translates to:
  /// **'More shoppers completed checkout and fewer needed help with failed orders.'**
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
  /// **'Both apps shipped on time. Customers could redeem rewards and creators could share videos.'**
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

  /// No description provided for @contactHeaderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Hiring for a senior mobile role or planning a project? Write directly or choose an email draft to edit before sending.'**
  String get contactHeaderSubtitle;

  /// No description provided for @skillsHeaderTitle.
  ///
  /// In en, this message translates to:
  /// **'Skills'**
  String get skillsHeaderTitle;

  /// No description provided for @skillsHeaderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What I work with and where I used it — organized from mobile platforms down to protocols and domains.'**
  String get skillsHeaderSubtitle;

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

  /// No description provided for @studyMore.
  ///
  /// In en, this message translates to:
  /// **'More case studies'**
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
  /// **'NatHealth administers health insurance. Its E-Health Gate system lets providers read a member’s card, request tests and get approvals without paper forms.'**
  String get studyNatBackground;

  /// No description provided for @studyEskBackground.
  ///
  /// In en, this message translates to:
  /// **'ESKADENIA’s hospital system, ESKA Carenet, connects clinical departments through shared patient records. ESKA Universities supports students from registration to graduation.'**
  String get studyEskBackground;

  /// No description provided for @studySolBackground.
  ///
  /// In en, this message translates to:
  /// **'Solutions Now develops Flutter apps for iOS and Android. Its public catalogue includes Yalla, an example of how stores let customers collect points and redeem rewards.'**
  String get studySolBackground;

  /// No description provided for @studyFaisBackground.
  ///
  /// In en, this message translates to:
  /// **'Future Advanced Internet Solutions uses the name FuAIS. The Amman team builds websites and mobile apps for businesses. Its public profile describes the company’s services, while the two projects here come from my own work.'**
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
  /// **'See all outcomes'**
  String get studySeeOutcomes;

  /// Shown above the English technical chapters in other locales; empty in English.
  ///
  /// In en, this message translates to:
  /// **''**
  String get studyEnglishNote;

  /// No description provided for @studyOutcomeSemantics.
  ///
  /// In en, this message translates to:
  /// **'Key outcome metric: {headline}. {body}'**
  String studyOutcomeSemantics(String headline, String body);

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
  /// **'“his work is always on top, and he welcomes any feedback and improvement.”'**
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

  /// No description provided for @studyRingSystem.
  ///
  /// In en, this message translates to:
  /// **'TelemetryBloc handles the BLE stream. A single writer saves readings to SQLCipher.'**
  String get studyRingSystem;

  /// No description provided for @studyNatIntro.
  ///
  /// In en, this message translates to:
  /// **'I led the mobile architecture for three NatHealth apps covering claims, smart-ring readings and compliance.'**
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

  /// No description provided for @studyNatOutcome1.
  ///
  /// In en, this message translates to:
  /// **'Instant contactless smart-card verification from flagship to budget handsets.'**
  String get studyNatOutcome1;

  /// No description provided for @studyNatOutcome2.
  ///
  /// In en, this message translates to:
  /// **'Unified NatRing feature screens onto CI-enforced AppScreen templates.'**
  String get studyNatOutcome2;

  /// No description provided for @studyNatOutcome3.
  ///
  /// In en, this message translates to:
  /// **'Protected clinical and biometric flows under a hardware-bound JWT lifecycle.'**
  String get studyNatOutcome3;

  /// No description provided for @studyNatOutcome4.
  ///
  /// In en, this message translates to:
  /// **'Coordinated healthcare clients shipped on one shared modular architecture.'**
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
  /// **'Staff could scroll smoothly through patient records, with fewer crashes on long shifts.'**
  String get studyEskResult;

  /// No description provided for @studyEskOutcome1.
  ///
  /// In en, this message translates to:
  /// **'Smooth frame pacing on dense hospital data tables and medical charts.'**
  String get studyEskOutcome1;

  /// No description provided for @studyEskOutcome2.
  ///
  /// In en, this message translates to:
  /// **'Higher client-side stability across multi-hour clinical shifts.'**
  String get studyEskOutcome2;

  /// No description provided for @studyEskOutcome4.
  ///
  /// In en, this message translates to:
  /// **'Enterprise platforms deployed across HIS, Clinic, University, and School workflows.'**
  String get studyEskOutcome4;

  /// No description provided for @studySolIntro.
  ///
  /// In en, this message translates to:
  /// **'I built two apps for iOS and Android. One let shoppers redeem points in stores. The other let people record and share short videos.'**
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
  /// **'Both apps launched on time. Stories played smoothly and shared components sped up later releases.'**
  String get studySolResult;

  /// No description provided for @studySolOutcome1.
  ///
  /// In en, this message translates to:
  /// **'Strong user reception across both iOS App Store and Google Play.'**
  String get studySolOutcome1;

  /// No description provided for @studySolOutcome2.
  ///
  /// In en, this message translates to:
  /// **'Faster subsequent feature delivery through the shared component library.'**
  String get studySolOutcome2;

  /// No description provided for @studySolOutcome3.
  ///
  /// In en, this message translates to:
  /// **'Smooth horizontal story carousel navigation without frame stutter.'**
  String get studySolOutcome3;

  /// No description provided for @studySolOutcome4.
  ///
  /// In en, this message translates to:
  /// **'Production consumer applications launched together on schedule.'**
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
  /// **'Higher checkout completion and fewer abandoned carts.'**
  String get studyFaisOutcome1;

  /// No description provided for @studyFaisOutcome2.
  ///
  /// In en, this message translates to:
  /// **'Fewer support tickets for failed orders.'**
  String get studyFaisOutcome2;

  /// No description provided for @studyFaisOutcome3.
  ///
  /// In en, this message translates to:
  /// **'Live issues traced and fixed from production data.'**
  String get studyFaisOutcome3;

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
  /// **'NFC smart cards (ISO 7816)'**
  String get archTopicNfc;

  /// No description provided for @archTopicKeystore.
  ///
  /// In en, this message translates to:
  /// **'Keystore and token lifecycle'**
  String get archTopicKeystore;

  /// No description provided for @archTopicState.
  ///
  /// In en, this message translates to:
  /// **'State management (BLoC)'**
  String get archTopicState;

  /// No description provided for @archTopicTelemetry.
  ///
  /// In en, this message translates to:
  /// **'BLE telemetry & ECG'**
  String get archTopicTelemetry;

  /// No description provided for @archTopicDesignSystem.
  ///
  /// In en, this message translates to:
  /// **'Design system & guardrails'**
  String get archTopicDesignSystem;

  /// No description provided for @uiReadCaseStudy.
  ///
  /// In en, this message translates to:
  /// **'Read case study'**
  String get uiReadCaseStudy;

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

  /// No description provided for @coverWorkedAtLabel.
  ///
  /// In en, this message translates to:
  /// **'Worked at'**
  String get coverWorkedAtLabel;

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

  /// No description provided for @skillProvenInLabel.
  ///
  /// In en, this message translates to:
  /// **'Proven in'**
  String get skillProvenInLabel;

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
  /// **'End-to-end parent and child role pairing persisted across Firebase Authentication, Cloud Firestore and Firebase Realtime Database.'**
  String get studyRaqibOutcome1;

  /// No description provided for @studyRaqibOutcome2.
  ///
  /// In en, this message translates to:
  /// **'Continuous foreground GPS updates rendered on Google Maps with configurable safety-radius overlays and automated boundary alerts.'**
  String get studyRaqibOutcome2;

  /// No description provided for @studyRaqibOutcome3.
  ///
  /// In en, this message translates to:
  /// **'Direct one-tap SOS alerts, group chat rooms with photo sharing and PeerJS WebRTC audio/video calling built in native Android Java.'**
  String get studyRaqibOutcome3;

  /// No description provided for @workBandClientEyebrow.
  ///
  /// In en, this message translates to:
  /// **'01 · Client systems'**
  String get workBandClientEyebrow;

  /// No description provided for @workBandIndependentEyebrow.
  ///
  /// In en, this message translates to:
  /// **'02 · Live prototype & capstone'**
  String get workBandIndependentEyebrow;

  /// No description provided for @workSwitchHealthGate.
  ///
  /// In en, this message translates to:
  /// **'Show E-Health Gate NFC preview'**
  String get workSwitchHealthGate;

  /// No description provided for @workSwitchNatRing.
  ///
  /// In en, this message translates to:
  /// **'Show NatRing wearable preview'**
  String get workSwitchNatRing;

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
