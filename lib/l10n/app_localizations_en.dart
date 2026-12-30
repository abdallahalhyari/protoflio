// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get navHome => 'Home';

  @override
  String get navWork => 'Work';

  @override
  String get navEngineering => 'Engineering';

  @override
  String get navExperience => 'Experience';

  @override
  String get navStack => 'Skills';

  @override
  String get navAbout => 'About';

  @override
  String get navContact => 'Contact';

  @override
  String get coverBrno => 'On-site in Brno from February 2027';

  @override
  String get roleDetails => 'Role details';

  @override
  String get engineeringDetails => 'Technical details';

  @override
  String get contactMore => 'More ways to connect';

  @override
  String get roleNatHealth =>
      'Replaced paper claims with instant NFC card checks and brought live NatRing readings to mobile.';

  @override
  String get roleEskadenia =>
      'Made clinical screens smoother and rebuilt hospital and university apps without downtime.';

  @override
  String get roleSolutions =>
      'Launched the rewards and video apps on time with a shared Flutter design system.';

  @override
  String get roleFais =>
      'Helped more shoppers complete checkout and reduced support requests for failed orders.';

  @override
  String get navResume => 'CV';

  @override
  String get introLocation => 'Amman, Jordan; Brno from February 2027';

  @override
  String get sectionEducation => 'Education';

  @override
  String get sectionCertifications => 'Certifications';

  @override
  String get contactReplyWindow =>
      'Replies within 24 hours, in English or Arabic';

  @override
  String get contactSendEmailBtn => 'Send email';

  @override
  String get contactCopyAddressBtn => 'Copy address';

  @override
  String get contactCopied => 'Copied';

  @override
  String get contactCopyFailed =>
      'Couldn’t copy. Select the email address and copy it manually.';

  @override
  String get skillsEmptyTitle => 'No skills in this category yet';

  @override
  String skillsNoMatch(String query) {
    return 'No skills match “$query”';
  }

  @override
  String get skillsNoMatchHint =>
      'Search by tool or topic, for example Kotlin or offline sync.';

  @override
  String get skillsEmptyShowAll => 'Show all skills';

  @override
  String get keyboardHintTitle => 'Keyboard shortcuts';

  @override
  String get keyboardHintDigits => '1–7   Jump to section';

  @override
  String get keyboardHintArrows => 'Previous or next page';

  @override
  String get keyboardHintHome => 'Home   First page';

  @override
  String get keyboardHintEnd => 'End   Last page';

  @override
  String get closeTooltip => 'Close';

  @override
  String get shortcutJumpPrimary => 'Jump to Work / Experience / Engineering';

  @override
  String get shortcutJumpSecondary => 'Jump to Skills / About / Contact';

  @override
  String get shortcutToggleTheme => 'Toggle theme mode';

  @override
  String get shortcutToggleAudio => 'Mute / unmute audio';

  @override
  String get shortcutViewCv => 'View CV';

  @override
  String get showHelpShortcut => 'Show this help';

  @override
  String get changeLanguage => 'Change language';

  @override
  String changeLanguageCurrent(String code) {
    return 'Change language. Current: $code';
  }

  @override
  String get switchToLightMode => 'Switch to light mode';

  @override
  String get switchToDarkMode => 'Switch to dark mode';

  @override
  String get muteSoundEffects => 'Mute sound effects';

  @override
  String get enableSoundEffects => 'Enable sound effects';

  @override
  String get soundEffectsOnTooltip => 'Sound Effects: ON (Click to mute)';

  @override
  String get soundEffectsMutedTooltip =>
      'Sound Effects: MUTED (Click to enable)';

  @override
  String get openNavigationMenu => 'Open navigation menu';

  @override
  String get menuLabel => 'MENU';

  @override
  String get sectionNavigationLabel => 'Section navigation';

  @override
  String get downloadResumePdf => 'Download CV (PDF)';

  @override
  String get previousSection => 'Previous section';

  @override
  String get engineeringTopic => 'Topic';

  @override
  String get previousTopic => 'Previous topic';

  @override
  String get nextTopic => 'Next topic';

  @override
  String get nextSection => 'Next section';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String resumeOpenError(Object publicUrl) {
    return 'Could not open resume — visit $publicUrl';
  }

  @override
  String projectOpenError(Object url) {
    return 'Could not open $url';
  }

  @override
  String get viewMyWork => 'View work';

  @override
  String get downloadResume => 'Download CV';

  @override
  String get introDownloadResume => 'Download CV';

  @override
  String get introSeniorEngineer => 'Senior mobile engineer';

  @override
  String get introSummary => 'I build secure mobile apps that are easy to use.';

  @override
  String get introAvailability =>
      'Based in Amman. Available now for remote and contract work.';

  @override
  String get introEmailMe => 'Start a conversation';

  @override
  String get introRoleLine => 'Senior Flutter & Android engineer';

  @override
  String get introWorkEligibility => 'Moving to Brno in February 2027';

  @override
  String get introAvailableContracts => 'Available for contracts';

  @override
  String get footerRightsReserved => '© 2026 Abdallah Alhyari';

  @override
  String get contactCall => 'Call';

  @override
  String get contactWhatsapp => 'WhatsApp';

  @override
  String get cardFactStudyValue =>
      'M.Sc. Open Informatics, Mendel University, from February 2027';

  @override
  String get cardFactPermitValue =>
      'Not needed in Czechia while studying full-time';

  @override
  String get contactVcard => 'Contact card';

  @override
  String get contactLinkedin => 'LinkedIn';

  @override
  String get contactGithub => 'GitHub';

  @override
  String get semanticPortrait => 'Portrait of Abdallah Alhyari';

  @override
  String get semanticTitle => 'Abdallah Alhyari, Senior Mobile Engineer';

  @override
  String get introTechStack =>
      'Flutter, Android (Kotlin), iOS, Clean Architecture, BLoC & GoRouter, offline-first SQLCipher, NFC APDU, BLE & ECG telemetry, JWT security, CI design-system guardrails';

  @override
  String get introBasedIn => 'Location';

  @override
  String get introStatus => 'Availability';

  @override
  String get introOpenForRoles => 'Open to senior mobile roles';

  @override
  String get navSectionCover => 'Cover';

  @override
  String get navSubCover => 'Senior Flutter & Android engineer';

  @override
  String get navSectionExperience => 'Experience';

  @override
  String get navSubExperience => 'Five years of enterprise mobile work';

  @override
  String get navSectionWork => 'Work';

  @override
  String get navSubWork => 'Case studies from production apps';

  @override
  String get navSectionStack => 'Skills';

  @override
  String get navSubStack => 'Tools and disciplines';

  @override
  String get navSectionEngineering => 'Engineering';

  @override
  String get navSubEngineering => 'How the apps are built';

  @override
  String get navSectionAbout => 'About';

  @override
  String get navSubAbout => 'Background and availability';

  @override
  String get navSectionContact => 'Contact';

  @override
  String get navSubContact => 'Email, phone and profiles';

  @override
  String copiedToClipboard(String value) {
    return 'Copied $value to clipboard';
  }

  @override
  String get projectDossierDecision => 'Key decision';

  @override
  String readCaseStudyFor(String project) {
    return 'Read case study for $project';
  }

  @override
  String get projectTaglineNatHealth =>
      'Insurance card checks, smart-ring readings and complaint tracking.';

  @override
  String get projectTaglineEskadenia =>
      'Mobile access to patient records and student rosters.';

  @override
  String get projectTaglineSolutions =>
      'Two apps for redeeming loyalty points and sharing short video stories.';

  @override
  String get projectTaglineFais =>
      'Mobile checkout and workout playback on unreliable connections.';

  @override
  String get projectOutcomeNatHealth =>
      'With E-Health Gate, clinics replaced paper forms with a tap of an insurance card.';

  @override
  String get projectOutcomeEskadenia =>
      'Clinical staff could scroll through long patient histories with fewer crashes.';

  @override
  String get projectOutcomeFais =>
      'Shoppers could retry payments safely. Workout audio kept playing with the screen locked.';

  @override
  String get contactTemplates => 'Email drafts';

  @override
  String get contactRoleDraft => 'Job opportunity';

  @override
  String get contactAuditDraft => 'Architecture review';

  @override
  String get contactAppDraft => 'App development';

  @override
  String get contactAdviceDraft => 'Technical advice';

  @override
  String get contactMailFailure =>
      'Couldn’t open your email app. Copy the address instead.';

  @override
  String get workImplementation => 'How I built it';

  @override
  String get projectOutcomeSolutions =>
      'Shoppers could redeem vouchers offline. Creators could resume interrupted uploads.';

  @override
  String get workSwipe => 'Swipe up for more projects';

  @override
  String workPosition(int current, int total) {
    return 'Project $current of $total';
  }

  @override
  String get contactHeaderTitle => 'Start a conversation';

  @override
  String get contactHeaderSubtitle =>
      'Hiring for a senior mobile role or planning a project? Write directly or choose an email draft to edit before sending.';

  @override
  String get skillsHeaderTitle => 'Skills';

  @override
  String get skillsHeaderSubtitle =>
      'What I work with and where I used it — organized from mobile platforms down to protocols and domains.';

  @override
  String get folioNext => 'Next';

  @override
  String get folioBackToStart => 'Back to start';

  @override
  String welcomeBack(String section) {
    return 'Welcome back — continue at $section?';
  }

  @override
  String get continueAction => 'Continue';

  @override
  String get quickProfileTitle => 'Hiring summary';

  @override
  String get quickProfileRole => 'Role';

  @override
  String get quickProfileExperience => 'Experience';

  @override
  String quickProfileYears(int years) {
    return '$years+ years in mobile engineering';
  }

  @override
  String get quickProfileStack => 'Core stack';

  @override
  String get quickProfileRecent => 'Recent roles';

  @override
  String get quickProfileEmail => 'Email';

  @override
  String get quickProfileCopy => 'Copy summary';

  @override
  String get quickProfileCopied => 'Profile summary copied';

  @override
  String get quickProfileVcard => 'vCard QR';

  @override
  String get vcardDialogTitle => 'Recruiter contact card';

  @override
  String get vcardScanHint => 'Scan with your phone camera';

  @override
  String get vcardCopyText => 'Copy contact card';

  @override
  String get vcardCopied => 'Contact card copied to clipboard';

  @override
  String get done => 'Done';

  @override
  String studyCaseStudy(String company) {
    return '$company case study';
  }

  @override
  String get studyProblem => 'The problem';

  @override
  String get studyRole => 'My role';

  @override
  String get studyArchitecture => 'System architecture';

  @override
  String get studyOutcomes => 'Outcomes';

  @override
  String get studyLessons => 'Lessons';

  @override
  String get studyMore => 'More case studies';

  @override
  String get studyDockProblem => 'Problem';

  @override
  String get studyDockProblemShort => 'Problem';

  @override
  String get studyDockRole => 'Role';

  @override
  String get studyDockArch => 'Design';

  @override
  String get studyDockOutcomes => 'Outcomes';

  @override
  String get studyDockOutcomesShort => 'Results';

  @override
  String get studyDockLessons => 'Lessons';

  @override
  String get studyBackToPortfolio => 'Back to portfolio';

  @override
  String get studyTop => 'Top';

  @override
  String get studyBackToTop => 'Back to top';

  @override
  String studyJumpTo(String chapter) {
    return 'Jump to $chapter';
  }

  @override
  String studyChapter(String chapter) {
    return 'Chapter $chapter';
  }

  @override
  String get studyCompanySources => 'Company background and sources';

  @override
  String get studyNatBackground =>
      'With NatHealth’s E-Health Gate, a doctor taps the patient’s insurance card on a tablet, orders a test or writes a prescription, then receives approval electronically.';

  @override
  String get studyEskBackground =>
      'ESKA Carenet connects hospital teams from admission to discharge, including labs, radiology and pharmacy. ESKA Universities covers student records from registration to graduation.';

  @override
  String get studySolBackground =>
      'Solutions Now builds iOS and Android apps with Flutter. One example from its catalogue is Yalla, where shoppers earn points in stores and exchange them for rewards.';

  @override
  String get studyFaisBackground =>
      'Future Advanced Internet Solutions (FuAIS) is a web and mobile development company based in Amman, Jordan.';

  @override
  String get studyMobileServices => 'Mobile development';

  @override
  String get studyCardWorkflow => 'How E-Health Gate works';

  @override
  String get studyLoyaltyExample => 'Yalla loyalty program';

  @override
  String get studyOfficialWebsite => 'Company website';

  @override
  String studyVisitWebsite(String company) {
    return 'Visit $company official website';
  }

  @override
  String get studyCompanyLinkedIn => 'Company LinkedIn';

  @override
  String studyViewOnLinkedIn(String company) {
    return 'View $company on LinkedIn';
  }

  @override
  String get studyShareButton => 'Share case study link';

  @override
  String studyLinkCopied(String url) {
    return 'Case study link copied: $url';
  }

  @override
  String get studyGlance => 'At a glance';

  @override
  String get studyChallenge => 'Challenge';

  @override
  String get studyBuilt => 'What I built';

  @override
  String get studyResult => 'Result';

  @override
  String get studySwitch => 'Switch project';

  @override
  String get studyShowDemo => 'Try demo';

  @override
  String get studyReplay => 'Replay';

  @override
  String get studyNextStep => 'Next step';

  @override
  String get studyPreviousStep => 'Previous step';

  @override
  String get studyNfcDemo => 'Smart-card claim';

  @override
  String get studyGateMode => 'E-Health Gate · NFC APDU';

  @override
  String get studyRingMode => 'NatRing · BLE Telemetry';

  @override
  String get studyNfc1 => 'NFC Tap';

  @override
  String get studyNfc1Body =>
      'The provider taps a smart card. Native Android and iOS code connects the reader to Flutter.';

  @override
  String get studyNfc2 => 'APDU Sequence';

  @override
  String get studyNfc2Body =>
      'The reader selects the card application, verifies the PIN and reads the record.';

  @override
  String get studyNfc3 => 'Sign the request';

  @override
  String get studyNfc3Body =>
      'The phone signs the token with a device key held in Android Keystore or the iOS Secure Enclave.';

  @override
  String get studyNfc4 => 'Send the claim';

  @override
  String get studyNfc4Body =>
      'The app sends the signed claim over HTTPS for the provider’s workflow.';

  @override
  String get studyRingDemo => 'NatRing signal';

  @override
  String get studyRing1 => 'Receive readings';

  @override
  String get studyRing1Body =>
      'The ring sends heart readings to the phone over Bluetooth Low Energy.';

  @override
  String get studyRing2 => 'Check each packet';

  @override
  String get studyRing2Body =>
      'TelemetryMapper checks incoming packets and converts them into readings the app can use.';

  @override
  String get studyRing3 => 'Save in batches';

  @override
  String get studyRing3Body =>
      'Every two seconds, a single writer saves an encrypted batch in SQLCipher.';

  @override
  String get studyRing4 => 'Draw the ECG';

  @override
  String get studyRing4Body =>
      'TelemetryBloc updates the live 30-second ECG while storage runs separately.';

  @override
  String get studySafetyDemo => 'Family safety';

  @override
  String get studySafety1 => 'Share a location';

  @override
  String get studySafety1Body =>
      'An Android foreground service sends GPS updates to the linked family in Firebase.';

  @override
  String get studySafety2 => 'Check the boundary';

  @override
  String get studySafety2Body =>
      'MapsActivity checks the distance between the two phones against the safety radius set by the parent.';

  @override
  String get studySafety3 => 'Notify the family';

  @override
  String get studySafety3Body =>
      'Crossing the boundary or tapping SOS triggers a notification to the linked parent.';

  @override
  String get studySafety4 => 'Check in together';

  @override
  String get studySafety4Body =>
      'The parent can respond in the family chat or start a voice or video call using WebRTC.';

  @override
  String get studyRecordDemo => 'Record lookup';

  @override
  String get studyRecord1 => 'Open a record';

  @override
  String get studyRecord1Body =>
      'A staff member opens a record. The screen asks its view model for the data.';

  @override
  String get studyRecord2 => 'Check the cache';

  @override
  String get studyRecord2Body =>
      'The repository checks memory and local SQLite storage for a saved copy.';

  @override
  String get studyRecord3 => 'Fetch missing data';

  @override
  String get studyRecord3Body =>
      'On a cache miss, the app requests the record from the API and checks the response format.';

  @override
  String get studyRecord4 => 'Show visible rows';

  @override
  String get studyRecord4Body =>
      'Flutter builds rows as they come into view. A repeat lookup can use the cached data.';

  @override
  String get studyPhotoDemo => 'Story upload';

  @override
  String get studyPhoto1 => 'Capture a photo';

  @override
  String get studyPhoto1Body =>
      'The camera sends the captured image to Flutter through a native platform channel.';

  @override
  String get studyPhoto2 => 'Prepare the image';

  @override
  String get studyPhoto2Body =>
      'A background isolate resizes and encodes the image while the camera stays responsive.';

  @override
  String get studyPhoto3 => 'Upload in parts';

  @override
  String get studyPhoto3Body =>
      'The app sends parts of the file directly to Amazon S3 using presigned URLs.';

  @override
  String get studyPhoto4 => 'Resume after a drop';

  @override
  String get studyPhoto4Body =>
      'When the connection returns, the upload resumes from the remaining parts.';

  @override
  String get studyOrderDemo => 'Checkout recovery';

  @override
  String get studyOrder1 => 'Save the order';

  @override
  String get studyOrder1Body =>
      'The app saves the order on the phone and assigns a unique key to the payment.';

  @override
  String get studyOrder2 => 'Lose the connection';

  @override
  String get studyOrder2Body =>
      'The payment goes through, but the network drops before the phone gets confirmation.';

  @override
  String get studyOrder3 => 'Retry safely';

  @override
  String get studyOrder3Body =>
      'The phone sends the same payment key again. The server recognizes the original request.';

  @override
  String get studyOrder4 => 'Confirm one payment';

  @override
  String get studyOrder4Body =>
      'The app confirms the existing order without charging the shopper a second time.';

  @override
  String get studySeeOutcomes => 'All outcomes';

  @override
  String get studyEnglishNote => '';

  @override
  String get studyPresent => 'Present';

  @override
  String get studyRoleMobileDev => 'Mobile developer';

  @override
  String get studyRoleFlutterDev => 'Flutter developer';

  @override
  String get currencyCacheSample =>
      'GitHub sample · Caching currencies in SQLite';

  @override
  String get aboutRecommendation =>
      '“his work is always on top, and he welcomes any feedback and improvement.”';

  @override
  String get aboutRecommendationSource => 'LinkedIn recommendation';

  @override
  String get studyRingIntro =>
      'I connected a Bluetooth ring to a phone so people could follow their heart activity and sleep.';

  @override
  String get studyRingResult =>
      'Users could see a live 30-second ECG and review sleep stages in the same app.';

  @override
  String get studyRingChallenge =>
      'Saving every reading separately could interrupt the live waveform.';

  @override
  String get studyRingBuilt =>
      'I separated the live display from storage and batched encrypted writes every two seconds.';

  @override
  String get studyNatRoleBrief =>
      'I designed a single reader interface for multiple smart-card types. I also worked with security officers to tie each claim to the phone that sent it.';

  @override
  String get studyRingRoleBrief =>
      'I designed how the phone receives and stores readings from NatRing. I kept the live ECG display independent of database writes.';

  @override
  String get studyNatOtherClaims => 'How E-Health Gate reads insurance cards';

  @override
  String get studyNatOtherRing => 'How NatRing records a live ECG';

  @override
  String get studyNatTicketsTitle => 'Insurer complaint tracking';

  @override
  String get studyNatTickets =>
      'In the Compliance System, insurance partners can file a complaint and follow it by ticket ID. The ticket shows when it was opened, its status and the department handling it. Partners can filter the list by status or department.';

  @override
  String get studyNatIntro =>
      'I built E-Health Gate’s mobile reader so clinical teams could verify insurance cards on Android and iOS. My other NatHealth projects include NatRing, IrisGuard and the Compliance System.';

  @override
  String get studyNatChallenge =>
      'Paper claims delayed reimbursements and increased the risk of fraud.';

  @override
  String get studyNatBuilt =>
      'I connected the same NFC reader to prescriptions, lab orders and pharmacy claims.';

  @override
  String get studyNatResult =>
      'Clinics could verify a health card instantly with a tap, even on budget phones.';

  @override
  String get studyRingOutcome =>
      'The live ECG kept moving while the phone saved encrypted readings in two-second batches.';

  @override
  String get studyNatLesson =>
      'A patient can pull the card away mid-read. Separating the reader from the claim screen let me test that interruption without a physical card.';

  @override
  String get studyRingLesson =>
      'A live chart and a database work at different speeds. Giving each its own update schedule kept the ECG responsive during writes.';

  @override
  String get studyEskLesson =>
      'Moving one module at a time let us check for regressions on ward tablets while staff kept using the app.';

  @override
  String get studySolLesson =>
      'The camera had to be ready for the next shot while the previous photo was still saving. That made background processing essential.';

  @override
  String get studyFaisLesson =>
      'A timeout tells us the phone missed a reply. The payment may already have gone through. I saved the order and reused its key on every retry.';

  @override
  String get studyRaqibLesson =>
      'Continuous GPS drained the battery. Today I’d use Android geofencing for alerts, stop listeners when tracking ends, send notifications through authenticated Cloud Functions and use native WebRTC.';

  @override
  String get studyNatOutcome1 =>
      'One card tap replaced manual entry for prescriptions, lab tests and pharmacy claims.';

  @override
  String get studyNatOutcome2 =>
      'Automated checks kept NatRing screens consistent as the team added features.';

  @override
  String get studyNatOutcome3 =>
      'Device-bound tokens let the service verify which phone sent a claim.';

  @override
  String get studyNatOutcome4 =>
      'E-Health Gate, NatRing and the Compliance System share a modular architecture.';

  @override
  String get studyEskIntro =>
      'I rebuilt Flutter screens for clinical teams reviewing lab results and university staff managing class lists.';

  @override
  String get studyEskChallenge =>
      'Large patient records slowed screens and crashed older ward tablets during long shifts.';

  @override
  String get studyEskBuilt =>
      'I split features into independent modules and cached frequently used records.';

  @override
  String get studyEskResult =>
      'Hospital teams could scroll through dense tables at 60 FPS, with fewer crashes on long shifts.';

  @override
  String get studyEskOutcome1 =>
      'Long lists stayed responsive because the app built only the rows coming into view.';

  @override
  String get studyEskOutcome2 =>
      'Staff could look up a recently viewed medicine or grade again without waiting for the network.';

  @override
  String get studyEskOutcome4 =>
      'Teams kept shipping updates to hospitals, clinics, universities and schools during the migration.';

  @override
  String get studySolIntro =>
      'I built two Flutter apps for iOS and Android, one for shoppers and one for people sharing short videos.';

  @override
  String get studySolChallenge =>
      'With both launches approaching, the camera leaked memory and distorted video on some Android phones.';

  @override
  String get studySolBuilt =>
      'I built voucher scanning, background photo uploads and shared Flutter controls.';

  @override
  String get studySolResult =>
      'Cashiers could scan and redeem a voucher in under 300 ms. Both apps launched on time.';

  @override
  String get studySolOutcome1 =>
      'Shoppers could use saved vouchers even when a store lost connectivity.';

  @override
  String get studySolOutcome2 =>
      'Both teams could ship a fix to a shared control with a single change.';

  @override
  String get studySolOutcome3 =>
      'People could swipe smoothly between stories while photos uploaded in the background.';

  @override
  String get studySolOutcome4 =>
      'After a connection dropped, the app resumed the upload from the last completed part.';

  @override
  String get studyFaisIntro =>
      'At FuAIS, I built checkout for a shopping app and workout streaming for a fitness app. Both had to handle dropped connections.';

  @override
  String get studyFaisChallenge =>
      'A lost payment confirmation could lead to a second charge. Battery saving could stop a workout.';

  @override
  String get studyFaisBuilt =>
      'I made checkout safe to retry and kept streams playing in the background.';

  @override
  String get studyFaisResult =>
      'More shoppers completed checkout and fewer needed help with failed orders.';

  @override
  String get studyFaisOutcome1 =>
      'More shoppers finished checkout and fewer abandoned their carts.';

  @override
  String get studyFaisOutcome2 =>
      'Support teams received fewer requests about failed orders.';

  @override
  String get studyFaisOutcome3 =>
      'Playback logs helped me find and fix stalls during live workouts.';

  @override
  String get skillsBrowse => 'Browse skills';

  @override
  String get archBriefMedia =>
      'I kept photo uploads in the background and workout audio playing when the screen locked.';

  @override
  String get archBriefGeoSafety =>
      'Families can share their location, make calls and send emergency alerts in RaqibJo.';

  @override
  String get archBriefPerf =>
      'I traced slow screens and crashes, then tested fixes without needing the physical devices.';

  @override
  String get archBriefClean =>
      'I separated insurance rules from the card reader so I could test claims without a physical card.';

  @override
  String get archBriefOffline =>
      'People can open saved records and rewards offline. The app syncs changes when the connection returns.';

  @override
  String get archBriefAuth =>
      'I tied sign-in to the user’s phone to protect patient data if a session token is copied.';

  @override
  String get archBriefState =>
      'I gave the live dashboard one source of data so readings stay consistent across screens.';

  @override
  String get archBriefDesign =>
      'I built shared screen templates so loading, errors and retries work the same way throughout the app.';

  @override
  String get skillsCore => 'Core skills';

  @override
  String get skillsAll => 'All skills';

  @override
  String get skillsTools => 'Tools and techniques';

  @override
  String get skillPrevious => 'Previous skill';

  @override
  String get skillNext => 'Next skill';

  @override
  String get engineeringDiagram => 'Interactive diagram';

  @override
  String get archPlainClean =>
      'I isolated card readers, BLE streams and database models behind clean repositories at NatHealth and modular feature packages at ESKADENIA Software.';

  @override
  String get archPlainOffline =>
      'Clinical rosters, loyalty vouchers and staged checkout orders persist locally in encrypted SQLite and reconcile safely with UUID idempotency keys.';

  @override
  String get archPlainNfc =>
      'Clinic staff can verify an insurance card with a tap instead of typing in patient details.';

  @override
  String get archPlainRing =>
      'The phone displays a live ECG while it saves readings from the smart ring in the background.';

  @override
  String get archPlainAuth =>
      'From hardware-bound Keystore JWTs at NatHealth to clinical scopes at ESKADENIA and family role verification in RaqibJo.';

  @override
  String get archPlainState =>
      'From strict BLoC telemetry streams at NatHealth to MVVM view models driving 60 FPS hospital rosters at ESKADENIA Software.';

  @override
  String get archPlainDesign =>
      'I enforced semantic tokens and screen templates at NatHealth alongside white-label merchant theme kits at Solutions Now IT.';

  @override
  String get archPlainMedia =>
      'Background Dart isolates encode camera photos for presigned S3 multipart uploads, while adaptive buffers keep workout audio playing under lock screens.';

  @override
  String get archPlainGeoSafety =>
      'Built for RaqibJo: a persistent Android foreground location service, map safety-radius geofencing, FCM emergency SOS alerts and WebRTC family calls.';

  @override
  String get archPlainPerf =>
      'DevTools memory and frame profiling, network latency interceptors, server-log crash triage and fake-hardware test suites across all five teams.';

  @override
  String get skillWearables => 'Bluetooth wearables';

  @override
  String get skillOffline => 'Offline sync';

  @override
  String get skillSecurity => 'Secure sign-in';

  @override
  String get skillNfc => 'NFC cards';

  @override
  String get skillFlutterBrief =>
      'I build iOS and Android apps with Flutter, from patient records to loyalty rewards.';

  @override
  String get skillAndroidBrief =>
      'I use Kotlin and Java to read smart cards and keep background tasks running on Android.';

  @override
  String get skillRingBrief =>
      'I connected a smart ring to a phone so people could follow their heart activity and sleep.';

  @override
  String get skillOfflineBrief =>
      'I keep data available when the connection drops and sync it when the phone is back online.';

  @override
  String get skillNfcBrief =>
      'I built the card reader that clinics use to verify insurance and submit claims.';

  @override
  String get skillAuthBrief =>
      'I protect patient records by linking each sign-in to the device that started it.';

  @override
  String get skillQrBrief => 'I add QR and barcode scanning to mobile apps.';

  @override
  String get skillAlgoBrief =>
      'I use algorithms and data structures to test and speed up mobile apps.';

  @override
  String get skillIosBrief =>
      'I use basic Swift to connect Flutter to native iOS features.';

  @override
  String get skillArchBrief =>
      'I separate screens from business rules so teams can test changes independently.';

  @override
  String get skillDesignBrief =>
      'I build reusable components so teams can ship consistent screens faster.';

  @override
  String get skillGitBrief => 'I review code and test changes before release.';

  @override
  String get skillSqlBrief =>
      'I work with SQL databases on the server and SQLite on the phone.';

  @override
  String get skillCryptoBrief =>
      'I use encryption to protect sensitive data stored on phones.';

  @override
  String get skillApiBrief =>
      'I connect mobile apps to business systems and handle interrupted requests.';

  @override
  String get skillFirebaseBrief =>
      'I use Firebase in mobile apps shipped to customers.';

  @override
  String get skillCdnBrief =>
      'I use CloudFront to deliver media and app files.';

  @override
  String get skillHealthBrief =>
      'I build tools for insurance claims, patient records and wearable health devices.';

  @override
  String get skillCommerceBrief =>
      'I work on shopping, inventory and business apps in Arabic and English.';

  @override
  String get skillLanguageBrief =>
      'I work with international teams in English and speak Arabic natively.';

  @override
  String get skillCatAll => 'All';

  @override
  String get skillCatDomain => 'Domain expertise';

  @override
  String get skillCatMobile => 'Mobile systems';

  @override
  String get skillCatSecurity => 'Security & protocols';

  @override
  String get skillCatArchitecture => 'Architecture & state';

  @override
  String get skillCatCloud => 'Cloud & infrastructure';

  @override
  String get skillCatLanguages => 'Languages & communication';

  @override
  String get archTopicClean => 'Clean architecture';

  @override
  String get archTopicOffline => 'Offline-first sync';

  @override
  String get archTopicNfc => 'NFC smart cards';

  @override
  String get archTopicKeystore => 'Secure sign-in';

  @override
  String get archTopicState => 'App state';

  @override
  String get archTopicTelemetry => 'Wearable devices';

  @override
  String get archTopicDesignSystem => 'Design systems';

  @override
  String get archTopicMediaIsolates => 'Isolate media & streaming';

  @override
  String get archTopicGeoSafety => 'Real-time GPS & WebRTC';

  @override
  String get archTopicPerfObservability => 'Profiling & test guardrails';

  @override
  String get uiReadCaseStudy => 'Read case study';

  @override
  String get natHealthCardTitle => 'Healthcare projects';

  @override
  String get natHealthCardProjects =>
      'E-Health Gate, NatRing, IrisGuard and insurer complaint tracking.';

  @override
  String get projectNameNatHealth => 'E-Health Gate claims';

  @override
  String get projectNameEskadenia => 'Hospital and university apps';

  @override
  String get projectNameSolutions => 'Loyalty rewards and video stories';

  @override
  String get projectNameFais => 'Checkout and fitness streaming';

  @override
  String get uiPortfolioSections => 'Sections';

  @override
  String get uiDownloadResumePdf => 'Download CV (PDF)';

  @override
  String get uiRetry => 'Retry';

  @override
  String get uiWebsite => 'Website';

  @override
  String expRoleAtCompany(String role, String company, String period) {
    return '$role at $company, $period';
  }

  @override
  String get uiArchRationale => 'Why this choice';

  @override
  String get uiKeySafeguards => 'Safeguards';

  @override
  String get cardSurname => 'Alhyari';

  @override
  String get cardGivenName => 'Abdallah';

  @override
  String get coverWorkedAtLabel => 'Worked at';

  @override
  String get heroFactPermitLabel => 'Work permit';

  @override
  String get heroFactLanguagesLabel => 'Languages';

  @override
  String get heroFactLanguagesValue =>
      'English (professional), Arabic (native)';

  @override
  String get heroFactStudyLabel => 'Studying';

  @override
  String get aboutTitle => 'About';

  @override
  String aboutExperienceValue(int years) {
    return '$years+ years in mobile';
  }

  @override
  String get projectLblProblem => 'Problem';

  @override
  String get projectLblSystem => 'System';

  @override
  String get projectLblRole => 'My role';

  @override
  String get projectProblemNatHealth =>
      'Staff retyped insurance details while patients waited.';

  @override
  String get projectSystemNatHealth =>
      'Flutter uses one card reader interface for Kotlin and Swift.';

  @override
  String get projectRoleNatHealth =>
      'I led the NFC integration for prescriptions, lab tests and claims.';

  @override
  String get projectProblemEskadenia =>
      'Long patient histories and class lists slowed older tablets.';

  @override
  String get projectSystemEskadenia =>
      'Lists load visible rows first and reuse cached records.';

  @override
  String get projectRoleEskadenia =>
      'I profiled slow screens and rebuilt one feature at a time.';

  @override
  String get projectProblemSolutions =>
      'Cashiers needed quick scans. Large uploads could freeze the camera.';

  @override
  String get projectSystemSolutions =>
      'Both apps share Flutter components. Photo uploads resume after a dropped connection.';

  @override
  String get projectRoleSolutions =>
      'I built the voucher scanner and moved photo processing off the main thread.';

  @override
  String get projectProblemFais =>
      'A dropped connection could hide a successful payment or stall a workout.';

  @override
  String get projectSystemFais =>
      'Retries reuse the original payment key. Video buffering adapts to network speed.';

  @override
  String get projectRoleFais =>
      'I made payment retries safe and kept workout audio playing with the screen locked.';

  @override
  String engTiers(int count) {
    return '$count tiers';
  }

  @override
  String get aboutStoryShort =>
      'I’ve built apps for healthcare, education and commerce since 2021. Today I connect phones to health cards and smart rings.';

  @override
  String projectCopyCaseStudyLink(String project) {
    return 'Copy link to the $project case study';
  }

  @override
  String get brandBackToTop => 'Abdallah Alhyari, back to top';

  @override
  String get archCostLabel => 'What it costs';

  @override
  String get archUsedAtLabel => 'Used at';

  @override
  String get demoPreviewEn => 'Preview the sales dashboard in English';

  @override
  String get demoPreviewAr => 'Preview the sales dashboard in Arabic';

  @override
  String get demoDashboard => 'Mizan sales dashboard';

  @override
  String get demoLiveEyebrow => 'Flutter Web demo';

  @override
  String get demoJordanErpTitle => 'Mizan ERP';

  @override
  String get demoJordanErpDesc =>
      'Switch roles to explore sales, inventory and simulated JoFotara invoicing for a distributor in Jordan.';

  @override
  String get demoLaunchLive => 'Launch live demo';

  @override
  String get demoSourceRepo => 'GitHub repository';

  @override
  String get demoSimulatedNote => 'Sample data';

  @override
  String get workLiveDemoBadge => 'LIVE';

  @override
  String get workHeaderSubtitle =>
      'Commercial case studies, live demo and capstone';

  @override
  String get studyDiscussProject => 'Discuss a similar project';

  @override
  String get engTraceRequest => 'Request';

  @override
  String get engTraceRecovery => 'Recovery';

  @override
  String get engExpandAll => 'Expand all';

  @override
  String get engCollapseAll => 'Collapse all';

  @override
  String get quickProfileSummaryTab => 'Summary';

  @override
  String get quickProfileCvTab => 'CV preview';

  @override
  String get quickProfileEducation => 'Education';

  @override
  String get quickProfileCertifications => 'Certifications';

  @override
  String get raqibEyebrow => 'Android Graduation Project';

  @override
  String get raqibUniversity => 'Al-Hussein Bin Talal University · 2021';

  @override
  String get raqibTitle => 'RaqibJo';

  @override
  String get raqibDesc =>
      'Child-safety and parental control app pairing live foreground GPS tracking, safety-radius geofence alerts, one-tap SOS pushes and family chat/video.';

  @override
  String get raqibFrameBadge => 'CAPSTONE';

  @override
  String get raqibEduAction => 'Read RaqibJo graduation case study';

  @override
  String get studyRaqibIntro =>
      'I built RaqibJo for my graduation project so families could share locations and request help in one Android app.';

  @override
  String get studyRaqibChallenge =>
      'Location updates and emergency alerts had to keep working when the phone screen was off.';

  @override
  String get studyRaqibBuilt =>
      'I combined a location service with a safety map, one-tap SOS, chat and video calls.';

  @override
  String get studyRaqibResult =>
      'Parents could see a child’s location, receive boundary alerts and respond to an SOS.';

  @override
  String get studyRaqibOutcome1 =>
      'Parents and children could sign in with separate roles and stay linked as a family.';

  @override
  String get studyRaqibOutcome2 =>
      'Parents could set a safe area on the map and get an alert when their child left it.';

  @override
  String get studyRaqibOutcome3 =>
      'Children could send an SOS with one tap. Families could follow up by chat, voice or video.';

  @override
  String get workBandClientEyebrow => '01 · Client systems';

  @override
  String get workBandIndependentEyebrow => '02 · Live prototype & capstone';

  @override
  String get projectNameNatRing => 'NatRing smart-ring companion';

  @override
  String get projectOutcomeNatRing =>
      'People could watch a 30-second ECG live and review their sleep stages.';

  @override
  String get raqibPreviewHeader => 'Safety architecture & telemetry';

  @override
  String get commandPaletteTitle => 'Quick jump';

  @override
  String get commandPaletteHint =>
      'Search sections, case studies, or actions...';

  @override
  String get commandPaletteTrigger => 'Search';

  @override
  String get commandPaletteEmpty => 'No matching items found.';

  @override
  String get commandPaletteShortcut => 'Quick jump & command palette';

  @override
  String get commandPaletteCategorySections => 'Sections';

  @override
  String get commandPaletteCategoryStudies => 'Case studies & work';

  @override
  String get commandPaletteCategoryActions => 'Actions';
}
