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
  String get keyboardHintArrows => 'Scroll up or down';

  @override
  String get keyboardHintHome => 'Home   First section';

  @override
  String get keyboardHintEnd => 'End   Last section';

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
  String get footerRightsReserved => '© 2027 Abdallah Alhyari';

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
  String get skillsHeaderTitle => 'Skills';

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
  String get studyNext => 'Read next';

  @override
  String get studyMore => 'Other case studies';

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
  String get studyChooseChapter => 'Choose a chapter';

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
      '“His work is always on top, and he welcomes any feedback and improvement.”';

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
  String get workBandClientEyebrow => 'Client systems';

  @override
  String get workBandIndependentEyebrow => 'Live prototype & capstone';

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

  @override
  String get studyNatProblem1 =>
      'Before E-Health Gate, clinic and pharmacy staff retyped insurance details from paper vouchers. A patient could be waiting while the provider checked a prescription or requested approval for a test.';

  @override
  String get studyNatProblem2 =>
      'The same card check had to work across diagnosis, lab, radiology and pharmacy screens on Android and iOS. Pulling a card away early could interrupt any of those checks.';

  @override
  String get studyRingProblem1 =>
      'NatRing had to draw a live 30-second ECG while saving readings from a Bluetooth ring. Writing each packet separately could interrupt the waveform.';

  @override
  String get studyRingProblem2 =>
      'A Bluetooth connection can drop halfway through a reading. I needed to handle reconnection and encrypted storage without blocking the live display.';

  @override
  String get studyNatArchIntro =>
      'Kotlin and Swift pass card data to Flutter through platform channels. Device keys sign each claim before it travels over HTTPS. WorkManager handles background jobs, and startup checks verify that each module loads after its dependencies.';

  @override
  String get studyNatCh1Title => 'ISO-7816 APDU protocol';

  @override
  String get studyNatCh1S1Layer => 'Hardware';

  @override
  String get studyNatCh1S1Title => 'Raw APDU & E-Health Gate workflows';

  @override
  String get studyNatCh1S1Body =>
      'I built NFCCardReader around three ISO-7816 commands. The reader selects the application, verifies the PIN and reads the data. Kotlin and Swift return the result to Flutter for prescriptions, lab tests, radiology, physiotherapy, pharmacy and claims.';

  @override
  String get studyNatCh1S2Layer => 'Security';

  @override
  String get studyNatCh1S2Title => 'Hardware-backed signing';

  @override
  String get studyNatCh1S2Body =>
      'I kept private keys in Android Keystore or the iOS Secure Enclave. Each read produces a signed token tied to the device so the service can check where it came from.';

  @override
  String get studyNatCh1S3Layer => 'Resilience';

  @override
  String get studyNatCh1S3Title => 'Recovering from a card pulled away early';

  @override
  String get studyNatCh1S3Body =>
      'If the card leaves the reader mid-command, the app times out, reconciles its state and retries the interrupted exchange.';

  @override
  String get studyRingArchIntro =>
      'NatRing sends Bluetooth readings to TelemetryBloc for the live display. A single writer saves encrypted batches every two seconds so the ECG can keep moving while the phone writes to storage.';

  @override
  String get studyNatCh2Title => 'NatRing BLE telemetry & TelemetryBloc';

  @override
  String get studyNatCh2S1Layer => 'Ingestion';

  @override
  String get studyNatCh2S1Title => 'Single-writer batched SQLCipher (ADR-0001)';

  @override
  String get studyNatCh2S1Body =>
      'VitalsIngestionService collects readings for two seconds. TelemetryMapper converts packets into measurements and a single writer commits each batch to SQLCipher. A build flag lets the team roll back the change.';

  @override
  String get studyNatCh2S2Layer => 'Biometrics';

  @override
  String get studyNatCh2S2Title =>
      'Live 30s ECG, workouts & FHIR medical export';

  @override
  String get studyNatCh2S2Body =>
      'The app checks signal quality during a 30-second ECG and handles sinus rhythm, AFib and unclassified results. It also tracks heart rate, oxygen saturation, HRV, sleep and 12 workout modes. Users can export data as PDF, CSV or FHIR.';

  @override
  String get studyNatCh2S3Layer => 'Consolidation';

  @override
  String get studyNatCh2S3Title => 'Phased telemetry unification (ADR-0004)';

  @override
  String get studyNatCh2S3Body =>
      'On-demand measurements and continuous Bluetooth updates used separate code paths. I moved them into TelemetryBloc in stages so we could test each change independently.';

  @override
  String get studyNatCh3Title => 'Background sync & architecture governance';

  @override
  String get studyNatCh3S1Layer => 'Background Sync';

  @override
  String get studyNatCh3S1Title => 'Encrypted SQLCipher & WorkManager jobs';

  @override
  String get studyNatCh3S1Body =>
      'SQLCipher encrypts local data with AES-256. WorkManager and BGTaskScheduler handle status checks, token refresh and scheduled sync. Failed jobs wait progressively longer between retries.';

  @override
  String get studyNatCh3S2Layer => 'Governance';

  @override
  String get studyNatCh3S2Title =>
      'Glass-dark UI & canonical AppScreen templates (ADR-0003)';

  @override
  String get studyNatCh3S2Body =>
      'I standardized screens on AppScreen templates and added CI checks. The dashboard uses the same components for readings, readiness and milestones. Startup checks enforce dependency order.';

  @override
  String get studyNatCh3S3Layer => 'A11y & Tests';

  @override
  String get studyNatCh3S3Title =>
      'Reduce-motion ECG bloom & fake hardware tests (ADR-0002)';

  @override
  String get studyNatCh3S3Body =>
      'I used a mock NFC channel to test interrupted reads. The ECG view respects reduced motion and limits repaints to the changing trace. AppLogger excludes personal data.';

  @override
  String get studyEskProblem1 =>
      'A clinician opening a lab result and a university administrator checking a class list faced the same delay. Long lists stuttered as they scrolled. On older ward tablets, memory use could build up until the app crashed.';

  @override
  String get studyEskProblem2 =>
      'In the existing Flutter apps, screens depended directly on database models. A change to a shared data format could break an unrelated screen. We needed to replace those dependencies while the apps stayed in use.';

  @override
  String get studyEskRole1 =>
      'I led the Flutter refactor across hospital, clinic, laboratory, radiology and pharmacy screens, as well as school, university and training centre apps.';

  @override
  String get studyEskRole2 =>
      'I used Flutter DevTools and Android Profiler to find memory growth and unnecessary redraws on ward tablets.';

  @override
  String get studyEskRole3 =>
      'I moved one feature at a time into a separate package with a view model, typed API responses and a cache. Teams could keep releasing updates during the migration.';

  @override
  String get studyEskArchIntro =>
      'Views listen to their view models through streams and ValueNotifiers. A repository handles each request, reading from the local cache or calling a REST service. A service locator lets tests swap in a fake repository without changing the screen.';

  @override
  String get studyEskCh1Title => 'Modular package extraction';

  @override
  String get studyEskCh1S1Layer => 'Audit';

  @override
  String get studyEskCh1S1Title => 'Mapping the dependencies';

  @override
  String get studyEskCh1S1Body =>
      'I mapped circular dependencies and shared state before separating clinical features such as pharmacy and radiology from administrative screens.';

  @override
  String get studyEskCh1S2Layer => 'Decoupling';

  @override
  String get studyEskCh1S2Title => 'One package per feature';

  @override
  String get studyEskCh1S2Body =>
      'Each feature became a Dart package with a small public interface. A shared package handled authentication, networking, styling and storage.';

  @override
  String get studyEskCh1S3Layer => 'Injection';

  @override
  String get studyEskCh1S3Title => 'Service locator & repositories';

  @override
  String get studyEskCh1S3Body =>
      'I put the REST client behind a repository. Tests could substitute a fake repository and run a single feature without starting the entire app.';

  @override
  String get studyEskCh2Title => 'Rendering dense screens';

  @override
  String get studyEskCh2S1Layer => 'Viewport';

  @override
  String get studyEskCh2S1Title => 'Custom slivers & lazy loading';

  @override
  String get studyEskCh2S1Body =>
      'I replaced nested lists with CustomScrollView and SliverList. A long roster, a set of lab results or a course catalogue builds rows as they enter the viewport.';

  @override
  String get studyEskCh2S2Layer => 'Cache';

  @override
  String get studyEskCh2S2Title => 'Two-level cache & duplicate queries';

  @override
  String get studyEskCh2S2Body =>
      'The app checks a small in-memory cache first, then an indexed SQLite store. Repeat lookups for doctors, medicines and grades avoid an extra network request.';

  @override
  String get studyEskCh2S3Layer => 'Raster';

  @override
  String get studyEskCh2S3Title => 'Cheaper painting & clipping';

  @override
  String get studyEskCh2S3Body =>
      'I removed unnecessary opacity and clipping layers. A RepaintBoundary keeps static headers out of the work needed for each scroll frame. Dense hospital tables maintained 60 FPS.';

  @override
  String get studyEskCh3Title => 'Error handling';

  @override
  String get studyEskCh3S1Layer => 'Network';

  @override
  String get studyEskCh3S1Title => 'Network interceptors';

  @override
  String get studyEskCh3S1Body =>
      'I added timeouts, token refresh and retries with increasing delays to handle unreliable Wi-Fi on hospital wards.';

  @override
  String get studyEskCh3S2Layer => 'Validation';

  @override
  String get studyEskCh3S2Title => 'Typed API contracts';

  @override
  String get studyEskCh3S2Body =>
      'Generated Dart models validate responses before they reach the screen. The repository can report an invalid field without the view failing during rendering.';

  @override
  String get studyEskCh3S3Layer => 'Diagnostics';

  @override
  String get studyEskCh3S3Title => 'Crash reporting & logging';

  @override
  String get studyEskCh3S3Body =>
      'Crash reports include the sequence of events leading up to a failure. That gave us a way to investigate issues that appeared only after hours of use.';

  @override
  String get studySolProblem1 =>
      'A shopper presents a voucher at the register. The cashier needs to scan it and confirm it is valid, even when store reception is poor. Different merchants also need their own branding on phones and tablets.';

  @override
  String get studySolProblem2 =>
      'The second app had a different bottleneck. Capturing a story could freeze the preview on a mid-range phone. Uploading several high-resolution photos together could exhaust memory. Both apps had to launch on schedule.';

  @override
  String get studySolRole1 =>
      'I built barcode and QR scanning for vouchers and cached rewards in encrypted storage for use when coverage dropped.';

  @override
  String get studySolRole2 =>
      'I built the camera preview and flash controls, moved compression and metadata cleanup off the main thread, and added resumable uploads to S3.';

  @override
  String get studySolRole3 =>
      'I created shared Flutter controls and typed REST models. Merchants could change their branding without rebuilding the app.';

  @override
  String get studySolArchIntro =>
      'The camera sends raw frames through a platform channel. Background isolates resize, watermark and encode images while the interface stays responsive. In the loyalty app, only the widgets that use a changed brand token need to rebuild.';

  @override
  String get studySolCh1Title =>
      'Background isolate compression & camera pipeline';

  @override
  String get studySolCh1S1Layer => 'Camera';

  @override
  String get studySolCh1S1Title => 'Hardware-accelerated camera';

  @override
  String get studySolCh1S1Body =>
      'I connected the preview to the camera controller and added tap-to-focus, exposure lock and flash controls for low-light recording.';

  @override
  String get studySolCh1S2Layer => 'Isolates';

  @override
  String get studySolCh1S2Title => 'Encoding in a background isolate';

  @override
  String get studySolCh1S2Body =>
      'A Dart isolate corrects orientation, resizes the image and encodes it as JPEG. The camera screen stays responsive while that work runs.';

  @override
  String get studySolCh1S3Layer => 'Upload';

  @override
  String get studySolCh1S3Title => 'Direct S3 multipart uploads';

  @override
  String get studySolCh1S3Body =>
      'The app uploads images directly to S3 in parts using presigned URLs. A dropped connection only interrupts the unfinished parts.';

  @override
  String get studySolCh2Title => 'Multi-tenant design system & loyalty engine';

  @override
  String get studySolCh2S1Layer => 'Tokens';

  @override
  String get studySolCh2S1Title => 'Per-tenant theme tokens';

  @override
  String get studySolCh2S1Body =>
      'The merchant configuration supplies colors, type sizes and corner radii at runtime. Only components affected by a change need to rebuild.';

  @override
  String get studySolCh2S2Layer => 'Barcode';

  @override
  String get studySolCh2S2Title => 'Barcode & QR scanning';

  @override
  String get studySolCh2S2Body =>
      'The camera reads the voucher code and checks its checksum locally. Cashiers could scan and redeem a voucher in under 300 milliseconds.';

  @override
  String get studySolCh2S3Layer => 'Cache';

  @override
  String get studySolCh2S3Title => 'Offline coupon storage';

  @override
  String get studySolCh2S3Body =>
      'The app stores earned rewards and barcode tokens in encrypted local storage so redemption can continue when a store loses coverage.';

  @override
  String get studySolCh3Title => 'Performance profiling & UI polish';

  @override
  String get studySolCh3S1Layer => 'Raster';

  @override
  String get studySolCh3S1Title => 'Social feed virtualization';

  @override
  String get studySolCh3S1Body =>
      'I limited how many images the feed keeps in memory and built story cards as they entered the viewport.';

  @override
  String get studySolCh3S2Layer => 'Animation';

  @override
  String get studySolCh3S2Title => 'Gesture feedback';

  @override
  String get studySolCh3S2Body =>
      'Short animations and haptic feedback confirm when someone redeems a voucher, likes a story or flips a reward card.';

  @override
  String get studySolCh3S3Layer => 'Governance';

  @override
  String get studySolCh3S3Title => 'Shared component library';

  @override
  String get studySolCh3S3Body =>
      'Both teams used the same buttons, inputs, sheets and notifications. We could ship a fix once and use it in both apps.';

  @override
  String get studyFaisProblem1 =>
      'At Future Advanced Internet Solutions (FuAIS), a shopper could pay successfully and lose the connection before the confirmation appeared. Retrying risked a second charge. Leaving the app could mean starting over.';

  @override
  String get studyFaisProblem2 =>
      'For someone following a workout, locking the phone could stop the audio. A sudden drop in network speed could also stall the video mid-exercise.';

  @override
  String get studyFaisRole1 =>
      'I connected Flutter and native Android checkout screens to the payment APIs. I saved each order locally and reused its payment key on retries.';

  @override
  String get studyFaisRole2 =>
      'I built WebRTC streaming features for the fitness app, adapted buffering to network speed and used an Android foreground service for playback.';

  @override
  String get studyFaisRole3 =>
      'I matched crash reports with server logs and playback timings to find failures that only appeared in production.';

  @override
  String get studyFaisArchIntro =>
      'Checkout saves each state change in local SQL so an interrupted order can resume. For playback, Flutter talks to native Android audio and video APIs over platform channels. The buffer adapts as network speed changes.';

  @override
  String get studyFaisCh1Title => 'Transactional checkout funnel & idempotency';

  @override
  String get studyFaisCh1S1Layer => 'Integrity';

  @override
  String get studyFaisCh1S1Title => 'Client-generated idempotency keys';

  @override
  String get studyFaisCh1S1Body =>
      'The app generates a UUID for each new payment. If the response times out, the retry carries the original UUID so the server can recognize the same payment.';

  @override
  String get studyFaisCh1S2Layer => 'State machine';

  @override
  String get studyFaisCh1S2Title => 'Predictable checkout navigation';

  @override
  String get studyFaisCh1S2Body =>
      'I modeled cart, delivery, payment and confirmation as separate states. While a payment is pending, navigation cannot accidentally start another payment.';

  @override
  String get studyFaisCh1S3Layer => 'Persistence';

  @override
  String get studyFaisCh1S3Title => 'Orders staged locally first';

  @override
  String get studyFaisCh1S3Body =>
      'The app saves the cart and order in SQLite before making a request. If Android stops the process, checkout can resume with the same order.';

  @override
  String get studyFaisCh2Title => 'Media streaming that keeps playing';

  @override
  String get studyFaisCh2S1Layer => 'Lifecycle';

  @override
  String get studyFaisCh2S1Title => 'Foreground service & audio focus';

  @override
  String get studyFaisCh2S1Body =>
      'I used a foreground service, playback notification and audio-focus listener to keep audio playing when someone switched apps or locked the phone.';

  @override
  String get studyFaisCh2S2Layer => 'Buffering';

  @override
  String get studyFaisCh2S2Title => 'Adaptive buffering';

  @override
  String get studyFaisCh2S2Body =>
      'The player estimates connection speed from recent transfers. It adjusts the audio and video buffers as throughput changes to avoid pauses.';

  @override
  String get studyFaisCh2S3Layer => 'Telemetry';

  @override
  String get studyFaisCh2S3Title => 'Playback quality telemetry';

  @override
  String get studyFaisCh2S3Body =>
      'I tracked playback start time, bitrate and buffer underruns. Those measurements helped isolate network bottlenecks and tune content delivery.';

  @override
  String get studyFaisCh3Title => 'Data-driven triage & resolution';

  @override
  String get studyFaisCh3S1Layer => 'Monitoring';

  @override
  String get studyFaisCh3S1Title => 'Network interceptors';

  @override
  String get studyFaisCh3S1Body =>
      'I recorded response times, payload sizes and status codes to find slow endpoints before customers reported them.';

  @override
  String get studyFaisCh3S2Layer => 'Triage';

  @override
  String get studyFaisCh3S2Title => 'Root-cause diagnosis';

  @override
  String get studyFaisCh3S2Body =>
      'I matched crash reports with server logs to find cases where the app and older services interpreted the same response differently.';

  @override
  String get studyFaisCh3S3Layer => 'Efficiency';

  @override
  String get studyFaisCh3S3Title => 'Faster JSON parsing';

  @override
  String get studyFaisCh3S3Body =>
      'I decoded catalogue fields only as the screen needed them. Large search results used less memory.';

  @override
  String get studyRaqibShareTitle => 'RaqibJo — Android Graduation Project';

  @override
  String get studyRaqibProblem1 =>
      'For my Software Engineering graduation project at Al-Hussein Bin Talal University, I built RaqibJo around a family’s response to an alert. A parent needed to check the map, see whether a child had left a safe area and start a chat or video call in the same app.';

  @override
  String get studyRaqibProblem2 =>
      'Location updates had to continue with the screen off. A foreground service with a persistent notification handled tracking, while the two devices needed to keep family membership, notification tokens, safety boundaries and messages in sync.';

  @override
  String get studyRaqibRole1 =>
      'I built the native Android app in Java, from registration and family pairing to live location sharing.';

  @override
  String get studyRaqibRole2 =>
      'I connected the foreground GPS service to Firebase and built the live map, adjustable safety radius and boundary checks in MapsActivity.';

  @override
  String get studyRaqibRole3 =>
      'I added one-tap SOS alerts, family chat and audio and video calls with PeerJS and WebRTC.';

  @override
  String get studyRaqibArchIntro =>
      'After email verification, Firestore stores each person’s role and family ID. Firebase Realtime Database keeps the map coordinates, safety radius, messaging tokens and family chat in sync.';

  @override
  String get studyRaqibCh1Title => 'Foreground GPS tracking & family pairing';

  @override
  String get studyRaqibCh1S1Layer => 'Auth & Roles';

  @override
  String get studyRaqibCh1S1Title => 'Parent-child account linking';

  @override
  String get studyRaqibCh1S1Body =>
      'Registration splits accounts into parent and child roles backed by Firebase Authentication email verification and Firestore user documents indexed by a shared family parentid.';

  @override
  String get studyRaqibCh1S2Layer => 'Location';

  @override
  String get studyRaqibCh1S2Title => 'Persistent foreground service';

  @override
  String get studyRaqibCh1S2Body =>
      'Started LocationServices on a dedicated Android NotificationChannel using FusedLocationProviderClient at high accuracy so active location updates survive background navigation.';

  @override
  String get studyRaqibCh1S3Layer => 'Realtime Sync';

  @override
  String get studyRaqibCh1S3Title => 'Scoped Realtime Database paths';

  @override
  String get studyRaqibCh1S3Body =>
      'Published live child latitude and longitude nodes under the parent family subtree so guardian devices observing that group reflect movement as updates arrive.';

  @override
  String get studyRaqibCh2Title =>
      'Google Maps perimeter & safety-radius alerts';

  @override
  String get studyRaqibCh2S1Layer => 'Visualization';

  @override
  String get studyRaqibCh2S1Title => 'Hybrid map & safety circle overlay';

  @override
  String get studyRaqibCh2S1Body =>
      'Configured Google Maps with hybrid satellite imagery, per-member markers, and a red translucent Circle overlay dynamically sized from the parent\'s chosen kilometer perimeter.';

  @override
  String get studyRaqibCh2S2Layer => 'Controls';

  @override
  String get studyRaqibCh2S2Title => 'Role-gated perimeter configuration';

  @override
  String get studyRaqibCh2S2Body =>
      'Restricted the perimeter radius selector in the UI to parent accounts and synchronized the chosen radius node across Firebase Realtime Database.';

  @override
  String get studyRaqibCh2S3Layer => 'Detection';

  @override
  String get studyRaqibCh2S3Title => 'Great-circle distance checks';

  @override
  String get studyRaqibCh2S3Body =>
      'Evaluated surface distance in meters between parent and child coordinates against the active perimeter radius and dispatched high-priority notifications whenever a boundary breach occurred.';

  @override
  String get studyRaqibCh3Title =>
      'One-tap SOS alerts, family chat & WebRTC calls';

  @override
  String get studyRaqibCh3S1Layer => 'SOS Trigger';

  @override
  String get studyRaqibCh3S1Title => 'Instant family push fan-out';

  @override
  String get studyRaqibCh3S1Body =>
      'Help_Press resolves registered family FCM tokens under the parent node (excluding the sender) and dispatches high-priority Firebase Cloud Messaging alerts displayed immediately on guardian lock screens.';

  @override
  String get studyRaqibCh3S2Layer => 'Messaging';

  @override
  String get studyRaqibCh3S2Title => 'Family chat room & photo sharing';

  @override
  String get studyRaqibCh3S2Body =>
      'Implemented group messaging inside ChatRoom using Firebase Realtime Database listeners, custom list adapters, Camera/Storage FileProvider image capture, and Firebase Storage uploads.';

  @override
  String get studyRaqibCh3S3Layer => 'Audio / Video';

  @override
  String get studyRaqibCh3S3Title => 'PeerJS WebRTC calling bridge';

  @override
  String get studyRaqibCh3S3Body =>
      'Built a WebView JavascriptInterface bridge running PeerJS local and remote video streams with native microphone and camera mute toggles.';

  @override
  String get skillTierPrimary => 'Primary craft';

  @override
  String get skillTierProduction => 'Daily production';

  @override
  String get skillTierFoundations => 'Cross-stack foundations';

  @override
  String get skillsProvenInLabel => 'Verified in production';

  @override
  String get skillsViewBlueprint => 'Architecture blueprint';

  @override
  String skillsViewBlueprintSemantics(String topic) {
    return 'Open engineering blueprint for $topic';
  }

  @override
  String get skillsContractLabel => 'Production pattern';

  @override
  String get skillDetailFlutter =>
      'Production Flutter and Dart across healthcare, wearable telemetry, e-learning, commerce and media apps: BLoC/Cubit state boundaries, GoRouter StatefulShellRoute navigation, custom painters (ECG & sleep hypnograms), platform channels, CI-enforced screen templates, and DevTools profiling.';

  @override
  String get skillDetailBle =>
      'Continuous BLE smart-ring discovery, pairing, connection-gate recovery, and real-time biometric streaming: live 30s ECG waveform capture & rhythm classification, TripleHealthRing readiness, stepped sleep hypnograms, 12-mode HR-zone/GPS workouts, and 2s single-writer batched SQLCipher ingestion.';

  @override
  String get skillDetailAndroid =>
      'Native Android in Kotlin and Java: NFC and smart-card access, background services with WorkManager, and the platform code that Flutter calls through channels.';

  @override
  String get skillDetailQr =>
      'QR and 1D/2D barcode scanning and generation inside mobile workflows.';

  @override
  String get skillDetailAlgo =>
      'Algorithms and data structures, applied to testing and optimising mobile code.';

  @override
  String get skillDetailIos =>
      'Swift basics and iOS platform channels for bridging Flutter to native iOS.';

  @override
  String get skillDetailArch =>
      'MVVM and Clean Architecture with explicit BLoC-vs-Cubit policies, ordered modular dependency-injection graphs, written ADRs, and CI-enforced canonical screen templates that keep multi-app suites maintainable and testable.';

  @override
  String get skillDetailOffline =>
      'Encrypted SQLCipher local persistence and background synchronization: single-writer 2s-batched wearable ingestion (ADR-0001) eliminating write races under high-frequency BLE streams, paired with WorkManager background jobs and exponential-backoff retries.';

  @override
  String get skillDetailDesign =>
      '3-tier semantic token systems (ThemeExtension), canonical AppScreen templates with 4-state matrices (ADR-0003), WCAG AA / RTL / reduce-motion discipline, and automated CI guardrail tests blocking raw scaffolds or un-tokenized styles.';

  @override
  String get skillDetailGit =>
      'Git, GitHub and Bitbucket workflows with code review and testing before release.';

  @override
  String get skillDetailSql =>
      'MySQL and SQL Server on the backend side of integrations, and SQLite for local storage in offline-first apps.';

  @override
  String get skillDetailNfc =>
      'NFC integration and smart-card reading over ISO 7816 APDUs. Designed the NFCCardReader interface so multiple smart-card technologies sit behind one contract across clinical provider workflows.';

  @override
  String get skillDetailAuth =>
      'Token lifecycle: two-step JWT issuance, secure token storage and GUID-based device binding for sensitive patient data.';

  @override
  String get skillDetailCrypto =>
      'RSA, AES and PBKDF2 with careful key handling, alongside hardware-bound token storage for sensitive data.';

  @override
  String get skillDetailApi =>
      'RESTful and SOAP service integration: typed data layers, request interceptors, retry policies and consistent error handling for enterprise backends.';

  @override
  String get skillDetailFirebase => 'Firebase in production mobile apps.';

  @override
  String get skillDetailCdn =>
      'AWS CloudFront for delivering app assets and media.';

  @override
  String get skillDetailHealth =>
      'Healthcare, wearable biometrics, and government smart-ID systems: ISO-7816 NFC smart-card claims, clinical provider modules (diagnosis, lab, radiology, pharmacy), continuous smart-ring ECG & vitals monitoring, and PDF/CSV/FHIR medical export.';

  @override
  String get skillDetailCommerce =>
      'Commerce, ERP and e-learning: bilingual Arabic/English ERP workflows (sales, inventory & vans, cheques, accounting, JoFotara e-invoicing), m-commerce checkout, and virtual-lab e-learning apps.';

  @override
  String get skillDetailLanguage =>
      'Professional English and native Arabic, working inside international teams.';

  @override
  String get skillScopeCommerce => 'Enterprise and commerce apps';

  @override
  String get skillScopeFoundations => 'Algorithms and mobile optimization';

  @override
  String get skillScopeCrossPlatform => 'Cross-platform work';

  @override
  String get skillScopeBackends => 'Enterprise backends & SQLite';

  @override
  String get skillScopeFirebase => 'Production apps';

  @override
  String get skillScopeCdn => 'Media and asset delivery';

  @override
  String get skillScopeInternational => 'International teams';

  @override
  String engTraceLayersSemantics(int count) {
    return 'Trace layers L1 to L$count';
  }

  @override
  String engTraceRecoverySemantics(int count) {
    return 'Trace recovery L$count to L1';
  }
}
