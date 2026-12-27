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
  String get contactHeroEyebrow => 'Email';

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
  String emailCopied(Object email) {
    return 'Copied $email';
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
  String get introSummary =>
      'I build secure apps for NFC smart cards and BLE wearables.';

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
  String get contactPdfSize => 'PDF, 238 KB';

  @override
  String get footerRightsReserved => '© 2026 Abdallah Alhyari';

  @override
  String get contactPhone => 'Phone';

  @override
  String get contactCall => 'Call';

  @override
  String get contactDownload => 'Download';

  @override
  String get contactWhatsapp => 'WhatsApp';

  @override
  String get cardFactAvailableValue => 'Remote and contract work, now';

  @override
  String get cardFactBasedValue => 'Amman, Jordan; Brno from February 2027';

  @override
  String get cardFactStudyValue =>
      'M.Sc. Open Informatics, Mendel University, from February 2027';

  @override
  String get cardFactPermitValue =>
      'Not needed in Czechia while studying full-time';

  @override
  String get contactHiringValue => 'Role, experience and stack on one page';

  @override
  String get contactView => 'View';

  @override
  String get contactVcard => 'Contact card';

  @override
  String get contactVcardValue => 'Scan to save my details';

  @override
  String get contactShowQr => 'Show QR';

  @override
  String get contactViewProfile => 'View profile';

  @override
  String contactMessageWhatsapp(String number) {
    return 'Message $number on WhatsApp';
  }

  @override
  String contactCallNumber(String number) {
    return 'Call $number';
  }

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
  String get skillsSearchHint => 'Search skills, tools, or architectures...';

  @override
  String skillsCountAll(int count) {
    return '$count skills';
  }

  @override
  String skillsCountFiltered(int filtered, int total) {
    return '$filtered of $total skills';
  }

  @override
  String get skillsClearSearch => 'Clear search';

  @override
  String get sectionSubtitleWork =>
      'Four employers, four systems. Each case shows the problem, how it was built, and what changed.';

  @override
  String get sectionSubtitleExperience =>
      'Four roles since 2021, from shipping features to owning the native and security layer.';

  @override
  String get projectDossierDecision => 'Key decision';

  @override
  String readCaseStudyFor(String project) {
    return 'Read case study for $project';
  }

  @override
  String get projectTaglineNatHealth =>
      'Mission-critical healthcare suite: NatRing BLE smart-ring biometric telemetry (TelemetryBloc), E-Health Gate NFC smart-card claims, and regulatory compliance.';

  @override
  String get projectTaglineEskadenia =>
      'High-performance enterprise mobile applications for hospital information systems and education platforms.';

  @override
  String get projectTaglineSolutions =>
      'A loyalty rewards platform and an ephemeral video and stories experience, built for consumer scale.';

  @override
  String get projectTaglineFais =>
      'High-throughput commerce checkouts and continuous media-streaming applications.';

  @override
  String get projectOutcomeNatHealth =>
      'Replaced paper claim submissions with instant contactless smart-card validation.';

  @override
  String get projectOutcomeEskadenia =>
      'Smooth rendering and stronger stability across dense hospital and university workflows.';

  @override
  String get projectOutcomeFais => 'More shoppers completed checkout.';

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
      'Launched both the loyalty and video apps on schedule.';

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
  String get sectionSubtitleEngineering =>
      'The architectures behind my mobile suites: layers, offline sync, NFC and token security.';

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
  String get studySeeOutcomes => 'See all outcomes';

  @override
  String get studyEnglishNote => '';

  @override
  String studyOutcomeSemantics(String headline, String body) {
    return 'Key outcome metric: $headline. $body';
  }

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
  String get claimDemoTitle => 'Offline claim demo';

  @override
  String get claimOnline => 'Connected';

  @override
  String get claimOffline => 'Offline';

  @override
  String get claimReady => 'Sample claim ready';

  @override
  String get claimDisconnected => 'The clinic lost its connection.';

  @override
  String get claimQueued => 'Saved on the phone. Waiting to sync.';

  @override
  String get claimSynced => 'Claim synced. Queue empty.';

  @override
  String get claimDrop => 'Simulate outage';

  @override
  String get claimSubmit => 'Submit claim';

  @override
  String get claimRestore => 'Reconnect';

  @override
  String get claimReset => 'Try again';

  @override
  String get crashHeading => '35% lower crash rate';

  @override
  String get crashBasis =>
      'Relative crash rate during clinical shifts. Baseline = 100.';

  @override
  String get crashBefore => 'Before';

  @override
  String get crashAfter => 'After';

  @override
  String get aboutRecommendation =>
      '“his work is always on top, and he welcomes any feedback and improvement.”';

  @override
  String get aboutRecommendationSource => 'LinkedIn recommendation';

  @override
  String get studyRingIntro =>
      'NatRing connects a smart ring to a phone so people can follow live heart readings and review their sleep.';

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
  String get studyRingSystem =>
      'TelemetryBloc handles the BLE stream. A single writer saves readings to SQLCipher.';

  @override
  String get studyNatIntro =>
      'Three apps for Jordan’s largest health insurance administrator handle NFC claims, smart-ring readings and compliance.';

  @override
  String get studyNatChallenge =>
      'Paper claims delayed reimbursements and increased the risk of fraud.';

  @override
  String get studyNatBuilt =>
      'I built NFC card verification for E-Health Gate and live ECG streaming for NatRing.';

  @override
  String get studyNatResult =>
      'Clinics could verify a health card instantly with a tap, even on budget phones.';

  @override
  String get studyNatOutcome1 =>
      'Instant contactless smart-card verification from flagship to budget handsets.';

  @override
  String get studyNatOutcome2 =>
      'Unified NatRing feature screens onto CI-enforced AppScreen templates.';

  @override
  String get studyNatOutcome3 =>
      'Protected clinical and biometric flows under a hardware-bound JWT lifecycle.';

  @override
  String get studyNatOutcome4 =>
      'Coordinated healthcare clients shipped on one shared modular architecture.';

  @override
  String get studyEskIntro =>
      'I rebuilt hospital and university apps module by module, keeping production platforms running throughout the rollout.';

  @override
  String get studyEskChallenge =>
      'Large patient records slowed screens and crashed older ward tablets during long shifts.';

  @override
  String get studyEskBuilt =>
      'I split features into independent modules and cached frequently used records.';

  @override
  String get studyEskResult =>
      'Staff could scroll smoothly through patient records, with fewer crashes on long shifts.';

  @override
  String get studyEskOutcome1 =>
      'Smooth frame pacing on dense hospital data tables and medical charts.';

  @override
  String get studyEskOutcome2 =>
      'Higher client-side stability across multi-hour clinical shifts.';

  @override
  String get studyEskOutcome4 =>
      'Enterprise platforms deployed across HIS, Clinic, University, and School workflows.';

  @override
  String get studySolIntro =>
      'I built two apps for iOS and Android, one for redeeming rewards and one for sharing short video stories.';

  @override
  String get studySolChallenge =>
      'With both launches approaching, the camera leaked memory and distorted video on some Android phones.';

  @override
  String get studySolBuilt =>
      'I built a hardware-accelerated video pipeline and a shared Flutter component library.';

  @override
  String get studySolResult =>
      'Both apps launched on time. Stories played smoothly and shared components sped up later releases.';

  @override
  String get studySolOutcome1 =>
      'Strong user reception across both iOS App Store and Google Play.';

  @override
  String get studySolOutcome2 =>
      'Faster subsequent feature delivery through the shared component library.';

  @override
  String get studySolOutcome3 =>
      'Smooth horizontal story carousel navigation without frame stutter.';

  @override
  String get studySolOutcome4 =>
      'Production consumer applications launched together on schedule.';

  @override
  String get studyFaisIntro =>
      'I built checkout for a shopping app and streaming for a fitness app.';

  @override
  String get studyFaisChallenge =>
      'Weak connections led to duplicate charges. Battery saving modes interrupted playback.';

  @override
  String get studyFaisBuilt =>
      'I made checkout safe to retry and kept streams playing in the background.';

  @override
  String get studyFaisResult =>
      'More shoppers completed checkout and fewer needed help with failed orders.';

  @override
  String get studyFaisOutcome1 =>
      'Higher checkout completion and fewer abandoned carts.';

  @override
  String get studyFaisOutcome2 => 'Fewer support tickets for failed orders.';

  @override
  String get studyFaisOutcome3 =>
      'Live issues traced and fixed from production data.';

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
  String get archTopicNfc => 'NFC smart cards (ISO 7816)';

  @override
  String get archTopicKeystore => 'Keystore and token lifecycle';

  @override
  String get archTopicState => 'State management (BLoC)';

  @override
  String get archTopicTelemetry => 'BLE telemetry & ECG';

  @override
  String get archTopicDesignSystem => 'Design system & guardrails';

  @override
  String get uiReadCaseStudy => 'Read case study';

  @override
  String get projectNameNatHealth => 'NFC claims and wearables';

  @override
  String get projectNameEskadenia => 'Hospital and university apps';

  @override
  String get projectNameSolutions => 'Loyalty and video stories';

  @override
  String get projectNameFais => 'Checkout and streaming';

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
  String get cardFieldSurname => 'Surname';

  @override
  String get cardFieldGiven => 'Given name';

  @override
  String get cardFieldRole => 'Role';

  @override
  String get cardRole => 'Senior mobile engineer';

  @override
  String get cardBase => 'Amman; Brno from February 2027';

  @override
  String get coverWorkedAtLabel => 'Worked at';

  @override
  String get coverWorkedAtValue => 'NatHealth, ESKADENIA, Solutions Now, FAIS';

  @override
  String get projectFigureValueNatHealth => '400,000+';

  @override
  String get projectFigureLabelNatHealth =>
      'beneficiaries across three countries';

  @override
  String get projectFigureValueEskadenia => '35%';

  @override
  String get projectFigureLabelEskadenia => 'fewer crashes';

  @override
  String get projectFigureValueSolutions => '4.7+';

  @override
  String get projectFigureLabelSolutions =>
      'average rating across both app stores';

  @override
  String get heroFactAvailableLabel => 'Available';

  @override
  String get heroFactPermitLabel => 'Work permit';

  @override
  String get heroFactBasedLabel => 'Based in';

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
  String get aboutHeaderSubtitle =>
      'Who I am, where I\'m headed, and how to reach me.';

  @override
  String get aboutExperienceLabel => 'Experience';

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
      'Paper forms and manual verification slowed claims processing and invited fraud.';

  @override
  String get projectSystemNatHealth =>
      'Kotlin ISO-7816 NFC & JWT for E-Health Gate; NatRing BLE + TelemetryBloc with 2s-batched SQLCipher and WorkManager sync.';

  @override
  String get projectRoleNatHealth =>
      'Led mobile architecture across E-Health Gate (NFC/JWT) and NatRing (BLE/BLoC telemetry).';

  @override
  String get projectProblemEskadenia =>
      'Legacy hospital and university apps dropped frames, tangled state together and used too much memory.';

  @override
  String get projectSystemEskadenia =>
      'Decoupled MVVM feature packages, typed REST layers and cached repositories.';

  @override
  String get projectRoleEskadenia =>
      'Led the architectural refactor, profiling and package extraction.';

  @override
  String get projectProblemSolutions =>
      'Two high-volume consumer apps, a loyalty engine and real-time stories, had to ship on tight timelines.';

  @override
  String get projectSystemSolutions =>
      'A shared Flutter component library, hardware-accelerated camera and video pipelines, dynamic REST models.';

  @override
  String get projectRoleSolutions =>
      'Set the mobile design standards, built the camera pipelines and backend integration.';

  @override
  String get projectProblemFais =>
      'Multi-step checkout and continuous media streaming had to run without memory leaks or state races.';

  @override
  String get projectSystemFais =>
      'End-to-end checkout API integration with idempotency keys, and live issue diagnosis from telemetry.';

  @override
  String get projectRoleFais =>
      'Coordinated backend and frontend integration and resolved production issues.';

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
  String get workPrevProject => 'Previous project';

  @override
  String get workNextProject => 'Next project';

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
  String get skillProvenInLabel => 'Proven in';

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
      'End-to-end parent and child role pairing persisted across Firebase Authentication, Cloud Firestore and Firebase Realtime Database.';

  @override
  String get studyRaqibOutcome2 =>
      'Continuous foreground GPS updates rendered on Google Maps with configurable safety-radius overlays and automated boundary alerts.';

  @override
  String get studyRaqibOutcome3 =>
      'Direct one-tap SOS alerts, group chat rooms with photo sharing and PeerJS WebRTC audio/video calling built in native Android Java.';

  @override
  String get workBandClientEyebrow => '01 · Client systems';

  @override
  String get workBandIndependentEyebrow => '02 · Live prototype & capstone';

  @override
  String get workSwitchHealthGate => 'Show E-Health Gate NFC preview';

  @override
  String get workSwitchNatRing => 'Show NatRing wearable preview';

  @override
  String get projectNameNatRing => 'NatRing smart-ring companion';

  @override
  String get projectOutcomeNatRing =>
      'Users could follow continuous ECG waveforms and review sleep stages from their smart ring.';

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
