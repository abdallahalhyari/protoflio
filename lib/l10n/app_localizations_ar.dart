// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navWork => 'الأعمال';

  @override
  String get navEngineering => 'الهندسة';

  @override
  String get navExperience => 'الخبرات';

  @override
  String get navStack => 'المهارات';

  @override
  String get navAbout => 'نبذة';

  @override
  String get navContact => 'تواصل';

  @override
  String get coverBrno => 'في برنو حضورياً بدءاً من فبراير 2027';

  @override
  String get roleDetails => 'تفاصيل الدور';

  @override
  String get engineeringDetails => 'التفاصيل التقنية';

  @override
  String get contactMore => 'طرق تواصل أخرى';

  @override
  String get roleNatHealth =>
      'قدت دمج بطاقات NFC (E-Health Gate) وقياس NatRing عبر BLE.';

  @override
  String get roleEskadenia =>
      'أعدت هيكلة تطبيقات المستشفيات والجامعات إلى حزم MVVM معيارية.';

  @override
  String get roleSolutions =>
      'طوّرت نظام تصميم مشترك في Flutter ومسارات قصص فيديو مسرّعة بالعتاد.';

  @override
  String get roleFais => 'حسّنت معدل إتمام الشراء وعالجت مشاكل البث.';

  @override
  String get navResume => 'السيرة الذاتية';

  @override
  String get introLocation => 'عمّان، الأردن؛ برنو اعتباراً من فبراير 2027';

  @override
  String get sectionEducation => 'التعليم';

  @override
  String get sectionCertifications => 'الشهادات';

  @override
  String get contactHeroEyebrow => 'البريد الإلكتروني';

  @override
  String get contactReplyWindow => 'الرد خلال 24 ساعة، بالإنجليزية أو العربية';

  @override
  String get contactSendEmailBtn => 'أرسل بريدًا';

  @override
  String get contactCopyAddressBtn => 'نسخ العنوان';

  @override
  String get contactCopied => 'تم النسخ';

  @override
  String get contactCopyFailed =>
      'تعذّر النسخ. حدّد عنوان البريد الإلكتروني وانسخه يدوياً.';

  @override
  String get skillsEmptyTitle => 'لا توجد مهارات في هذه الفئة بعد';

  @override
  String skillsNoMatch(String query) {
    return 'لا توجد مهارات تطابق «$query»';
  }

  @override
  String get skillsNoMatchHint =>
      'ابحث باسم أداة أو موضوع، مثل Kotlin أو المزامنة دون اتصال.';

  @override
  String get skillsEmptyShowAll => 'عرض الكل';

  @override
  String get keyboardHintTitle => 'اختصارات لوحة المفاتيح';

  @override
  String get keyboardHintDigits => '1–7   الانتقال إلى قسم';

  @override
  String get keyboardHintArrows => 'الصفحة السابقة أو التالية';

  @override
  String get keyboardHintHome => 'الصفحة الأولى';

  @override
  String get keyboardHintEnd => 'الصفحة الأخيرة';

  @override
  String get closeTooltip => 'إغلاق';

  @override
  String get shortcutJumpPrimary => 'الانتقال إلى الأعمال / الخبرة / الهندسة';

  @override
  String get shortcutJumpSecondary => 'الانتقال إلى المهارات / نبذة / التواصل';

  @override
  String get shortcutToggleTheme => 'تبديل نمط السمة';

  @override
  String get shortcutToggleAudio => 'كتم / إلغاء كتم الصوت';

  @override
  String get shortcutViewCv => 'عرض السيرة الذاتية';

  @override
  String get showHelpShortcut => 'عرض هذه المساعدة';

  @override
  String get changeLanguage => 'تغيير اللغة';

  @override
  String changeLanguageCurrent(String code) {
    return 'تغيير اللغة. الحالية: $code';
  }

  @override
  String get switchToLightMode => 'التبديل إلى الوضع الفاتح';

  @override
  String get switchToDarkMode => 'التبديل إلى الوضع الداكن';

  @override
  String get muteSoundEffects => 'كتم المؤثرات الصوتية';

  @override
  String get enableSoundEffects => 'تشغيل المؤثرات الصوتية';

  @override
  String get soundEffectsOnTooltip => 'المؤثرات الصوتية: تعمل (انقر للكتم)';

  @override
  String get soundEffectsMutedTooltip =>
      'المؤثرات الصوتية: مكتومة (انقر للتشغيل)';

  @override
  String get openNavigationMenu => 'فتح قائمة التنقل';

  @override
  String get menuLabel => 'القائمة';

  @override
  String get sectionNavigationLabel => 'التنقل بين الأقسام';

  @override
  String get downloadResumePdf => 'تحميل السيرة الذاتية بصيغة PDF';

  @override
  String get previousSection => 'القسم السابق';

  @override
  String get nextSection => 'القسم التالي';

  @override
  String get scrollToTop => 'التمرير إلى الأعلى';

  @override
  String resumeOpenError(Object publicUrl) {
    return 'تعذر فتح السيرة الذاتية — قم بزيارة $publicUrl';
  }

  @override
  String projectOpenError(Object url) {
    return 'تعذر فتح $url';
  }

  @override
  String emailCopied(Object email) {
    return 'تم النسخ: $email';
  }

  @override
  String get viewMyWork => 'عرض المشاريع';

  @override
  String get downloadResume => 'تحميل السيرة الذاتية';

  @override
  String get introDownloadResume => 'تحميل السيرة الذاتية';

  @override
  String get introSeniorEngineer => 'مهندس تطبيقات جوال أول';

  @override
  String get introSummary =>
      'أبني أنظمة هواتف آمنة لبطاقات NFC الذكية وأجهزة BLE القابلة للارتداء.';

  @override
  String get introAvailability => 'في عمّان. متاح الآن للعمل عن بُعد وبعقود.';

  @override
  String get introEmailMe => 'تواصل معي';

  @override
  String get introRoleLine => 'مهندس أول لتطبيقات Flutter وAndroid';

  @override
  String get introWorkEligibility => 'الانتقال إلى برنو في فبراير 2027';

  @override
  String get introAvailableContracts => 'متاح للعقود';

  @override
  String get contactPdfSize => 'PDF، ‏227 ك.ب';

  @override
  String get footerRightsReserved => '© 2026 عبدالله الحياري';

  @override
  String get contactPhone => 'هاتف';

  @override
  String get contactCall => 'اتصال';

  @override
  String get contactDownload => 'تنزيل';

  @override
  String get contactWhatsapp => 'واتساب';

  @override
  String get cardFactAvailableValue => 'عمل عن بُعد وبالعقود، الآن';

  @override
  String get cardFactBasedValue =>
      'عمّان، الأردن؛ برنو اعتباراً من فبراير 2027';

  @override
  String get cardFactStudyValue =>
      'ماجستير المعلوماتية المفتوحة، جامعة مندل، اعتباراً من فبراير 2027';

  @override
  String get cardFactPermitValue =>
      'غير مطلوب في التشيك أثناء الدراسة بدوام كامل';

  @override
  String get contactHiringValue => 'الدور والخبرة والتقنيات في صفحة واحدة';

  @override
  String get contactView => 'عرض';

  @override
  String get contactVcard => 'بطاقة الاتصال';

  @override
  String get contactVcardValue => 'امسحه لحفظ بياناتي';

  @override
  String get contactShowQr => 'عرض الرمز';

  @override
  String get contactViewProfile => 'عرض الملف';

  @override
  String contactMessageWhatsapp(String number) {
    return 'مراسلة $number عبر واتساب';
  }

  @override
  String contactCallNumber(String number) {
    return 'اتصال بـ $number';
  }

  @override
  String get contactLinkedin => 'لينكد إن';

  @override
  String get contactGithub => 'جيت هاب';

  @override
  String get semanticPortrait => 'صورة شخصية لعبدالله الحياري';

  @override
  String get semanticTitle => 'عبدالله الحياري، مهندس تطبيقات هواتف أول';

  @override
  String get introTechStack =>
      'Flutter، Android (Kotlin)، iOS، البنية النظيفة، BLoC وGoRouter، العمل دون اتصال مع SQLCipher، بطاقات NFC APDU، قياس BLE وECG الحيوي، أمان JWT، وحماية نظام التصميم في CI';

  @override
  String get introBasedIn => 'الموقع';

  @override
  String get introStatus => 'الحالة';

  @override
  String get introOpenForRoles => 'متاح لأدوار هندسية قيادية';

  @override
  String get navSectionCover => 'الغلاف';

  @override
  String get navSubCover => 'مهندس تطبيقات فلاتر وأندرويد أول';

  @override
  String get navSectionExperience => 'الخبرات';

  @override
  String get navSubExperience => 'خمس سنوات من تطوير تطبيقات المؤسسات';

  @override
  String get navSectionWork => 'الأعمال';

  @override
  String get navSubWork => 'دراسات حالة من تطبيقات في بيئة الإنتاج';

  @override
  String get navSectionStack => 'المهارات';

  @override
  String get navSubStack => 'الأدوات والتخصصات';

  @override
  String get navSectionEngineering => 'الهندسة';

  @override
  String get navSubEngineering => 'كيف بُنيت التطبيقات';

  @override
  String get navSectionAbout => 'نبذة';

  @override
  String get navSubAbout => 'الخلفية والتوفر';

  @override
  String get navSectionContact => 'تواصل';

  @override
  String get navSubContact => 'البريد والهاتف والحسابات';

  @override
  String copiedToClipboard(String value) {
    return 'تم نسخ $value إلى الحافظة';
  }

  @override
  String get skillsSearchHint => 'ابحث في المهارات والتقنيات وهندسة الأنظمة...';

  @override
  String skillsCountAll(int count) {
    return '$count مهارة';
  }

  @override
  String skillsCountFiltered(int filtered, int total) {
    return '$filtered من أصل $total مهارة';
  }

  @override
  String get skillsClearSearch => 'مسح البحث';

  @override
  String get sectionSubtitleWork =>
      'أربع جهات عمل وأربعة أنظمة. تعرض كل حالة المشكلة وكيف بُني الحل وما الذي تغيّر.';

  @override
  String get sectionSubtitleExperience =>
      'أربعة أدوار منذ 2021، من إنجاز الميزات إلى تولّي الطبقة الأصلية وطبقة الأمان.';

  @override
  String get projectDossierDecision => 'القرار الهندسي';

  @override
  String readCaseStudyFor(String project) {
    return 'اقرأ دراسة حالة: $project';
  }

  @override
  String get projectTaglineNatHealth =>
      'منظومة صحية حيوية: قياس حيوي عبر الخاتم الذكي BLE (تطبيق Ring)، ومطالبات البطاقات الذكية NFC (E-Health Gate)، والامتثال التنظيمي.';

  @override
  String get projectTaglineEskadenia =>
      'تطبيقات مؤسسية عالية الأداء لأنظمة معلومات المستشفيات ومنصات التعليم.';

  @override
  String get projectTaglineSolutions =>
      'منصة لمكافآت الولاء وتجربة لمقاطع الفيديو والقصص المؤقتة، مصممتان للتوسع.';

  @override
  String get projectTaglineFais =>
      'تجارب دفع تجارية عالية السعة وتطبيقات بث وسائط متواصل.';

  @override
  String get projectOutcomeNatHealth =>
      'استبدال المطالبات الورقية بالتحقق الفوري واللاتلامسي عبر البطاقات الذكية.';

  @override
  String get projectOutcomeEskadenia =>
      'الحفاظ على 60 إطارًا في الثانية ضمن سير عمل المستشفيات والجامعات كثيف البيانات.';

  @override
  String get projectOutcomeFais => 'أكمل عدد أكبر من المتسوقين الشراء.';

  @override
  String get contactTemplates => 'مسودات البريد';

  @override
  String get contactRoleDraft => 'فرصة عمل';

  @override
  String get contactAuditDraft => 'مراجعة معمارية التطبيق';

  @override
  String get contactAppDraft => 'تطوير تطبيق';

  @override
  String get contactAdviceDraft => 'استشارة تقنية';

  @override
  String get contactMailFailure => 'تعذّر فتح تطبيق البريد. يمكنك نسخ العنوان.';

  @override
  String get workImplementation => 'كيف نفّذت المشروع';

  @override
  String get projectOutcomeSolutions =>
      'أطلقت تطبيقي الولاء والفيديو في الموعد المحدد.';

  @override
  String get workSwipe => 'اسحب للأعلى لمزيد من المشاريع';

  @override
  String workPosition(int current, int total) {
    return 'المشروع $current من $total';
  }

  @override
  String get contactHeaderTitle => 'تواصل معي';

  @override
  String get contactHeaderSubtitle =>
      'هل تبحث عن مهندس تطبيقات أول أو تخطط لمشروع؟ راسلني مباشرة أو اختر مسودة لتعديلها قبل الإرسال.';

  @override
  String get skillsHeaderTitle => 'المهارات';

  @override
  String get skillsHeaderSubtitle =>
      'ما أعمل به وأين استخدمته — مرتّب من منصات الهواتف إلى البروتوكولات والمجالات.';

  @override
  String get sectionSubtitleEngineering =>
      'البُنى المعمارية خلف تطبيقاتي: الطبقات، والمزامنة دون اتصال، وNFC، وأمان الرموز.';

  @override
  String get folioNext => 'التالي';

  @override
  String get folioBackToStart => 'العودة إلى البداية';

  @override
  String welcomeBack(String section) {
    return 'مرحبًا بعودتك — هل تريد المتابعة من $section؟';
  }

  @override
  String get continueAction => 'متابعة';

  @override
  String get quickProfileTitle => 'ملخص للتوظيف';

  @override
  String get quickProfileRole => 'الدور';

  @override
  String get quickProfileExperience => 'الخبرة';

  @override
  String quickProfileYears(int years) {
    return 'أكثر من $years سنوات في هندسة تطبيقات الجوال';
  }

  @override
  String get quickProfileStack => 'التقنيات الأساسية';

  @override
  String get quickProfileRecent => 'أحدث المناصب';

  @override
  String get quickProfileEmail => 'البريد الإلكتروني';

  @override
  String get quickProfileCopy => 'نسخ الملخص';

  @override
  String get quickProfileCopied => 'تم نسخ ملخص الملف';

  @override
  String get quickProfileVcard => 'رمز QR لبطاقة التواصل';

  @override
  String get vcardDialogTitle => 'بطاقة التواصل للتوظيف';

  @override
  String get vcardScanHint => 'امسح الرمز بكاميرا الهاتف';

  @override
  String get vcardCopyText => 'نسخ بطاقة التواصل';

  @override
  String get vcardCopied => 'تم نسخ بطاقة التواصل';

  @override
  String get done => 'تم';

  @override
  String studyCaseStudy(String company) {
    return 'دراسة حالة $company';
  }

  @override
  String get studyProblem => 'المشكلة';

  @override
  String get studyRole => 'دوري';

  @override
  String get studyArchitecture => 'بنية النظام';

  @override
  String get studyOutcomes => 'النتائج';

  @override
  String get studyLessons => 'الدروس';

  @override
  String get studyMore => 'دراسات حالة أخرى';

  @override
  String get studyDockProblem => 'المشكلة';

  @override
  String get studyDockProblemShort => 'المشكلة';

  @override
  String get studyDockRole => 'الدور';

  @override
  String get studyDockArch => 'البنية';

  @override
  String get studyDockOutcomes => 'النتائج';

  @override
  String get studyDockOutcomesShort => 'النتائج';

  @override
  String get studyDockLessons => 'الدروس';

  @override
  String get studyBackToPortfolio => 'العودة إلى الملف';

  @override
  String get studyTop => 'للأعلى';

  @override
  String get studyBackToTop => 'العودة إلى الأعلى';

  @override
  String studyJumpTo(String chapter) {
    return 'الانتقال إلى $chapter';
  }

  @override
  String studyChapter(String chapter) {
    return 'الفصل $chapter';
  }

  @override
  String get studyOfficialWebsite => 'الموقع الرسمي';

  @override
  String studyVisitWebsite(String company) {
    return 'زيارة الموقع الرسمي لـ $company';
  }

  @override
  String get studyCompanyLinkedIn => 'LinkedIn الشركة';

  @override
  String studyViewOnLinkedIn(String company) {
    return 'عرض $company على LinkedIn';
  }

  @override
  String get studyShareButton => 'مشاركة رابط الدراسة';

  @override
  String studyLinkCopied(String url) {
    return 'تم نسخ رابط الدراسة: $url';
  }

  @override
  String get studyGlance => 'لمحة سريعة';

  @override
  String get studyChallenge => 'التحدي';

  @override
  String get studyBuilt => 'ما بنيته';

  @override
  String get studyResult => 'النتيجة';

  @override
  String get studySeeOutcomes => 'عرض كل النتائج';

  @override
  String get studyEnglishNote => 'التفاصيل التقنية أدناه باللغة الإنجليزية.';

  @override
  String studyOutcomeSemantics(String headline, String body) {
    return 'مقياس نتيجة رئيسي: $headline. $body';
  }

  @override
  String get studyPresent => 'حتى الآن';

  @override
  String get studyRoleMobileDev => 'مطوّر تطبيقات الجوال';

  @override
  String get studyRoleFlutterDev => 'مطوّر Flutter';

  @override
  String get currencyCacheSample =>
      'مثال على GitHub · تخزين العملات محليًا في SQLite';

  @override
  String get claimDemoTitle => 'تجربة المطالبات دون اتصال';

  @override
  String get claimOnline => 'متصل';

  @override
  String get claimOffline => 'دون اتصال';

  @override
  String get claimReady => 'مطالبة تجريبية جاهزة';

  @override
  String get claimDisconnected => 'انقطع الاتصال في العيادة.';

  @override
  String get claimQueued => 'حُفظت على الهاتف بانتظار المزامنة.';

  @override
  String get claimSynced => 'تمت مزامنة المطالبة. لا مطالبات معلّقة.';

  @override
  String get claimDrop => 'حاكِ انقطاع الاتصال';

  @override
  String get claimSubmit => 'إرسال المطالبة';

  @override
  String get claimRestore => 'إعادة الاتصال';

  @override
  String get claimReset => 'جرّب مجددًا';

  @override
  String get crashHeading => 'انخفاض معدل الأعطال بنسبة 35٪';

  @override
  String get crashBasis =>
      'معدل الأعطال النسبي خلال المناوبات الطبية. القيمة المرجعية = 100.';

  @override
  String get crashBefore => 'قبل التحسين';

  @override
  String get crashAfter => 'بعد التحسين';

  @override
  String get aboutRecommendation =>
      '«عمله دائمًا على أعلى مستوى، ويرحّب بأي ملاحظات واقتراحات للتحسين.»';

  @override
  String get aboutRecommendationSource => 'توصية على LinkedIn · مترجمة';

  @override
  String get studyNatIntro =>
      'ثلاثة تطبيقات لأكبر جهة لإدارة التأمين الصحي في الأردن للمطالبات عبر NFC وقراءات الخاتم الذكي والامتثال.';

  @override
  String get studyNatChallenge =>
      'كانت المطالبات الورقية تُبطئ التعويضات وتعرّض أكبر جهة لإدارة التأمين الصحي في الأردن للاحتيال، بينما هدد تدفق الخاتم الذكي المستمر بتضارب الكتابة في قاعدة البيانات.';

  @override
  String get studyNatBuilt =>
      'مجموعة تطبيقات صحية: جسر NFC APDU أصلي بلغة Kotlin لـ E-Health Gate، ومسار NatRing عبر BLE وTelemetryBloc وتخطيط ECG المباشر مع إدخال SQLCipher المجمّع (ADR-0001) وقوالب AppScreen مضمونة في CI (ADR-0003)، بالإضافة إلى مزامنة WorkManager ورموز JWT المرتبطة بالعتاد.';

  @override
  String get studyNatResult =>
      'تحقّق لاتلامسي فوري من البطاقة، وتوحيد شاشات NatRing بضوابط CI، وأمان مرتبط بالعتاد، وتطبيقات متناسقة على بنية واحدة.';

  @override
  String get studyNatOutcome1 =>
      'تحقّق لاتلامسي فوري من البطاقة الذكية عبر الهواتف الرائدة والاقتصادية.';

  @override
  String get studyNatOutcome2 =>
      'توحيد شاشات NatRing على قوالب AppScreen مضمونة في CI.';

  @override
  String get studyNatOutcome3 =>
      'حماية البيانات السريرية والحيوية بدورة حياة رموز JWT مرتبطة بالعتاد.';

  @override
  String get studyNatOutcome4 =>
      'تطبيقات صحية منسّقة أُطلقت على بنية معيارية مشتركة.';

  @override
  String get studyEskIntro =>
      'أعدت بناء تطبيقات المستشفيات والجامعات تدريجيًا، مع استمرار عمل المنصات الإنتاجية طوال فترة التحديث.';

  @override
  String get studyEskChallenge =>
      'كانت تطبيقات المستشفيات والجامعات القديمة الأحادية تتلعثم مع السجلات الكثيفة وتنهار على الأجهزة اللوحية الضعيفة في الأجنحة خلال المناوبات الطويلة.';

  @override
  String get studyEskBuilt =>
      'إعادة هيكلة تدريجية إلى MVVM بحزم ميزات منفصلة ومستودعات مخزّنة مؤقتًا وعقود بيانات محددة الأنواع، مع قياس الأداء عبر DevTools ودون أي توقف.';

  @override
  String get studyEskResult =>
      'أداء سلس على جداول البيانات الكثيفة، واستقرار أعلى خلال المناوبات الطويلة، ونشر منصات مؤسسية معيارية.';

  @override
  String get studyEskOutcome1 =>
      'أداء سلس ومستقر على جداول بيانات المستشفى والمخططات الطبية الكثيفة.';

  @override
  String get studyEskOutcome2 =>
      'استقرار أعلى لدى المستخدم خلال المناوبات السريرية الطويلة.';

  @override
  String get studyEskOutcome4 =>
      'منصات مؤسسية منشورة لأنظمة المستشفيات والعيادات والجامعات والمدارس.';

  @override
  String get studySolIntro =>
      'تطبيقات استهلاكية عالية الأداء لنظامي iOS وAndroid: محرّك استبدال مكافآت ولاء في الوقت الفعلي ومنصة كاميرا لقصص فيديو مؤقتة على غرار Snapchat. مبنية على معالجة فيديو مسرّعة بالعتاد ونظام تصميم داخلي قابل لإعادة الاستخدام.';

  @override
  String get studySolChallenge =>
      'تطبيقان استهلاكيان (مكافآت الولاء وقصص الفيديو المؤقتة) بمواعيد نهائية ضيقة، مع معالجة كاميرا تسرّب الذاكرة وتشوّه الصورة عبر أجهزة Android المختلفة.';

  @override
  String get studySolBuilt =>
      'محرّك كاميرا وفيديو مسرّع بالعتاد، وعمليات isolate في الخلفية تضغط الوسائط قبل رفعها إلى S3، ومكتبة design tokens مشتركة للتطبيقين.';

  @override
  String get studySolResult =>
      'أُطلق التطبيقان في الموعد باستقبال قوي في المتاجر، وتسليم أسرع للميزات بفضل نظام التصميم المشترك، وتصفّح سلس للقصص.';

  @override
  String get studySolOutcome1 =>
      'استقبال قوي من المستخدمين في App Store وGoogle Play.';

  @override
  String get studySolOutcome2 =>
      'تسليم أسرع للميزات اللاحقة بفضل مكتبة المكوّنات المشتركة.';

  @override
  String get studySolOutcome3 =>
      'تصفّح سلس بالإيماءات في شريط القصص دون تقطّع.';

  @override
  String get studySolOutcome4 =>
      'تطبيقان استهلاكيان أُطلقا معًا في الموعد المحدد.';

  @override
  String get studyFaisIntro =>
      'مسار دفع للتجارة عبر الجوال وتطبيق لياقة لبث الوسائط، مبنيان على طلبات دفع آمنة عند إعادة المحاولة، ومعالجة دفاعية للشبكة، وتشغيل يصمد أمام الانقطاعات.';

  @override
  String get studyFaisChallenge =>
      'كان انقطاع الدفع على الشبكات غير المستقرة يسبب خصومات مكررة وسلال تسوق متروكة، وكانت أنظمة توفير البطارية لدى الشركات المصنّعة توقف تشغيل البث.';

  @override
  String get studyFaisBuilt =>
      'دفع idempotent مع مواءمة الحالة لدى العميل، ومعترضات شبكة دفاعية، ومدير ذاكرة تخزين مؤقت للبث يعمل كخدمة في المقدّمة.';

  @override
  String get studyFaisResult =>
      'نسبة أعلى لإتمام الدفع، وطلبات دعم أقل بسبب الطلبات الفاشلة، وإصلاح مشكلات الإنتاج اعتماداً على بياناته.';

  @override
  String get studyFaisOutcome1 =>
      'نسبة أعلى لإتمام الدفع وعربات تسوّق متروكة أقل.';

  @override
  String get studyFaisOutcome2 => 'طلبات دعم أقل بسبب الطلبات الفاشلة.';

  @override
  String get studyFaisOutcome3 =>
      'تتبّع مشكلات الإنتاج وإصلاحها اعتماداً على بياناته.';

  @override
  String get skillCatAll => 'الكل';

  @override
  String get skillCatDomain => 'الخبرة المتخصصة';

  @override
  String get skillCatMobile => 'أنظمة الهاتف المحمول';

  @override
  String get skillCatSecurity => 'الأمان والبروتوكولات';

  @override
  String get skillCatArchitecture => 'البنية وإدارة الحالة';

  @override
  String get skillCatCloud => 'السحابة والبنية التحتية';

  @override
  String get skillCatLanguages => 'اللغات والتواصل';

  @override
  String get archTopicClean => 'البنية النظيفة لتطبيقات الهاتف';

  @override
  String get archTopicOffline => 'المزامنة بأولوية العمل دون اتصال';

  @override
  String get archTopicNfc => 'مسار البطاقات الذكية ISO-7816 وNFC';

  @override
  String get archTopicKeystore =>
      'مخزن المفاتيح المدعوم بالعتاد ودورة حياة JWT';

  @override
  String get archTopicState => 'إدارة الحالة التفاعلية (BLoC)';

  @override
  String get archTopicTelemetry => 'قياس BLE الحيوي وECG';

  @override
  String get archTopicDesignSystem => 'نظام التصميم وحماية CI';

  @override
  String get uiReadCaseStudy => 'قراءة دراسة الحالة';

  @override
  String get projectNameNatHealth =>
      'المطالبات عبر NFC والأجهزة القابلة للارتداء';

  @override
  String get projectNameEskadenia => 'تطبيقات المستشفيات والجامعات';

  @override
  String get projectNameSolutions => 'الولاء والقصص المصوّرة';

  @override
  String get projectNameFais => 'الدفع والبث';

  @override
  String get uiPortfolioSections => 'أقسام الملف';

  @override
  String get uiDownloadResumePdf => 'تنزيل السيرة الذاتية (PDF)';

  @override
  String get uiRetry => 'إعادة المحاولة';

  @override
  String get uiWebsite => 'الموقع';

  @override
  String expRoleAtCompany(String role, String company, String period) {
    return '$role في $company، $period';
  }

  @override
  String get uiArchRationale => 'مبررات البنية (لماذا هذا الخيار)';

  @override
  String get uiKeySafeguards => 'ضمانات التنفيذ الأساسية';

  @override
  String get cardSurname => 'الحياري';

  @override
  String get cardGivenName => 'عبدالله';

  @override
  String get cardFieldSurname => 'اسم العائلة';

  @override
  String get cardFieldGiven => 'الاسم';

  @override
  String get cardFieldRole => 'الدور';

  @override
  String get cardRole => 'مهندس تطبيقات جوال أول';

  @override
  String get cardBase => 'عمّان؛ برنو اعتباراً من فبراير 2027';

  @override
  String get coverWorkedAtLabel => 'عملت لدى';

  @override
  String get coverWorkedAtValue => 'NatHealth، ESKADENIA، Solutions Now، FAIS';

  @override
  String get projectFigureValueNatHealth => '+400,000';

  @override
  String get projectFigureLabelNatHealth => 'مستفيد في ثلاث دول';

  @override
  String get projectFigureValueEskadenia => '35%';

  @override
  String get projectFigureLabelEskadenia => 'أعطال أقل';

  @override
  String get projectFigureValueSolutions => '+4.7';

  @override
  String get projectFigureLabelSolutions => 'متوسط التقييم في متجري التطبيقات';

  @override
  String get heroFactAvailableLabel => 'التوفر';

  @override
  String get heroFactPermitLabel => 'تصريح العمل';

  @override
  String get heroFactBasedLabel => 'مقيم في';

  @override
  String get heroFactLanguagesLabel => 'اللغات';

  @override
  String get heroFactLanguagesValue => 'الإنجليزية (مهنية)، العربية (لغة أم)';

  @override
  String get heroFactStudyLabel => 'الدراسة';

  @override
  String get aboutTitle => 'نبذة';

  @override
  String get aboutHeaderSubtitle => 'من أنا، وإلى أين أتجه، وكيف تتواصل معي.';

  @override
  String get aboutExperienceLabel => 'الخبرة';

  @override
  String aboutExperienceValue(int years) {
    return 'أكثر من $years سنوات في تطبيقات الهواتف';
  }

  @override
  String get projectLblProblem => 'المشكلة';

  @override
  String get projectLblSystem => 'النظام';

  @override
  String get projectLblRole => 'دوري';

  @override
  String get projectProblemNatHealth =>
      'أبطأت النماذج الورقية والتحقق اليدوي معالجة المطالبات وزادت مخاطر الاحتيال.';

  @override
  String get projectSystemNatHealth =>
      'Kotlin لتقنية NFC وJWT في E-Health Gate، ومنصة NatRing عبر BLE وTelemetryBloc مع SQLCipher المجمّع وWorkManager.';

  @override
  String get projectRoleNatHealth =>
      'قدت بنية التطبيقات عبر E-Health Gate (NFC وJWT) ومنصة NatRing (BLE وBLoC).';

  @override
  String get projectProblemEskadenia =>
      'تطبيقات المستشفيات والجامعات القديمة كانت تُسقط الإطارات وتخلط الحالة وتستهلك ذاكرة كبيرة.';

  @override
  String get projectSystemEskadenia =>
      'حزم ميزات MVVM منفصلة، وطبقات REST مُنمَّطة، ومستودعات مخزّنة مؤقتاً.';

  @override
  String get projectRoleEskadenia =>
      'قدت إعادة الهيكلة المعمارية والتحليل واستخراج الحزم.';

  @override
  String get projectProblemSolutions =>
      'تطبيقان استهلاكيان كبيران، محرك ولاء وقصص فورية، كان عليهما الإطلاق في مواعيد ضيقة.';

  @override
  String get projectSystemSolutions =>
      'مكتبة مكوّنات Flutter مشتركة، ومسارات كاميرا وفيديو بتسريع عتادي، ونماذج REST ديناميكية.';

  @override
  String get projectRoleSolutions =>
      'وضعت معايير تصميم الهواتف وبنيت مسارات الكاميرا وتكامل الخلفية.';

  @override
  String get projectProblemFais =>
      'كان على الدفع متعدد الخطوات وبث الوسائط المستمر أن يعملا دون تسرّب ذاكرة أو تسابق حالات.';

  @override
  String get projectSystemFais =>
      'تكامل شامل لواجهات الدفع مع مفاتيح idempotency، وتشخيص المشكلات الحية من بيانات القياس.';

  @override
  String get projectRoleFais =>
      'نسّقت التكامل بين الخلفية والواجهة وحللت مشكلات الإنتاج.';

  @override
  String engTiers(int count) {
    return '$count طبقات';
  }

  @override
  String get aboutStoryShort =>
      'أطوّر تطبيقات للصحة والتعليم والتجارة منذ 2021. أركّز اليوم على الأمان المرتبط بالعتاد ومطالبات NFC وقياس BLE الحيوي.';

  @override
  String projectCopyCaseStudyLink(String project) {
    return 'نسخ رابط دراسة الحالة $project';
  }

  @override
  String get brandBackToTop => 'عبدالله الحياري، العودة إلى الأعلى';

  @override
  String get archCostLabel => 'ما الذي يكلّفه';

  @override
  String get archUsedAtLabel => 'استُخدم في';

  @override
  String get demoPreviewEn => 'معاينة لوحة المبيعات بالإنجليزية';

  @override
  String get demoPreviewAr => 'معاينة لوحة المبيعات بالعربية';

  @override
  String get demoDashboard => 'لوحة المبيعات في ميزان';

  @override
  String get demoLiveEyebrow => 'تجربة Flutter Web';

  @override
  String get demoJordanErpTitle => 'ميزان للأعمال';

  @override
  String get demoJordanErpDesc =>
      'بدّل الأدوار لاستكشاف المبيعات والمخزون ومحاكاة فوترة «جو فوترة» لدى موزّع أردني.';

  @override
  String get demoLaunchLive => 'تشغيل العرض المباشر';

  @override
  String get demoSourceRepo => 'مستودع GitHub';

  @override
  String get demoSimulatedNote => 'بيانات تجريبية';

  @override
  String get workPrevProject => 'المشروع السابق';

  @override
  String get workNextProject => 'المشروع التالي';

  @override
  String get workLiveDemoBadge => 'مباشر';

  @override
  String get workHeaderSubtitle => 'أربع دراسات حالة وتجربة تفاعلية';

  @override
  String get studyDiscussProject => 'ناقش مشروعاً مشابهاً';
}
