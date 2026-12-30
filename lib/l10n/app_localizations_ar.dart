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
      'استبدلت المطالبات الورقية بتحقّق فوري من البطاقة عبر NFC، وأتحت قراءات NatRing المباشرة على الهاتف.';

  @override
  String get roleEskadenia =>
      'حسّنت سلاسة عرض السجلات الطبية وأعدت بناء تطبيقات المستشفيات والجامعات دون انقطاع الخدمة.';

  @override
  String get roleSolutions =>
      'أطلقت تطبيقَي المكافآت والفيديو في موعدهما باستخدام نظام تصميم مشترك في Flutter.';

  @override
  String get roleFais =>
      'ساعدت مزيدًا من المتسوقين على إتمام الشراء وقلّلت طلبات الدعم المتعلقة بالطلبات الفاشلة.';

  @override
  String get navResume => 'السيرة الذاتية';

  @override
  String get introLocation => 'عمّان، الأردن؛ برنو اعتباراً من فبراير 2027';

  @override
  String get sectionEducation => 'التعليم';

  @override
  String get sectionCertifications => 'الشهادات';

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
  String get engineeringTopic => 'الموضوع';

  @override
  String get previousTopic => 'الموضوع السابق';

  @override
  String get nextTopic => 'الموضوع التالي';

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
  String get viewMyWork => 'عرض المشاريع';

  @override
  String get downloadResume => 'تحميل السيرة الذاتية';

  @override
  String get introDownloadResume => 'تحميل السيرة الذاتية';

  @override
  String get introSeniorEngineer => 'مهندس تطبيقات جوال أول';

  @override
  String get introSummary => 'أطوّر تطبيقات جوّال آمنة وسهلة الاستخدام.';

  @override
  String get introAvailability => 'في عمّان. متاح الآن للعمل عن بُعد وبعقود.';

  @override
  String get introEmailMe => 'تواصل معي';

  @override
  String get introRoleLine => 'مهندس أول لتطبيقات Flutter و Android';

  @override
  String get introWorkEligibility => 'الانتقال إلى برنو في فبراير 2027';

  @override
  String get introAvailableContracts => 'متاح للعقود';

  @override
  String get footerRightsReserved => '© 2026 عبدالله الحياري';

  @override
  String get contactCall => 'اتصال';

  @override
  String get contactWhatsapp => 'واتساب';

  @override
  String get cardFactStudyValue =>
      'ماجستير المعلوماتية المفتوحة، جامعة مندل، اعتباراً من فبراير 2027';

  @override
  String get cardFactPermitValue =>
      'غير مطلوب في التشيك أثناء الدراسة بدوام كامل';

  @override
  String get contactVcard => 'بطاقة الاتصال';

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
  String get projectDossierDecision => 'القرار الهندسي';

  @override
  String readCaseStudyFor(String project) {
    return 'اقرأ دراسة حالة: $project';
  }

  @override
  String get projectTaglineNatHealth =>
      'التحقق من بطاقات التأمين وقراءات الخاتم الذكي ومتابعة الشكاوى.';

  @override
  String get projectTaglineEskadenia =>
      'الوصول إلى سجلات المرضى وقوائم الطلاب عبر الهاتف.';

  @override
  String get projectTaglineSolutions =>
      'تطبيقان لاستبدال نقاط الولاء ومشاركة قصص الفيديو القصيرة.';

  @override
  String get projectTaglineFais =>
      'الدفع عبر الهاتف وتشغيل التمارين عند ضعف الاتصال.';

  @override
  String get projectOutcomeNatHealth =>
      'مع E-Health Gate، استبدلت العيادات النماذج الورقية بتمرير بطاقة التأمين.';

  @override
  String get projectOutcomeEskadenia =>
      'أصبح بإمكان الطاقم الطبي تصفّح سجلات المرضى الطويلة مع أعطال أقل.';

  @override
  String get projectOutcomeFais =>
      'أمكن للمتسوّقين إعادة محاولة الدفع بأمان، واستمرّ صوت التمرين عند قفل الشاشة.';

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
      'أصبح بإمكان المتسوّقين استخدام القسائم دون اتصال، وصنّاع المحتوى استئناف رفع الصور بعد انقطاعه.';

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
  String get studyCompanySources => 'عن الشركة والمصادر';

  @override
  String get studyNatBackground =>
      'في نظام E-Health Gate من نات هيلث، يقرّب الطبيب بطاقة التأمين من الجهاز اللوحي، ثم يطلب فحصًا أو يكتب وصفة ويتلقّى الموافقة إلكترونيًا.';

  @override
  String get studyEskBackground =>
      'يربط ESKA Carenet أقسام المستشفى، بما فيها المختبر والأشعة والصيدلية، من دخول المريض حتى خروجه. ويتابع ESKA Universities سجلات الطلاب من التسجيل حتى التخرّج.';

  @override
  String get studySolBackground =>
      'تطوّر Solutions Now تطبيقات iOS وAndroid باستخدام Flutter. ومن أمثلة برامج الولاء في دليل الشركة تطبيق Yalla، الذي يتيح للمتسوّقين جمع النقاط في المتاجر واستبدالها بمكافآت.';

  @override
  String get studyFaisBackground =>
      'تتخذ شركة Future Advanced Internet Solutions ‏(FuAIS) من عمّان في الأردن مقرًا لها، وتتخصّص في تطوير المواقع وتطبيقات الجوّال.';

  @override
  String get studyMobileServices => 'تطوير تطبيقات الجوّال';

  @override
  String get studyCardWorkflow => 'كيف تعمل بوابة E-Health Gate';

  @override
  String get studyLoyaltyExample => 'برنامج الولاء Yalla';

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
  String get studySwitch => 'تبديل المشروع';

  @override
  String get studyShowDemo => 'جرّب العرض';

  @override
  String get studyReplay => 'إعادة العرض';

  @override
  String get studyNextStep => 'الخطوة التالية';

  @override
  String get studyPreviousStep => 'الخطوة السابقة';

  @override
  String get studyNfcDemo => 'مطالبة بالبطاقة الذكية';

  @override
  String get studyGateMode => 'E-Health Gate · قراءة البطاقة';

  @override
  String get studyRingMode => 'NatRing · بيانات البلوتوث';

  @override
  String get studyNfc1 => 'تمرير البطاقة';

  @override
  String get studyNfc1Body =>
      'يمرّر مقدّم الخدمة البطاقة الذكية. يربط الكود الأصلي في أندرويد وiOS القارئ بتطبيق Flutter.';

  @override
  String get studyNfc2 => 'تسلسل أوامر APDU';

  @override
  String get studyNfc2Body =>
      'يختار القارئ تطبيق البطاقة ويتحقق من الرقم السري ثم يقرأ السجل.';

  @override
  String get studyNfc3 => 'توقيع الطلب';

  @override
  String get studyNfc3Body =>
      'يوقّع الهاتف الرمز بمفتاح الجهاز المحفوظ في Android Keystore أو Secure Enclave على iOS.';

  @override
  String get studyNfc4 => 'إرسال المطالبة';

  @override
  String get studyNfc4Body =>
      'يرسل التطبيق المطالبة الموقّعة عبر HTTPS لمتابعة إجراءات مقدّم الخدمة.';

  @override
  String get studyRingDemo => 'إشارة NatRing';

  @override
  String get studyRing1 => 'استقبال القراءات';

  @override
  String get studyRing1Body =>
      'يرسل الخاتم قراءات القلب إلى الهاتف عبر البلوتوث منخفض الطاقة.';

  @override
  String get studyRing2 => 'التحقق من كل حزمة';

  @override
  String get studyRing2Body =>
      'يتحقق TelemetryMapper من الحزم الواردة ويحوّلها إلى قراءات يفهمها التطبيق.';

  @override
  String get studyRing3 => 'الحفظ على دفعات';

  @override
  String get studyRing3Body =>
      'كل ثانيتين، تحفظ عملية كتابة واحدة دفعة مشفّرة في SQLCipher.';

  @override
  String get studyRing4 => 'رسم تخطيط القلب';

  @override
  String get studyRing4Body =>
      'يحدّث TelemetryBloc تخطيط القلب المباشر لمدة 30 ثانية بينما يعمل التخزين بشكل مستقل.';

  @override
  String get studySafetyDemo => 'سلامة الأسرة';

  @override
  String get studySafety1 => 'مشاركة الموقع';

  @override
  String get studySafety1Body =>
      'ترسل خدمة تعمل في مقدمة نظام أندرويد تحديثات الموقع إلى حساب الأسرة المرتبط في Firebase.';

  @override
  String get studySafety2 => 'التحقق من النطاق';

  @override
  String get studySafety2Body =>
      'يقارن MapsActivity المسافة بين الهاتفين بنصف قطر الأمان الذي حدّده ولي الأمر.';

  @override
  String get studySafety3 => 'تنبيه الأسرة';

  @override
  String get studySafety3Body =>
      'عند مغادرة النطاق أو الضغط على زر الاستغاثة، يتلقى ولي الأمر المرتبط إشعارًا.';

  @override
  String get studySafety4 => 'التواصل مع الأسرة';

  @override
  String get studySafety4Body =>
      'يمكن لولي الأمر الرد في محادثة الأسرة أو بدء مكالمة صوتية أو مرئية عبر WebRTC.';

  @override
  String get studyRecordDemo => 'البحث في السجلات';

  @override
  String get studyRecord1 => 'فتح سجل';

  @override
  String get studyRecord1Body =>
      'يفتح الموظف سجلًا فتطلب الشاشة البيانات من نموذج العرض.';

  @override
  String get studyRecord2 => 'فحص الذاكرة المؤقتة';

  @override
  String get studyRecord2Body =>
      'يبحث مستودع البيانات عن نسخة محفوظة في الذاكرة وقاعدة SQLite المحلية.';

  @override
  String get studyRecord3 => 'جلب البيانات الناقصة';

  @override
  String get studyRecord3Body =>
      'إذا لم توجد نسخة محلية، يطلب التطبيق السجل من الخادم ويتحقق من تنسيق الرد.';

  @override
  String get studyRecord4 => 'عرض الصفوف المرئية';

  @override
  String get studyRecord4Body =>
      'ينشئ Flutter الصفوف عند ظهورها على الشاشة. ويمكن للبحث التالي استخدام البيانات المحفوظة.';

  @override
  String get studyPhotoDemo => 'رفع قصة';

  @override
  String get studyPhoto1 => 'التقاط صورة';

  @override
  String get studyPhoto1Body =>
      'ترسل الكاميرا الصورة إلى Flutter عبر قناة النظام الأصلية.';

  @override
  String get studyPhoto2 => 'تجهيز الصورة';

  @override
  String get studyPhoto2Body =>
      'تغيّر عملية مستقلة في الخلفية حجم الصورة وترمّزها مع بقاء الكاميرا سريعة الاستجابة.';

  @override
  String get studyPhoto3 => 'الرفع على أجزاء';

  @override
  String get studyPhoto3Body =>
      'يرسل التطبيق أجزاء الملف مباشرةً إلى Amazon S3 عبر روابط موقّعة مسبقًا.';

  @override
  String get studyPhoto4 => 'استئناف الرفع';

  @override
  String get studyPhoto4Body =>
      'عند عودة الاتصال، يستأنف التطبيق رفع الأجزاء المتبقية.';

  @override
  String get studyOrderDemo => 'استعادة الطلب';

  @override
  String get studyOrder1 => 'حفظ الطلب';

  @override
  String get studyOrder1Body =>
      'يحفظ التطبيق الطلب على الهاتف ويخصّص مفتاحًا فريدًا لعملية الدفع.';

  @override
  String get studyOrder2 => 'انقطاع الاتصال';

  @override
  String get studyOrder2Body =>
      'تتم عملية الدفع، لكن الاتصال ينقطع قبل وصول التأكيد إلى الهاتف.';

  @override
  String get studyOrder3 => 'إعادة المحاولة بأمان';

  @override
  String get studyOrder3Body =>
      'يرسل الهاتف مفتاح الدفع نفسه مجددًا، فيتعرّف الخادم على الطلب الأصلي.';

  @override
  String get studyOrder4 => 'تأكيد دفعة واحدة';

  @override
  String get studyOrder4Body =>
      'يؤكد التطبيق الطلب الحالي دون تحصيل المبلغ من المتسوّق مرة أخرى.';

  @override
  String get studySeeOutcomes => 'عرض كل النتائج';

  @override
  String get studyEnglishNote => 'التفاصيل التقنية أدناه باللغة الإنجليزية.';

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
  String get aboutRecommendation =>
      '«عمله دائمًا على أعلى مستوى، ويرحّب بأي ملاحظات واقتراحات للتحسين.»';

  @override
  String get aboutRecommendationSource => 'توصية على LinkedIn · مترجمة';

  @override
  String get studyRingIntro =>
      'ربطت الخاتم بالهاتف عبر البلوتوث ليتابع المستخدمون نشاط القلب والنوم.';

  @override
  String get studyRingResult =>
      'أصبح بإمكان المستخدمين مشاهدة تخطيط القلب المباشر لمدة 30 ثانية ومراجعة مراحل النوم في التطبيق نفسه.';

  @override
  String get studyRingChallenge =>
      'كان حفظ كل قراءة على حدة يهدّد سلاسة عرض تخطيط القلب المباشر.';

  @override
  String get studyRingBuilt =>
      'فصلت العرض المباشر عن التخزين وجمّعت القراءات لحفظها مشفّرة كل ثانيتين.';

  @override
  String get studyNatRoleBrief =>
      'صمّمت واجهة قراءة واحدة تدعم عدة أنواع من البطاقات الذكية. وعملت مع فريق الأمن لربط كل مطالبة بالهاتف الذي أرسلها.';

  @override
  String get studyRingRoleBrief =>
      'صمّمت طريقة استقبال الهاتف لقراءات NatRing وتخزينها، وفصلت عرض تخطيط القلب المباشر عن عمليات الكتابة في قاعدة البيانات.';

  @override
  String get studyNatOtherClaims => 'كيف يقرأ E-Health Gate بطاقات التأمين';

  @override
  String get studyNatOtherRing => 'كيف يسجّل NatRing تخطيط القلب المباشر';

  @override
  String get studyNatTicketsTitle => 'متابعة شكاوى شركات التأمين';

  @override
  String get studyNatTickets =>
      'يتيح نظام الشكاوى (Compliance System) لشركات التأمين تقديم الشكوى ومتابعتها برقم التذكرة. تُظهر التذكرة تاريخ فتحها وحالتها والقسم المسؤول عنها. ويمكن تصفية القائمة حسب الحالة أو القسم.';

  @override
  String get studyNatIntro =>
      'طوّرت قارئ البطاقات في تطبيق E-Health Gate ليتمكّن العاملون في العيادات من التحقق من بطاقات التأمين على Android وiOS. وعملت في نات هيلث أيضًا على NatRing وIrisGuard ونظام الشكاوى.';

  @override
  String get studyNatChallenge =>
      'أخّرت المطالبات الورقية صرف التعويضات وزادت مخاطر الاحتيال.';

  @override
  String get studyNatBuilt =>
      'ربطت قارئ بطاقات NFC نفسه بالوصفات وطلبات التحاليل ومطالبات الصيدليات.';

  @override
  String get studyNatResult =>
      'أصبح بإمكان العيادات التحقّق من بطاقة التأمين فورًا بلمسة واحدة، حتى على الهواتف الاقتصادية.';

  @override
  String get studyRingOutcome =>
      'استمرّ عرض تخطيط القلب المباشر أثناء حفظ القراءات المشفّرة على دفعات كل ثانيتين.';

  @override
  String get studyNatLesson =>
      'قد يُبعد المريض البطاقة قبل اكتمال القراءة. فصلت منطق القارئ عن شاشة المطالبة لأختبر هذا الانقطاع دون بطاقة فعلية.';

  @override
  String get studyRingLesson =>
      'يختلف إيقاع تحديث الرسم المباشر عن إيقاع الكتابة في قاعدة البيانات. حدّدت لكلّ منهما توقيتًا مستقلًا ليبقى تخطيط القلب سلسًا أثناء الحفظ.';

  @override
  String get studyEskLesson =>
      'أتاح لنا نقل وحدة واحدة في كلّ مرة اكتشاف أي تراجع في الأداء على أجهزة الأقسام اللوحية بينما واصل الطاقم استخدام التطبيق.';

  @override
  String get studySolLesson =>
      'كان على الكاميرا أن تكون جاهزة للصورة التالية بينما كان التطبيق يحفظ الصورة السابقة. لذلك نقلت معالجة الصور إلى الخلفية.';

  @override
  String get studyFaisLesson =>
      'انتهاء مهلة الانتظار يعني أن الهاتف لم يتلقّ الرد. قد تكون عملية الدفع قد نجحت بالفعل، لذلك حفظت الطلب وأعدت استخدام مفتاحه عند كلّ محاولة.';

  @override
  String get studyRaqibLesson =>
      'استنزف التتبّع المستمرّ عبر GPS البطارية. اليوم سأستخدم السياج الجغرافي في Android للتنبيهات، وأوقف الاستماع للتحديثات بانتهاء التتبّع، وأرسل الإشعارات عبر Cloud Functions مع التحقّق من الهوية، وأستخدم WebRTC مباشرةً في التطبيق.';

  @override
  String get studyNatOutcome1 =>
      'حلّ تمرير البطاقة مرة واحدة محلّ الإدخال اليدوي للوصفات والفحوصات ومطالبات الصيدليات.';

  @override
  String get studyNatOutcome2 =>
      'حافظت الفحوصات الآلية على اتّساق شاشات NatRing عند إضافة ميزات جديدة.';

  @override
  String get studyNatOutcome3 =>
      'أتاحت رموز المصادقة المرتبطة بالجهاز التحقّق من الهاتف الذي أرسل المطالبة.';

  @override
  String get studyNatOutcome4 =>
      'تعتمد تطبيقات E-Health Gate وNatRing ونظام الشكاوى على بنية برمجية مشتركة مقسّمة إلى وحدات.';

  @override
  String get studyEskIntro =>
      'أعدت بناء شاشات Flutter التي تستخدمها الفرق الطبية لمراجعة التحاليل وموظفو الجامعات لإدارة قوائم الطلاب.';

  @override
  String get studyEskChallenge =>
      'تسببت السجلات الطبية الكبيرة في بطء العرض وتعطّل التطبيقات على الأجهزة اللوحية القديمة خلال المناوبات الطويلة.';

  @override
  String get studyEskBuilt =>
      'فصلت المزايا في وحدات مستقلة وأضفت تخزينًا مؤقتًا للسجلات كثيرة الاستخدام.';

  @override
  String get studyEskResult =>
      'استطاع طاقم المستشفى تصفّح الجداول الكبيرة بمعدّل 60 إطارًا في الثانية مع أعطال أقل خلال المناوبات الطويلة.';

  @override
  String get studyEskOutcome1 =>
      'ظلّت القوائم الطويلة سريعة الاستجابة لأن التطبيق كان يعرض الصفوف عند اقترابها من الشاشة فقط.';

  @override
  String get studyEskOutcome2 =>
      'أمكن للموظّفين الرجوع إلى دواء أو علامة دراسية سبق عرضها دون انتظار استجابة الشبكة.';

  @override
  String get studyEskOutcome4 =>
      'واصلت الفرق إصدار تحديثات للمستشفيات والعيادات والجامعات والمدارس طوال فترة الانتقال.';

  @override
  String get studySolIntro =>
      'طوّرت باستخدام Flutter تطبيقين لنظامَي iOS وAndroid، أحدهما للمتسوّقين والآخر لمشاركة مقاطع الفيديو القصيرة.';

  @override
  String get studySolChallenge =>
      'مع اقتراب موعد الإطلاق، تسببت الكاميرا بتسرّب الذاكرة وتشويه الفيديو على بعض هواتف Android.';

  @override
  String get studySolBuilt =>
      'طوّرت مسح القسائم ورفع الصور في الخلفية ومكوّنات Flutter مشتركة.';

  @override
  String get studySolResult =>
      'استطاع موظّفو الصندوق مسح القسيمة واستبدالها في أقل من 300 ملّي ثانية. وأطلقنا التطبيقين في موعدهما.';

  @override
  String get studySolOutcome1 =>
      'أصبح بإمكان المتسوّقين استخدام القسائم المحفوظة حتى عند انقطاع الاتصال في المتجر.';

  @override
  String get studySolOutcome2 =>
      'استطاع الفريقان إصلاح عناصر الواجهة المشتركة في التطبيقين بتعديل واحد.';

  @override
  String get studySolOutcome3 =>
      'أمكن التنقّل بسلاسة بين القصص مع رفع الصور في الخلفية.';

  @override
  String get studySolOutcome4 =>
      'بعد انقطاع الاتصال، استأنف التطبيق رفع الصور من آخر جزء مكتمل.';

  @override
  String get studyFaisIntro =>
      'في FuAIS، طوّرت ميزات تحافظ على استمرارية الدفع ومتابعة التمارين عند ضعف الاتصال.';

  @override
  String get studyFaisChallenge =>
      'قد يؤدي فقدان تأكيد الدفع إلى تكرار الخصم، وقد يوقف توفير الطاقة تشغيل التمرين.';

  @override
  String get studyFaisBuilt =>
      'أتحت إعادة محاولة الدفع بأمان وحافظت على استمرار البث في الخلفية.';

  @override
  String get studyFaisResult =>
      'أتمّ مزيد من المتسوقين الشراء وانخفضت طلبات الدعم بشأن الطلبات الفاشلة.';

  @override
  String get studyFaisOutcome1 =>
      'أتمّ عدد أكبر من المتسوّقين عملية الشراء وقلّ عدد السلّات المتروكة.';

  @override
  String get studyFaisOutcome2 =>
      'تلقّت فرق الدعم طلبات أقل بشأن الطلبات المتعثّرة.';

  @override
  String get studyFaisOutcome3 =>
      'ساعدتني سجلات التشغيل في تحديد أسباب توقّف البث أثناء التمارين المباشرة ومعالجتها.';

  @override
  String get skillsBrowse => 'تصفّح المهارات';

  @override
  String get archBriefMedia =>
      'أبقيت رفع الصور في الخلفية وتشغيل صوت التمارين عند قفل الشاشة.';

  @override
  String get archBriefGeoSafety =>
      'يمكن للعائلات مشاركة الموقع وإجراء المكالمات وإرسال تنبيهات الطوارئ في RaqibJo.';

  @override
  String get archBriefPerf =>
      'تتبّعت أسباب بطء الشاشات وتعطّل التطبيقات واختبرت الإصلاحات دون الحاجة إلى الأجهزة الفعلية.';

  @override
  String get archBriefClean =>
      'فصلت قواعد التأمين عن قارئ البطاقات لأختبر المطالبات دون بطاقة فعلية.';

  @override
  String get archBriefOffline =>
      'يمكن فتح السجلات والمكافآت المحفوظة دون اتصال. يزامن التطبيق التغييرات عند عودة الشبكة.';

  @override
  String get archBriefAuth =>
      'ربطت تسجيل الدخول بهاتف المستخدم لحماية بيانات المرضى إذا نُسخ رمز الجلسة.';

  @override
  String get archBriefState =>
      'وحّدت مصدر بيانات لوحة المتابعة لتظهر القراءات نفسها على كل الشاشات.';

  @override
  String get archBriefDesign =>
      'صمّمت قوالب مشتركة للشاشات لتوحيد التحميل وعرض الأخطاء وإعادة المحاولة في التطبيق.';

  @override
  String get skillsCore => 'المهارات الأساسية';

  @override
  String get skillsAll => 'كل المهارات';

  @override
  String get skillsTools => 'الأدوات والتقنيات';

  @override
  String get skillPrevious => 'المهارة السابقة';

  @override
  String get skillNext => 'المهارة التالية';

  @override
  String get engineeringDiagram => 'مخطط تفاعلي';

  @override
  String get archPlainClean =>
      'عزلت قارئ البطاقات وتدفّق البلوتوث عن منطق العمل في NatHealth، وقسّمت تطبيقات المستشفيات إلى حزم مستقلة في ESKADENIA.';

  @override
  String get archPlainOffline =>
      'تُحفظ السجلات الطبية وقسائم الولاء وطلبات الدفع محليًا في SQLite، وتتم مزامنتها بمفاتيح عدم التكرار عند عودة الاتصال.';

  @override
  String get archPlainNfc =>
      'يتحقّق موظفو العيادة من بطاقة التأمين بلمسة واحدة دون إدخال بيانات المريض يدويًا.';

  @override
  String get archPlainRing =>
      'يعرض الهاتف تخطيط القلب مباشرةً بينما يحفظ قراءات الخاتم الذكي في الخلفية.';

  @override
  String get archPlainAuth =>
      'من رموز JWT المربوطة بعتاد الهاتف في NatHealth إلى صلاحيات العيادات في ESKADENIA والتحقّق العائلي في RaqibJo.';

  @override
  String get archPlainState =>
      'من إدارة الحالة عبر BLoC للقياس اللحظي في NatHealth إلى نمط MVVM لقوائم المستشفيات السريعة في ESKADENIA.';

  @override
  String get archPlainDesign =>
      'أسّست أنظمة الرموز وقوالب الشاشات المحمية في NatHealth إلى جانب حزم السمات المتعدّدة للتجار في Solutions Now IT.';

  @override
  String get archPlainMedia =>
      'تعمل عُزُل Dart في الخلفية على ضغط صور الكاميرا لرفعها مجزّأة إلى S3، بينما تتكيّف مخازن البث الصوتي للتمارين مع سرعة الشبكة.';

  @override
  String get archPlainGeoSafety =>
      'طُوّر لتطبيق RaqibJo: خدمة موقع مستمرة في مقدمة Android، ونطاق أمان على الخريطة، وتنبيهات استغاثة FCM، ومكالمات WebRTC العائلية.';

  @override
  String get archPlainPerf =>
      'فحص الذاكرة والإطارات بأدوات DevTools، واعتراض استجابات الشبكة، وتتبع الأعطال، واختبارات محاكاة العتاد عبر الفرق الخمسة.';

  @override
  String get skillWearables => 'أجهزة البلوتوث';

  @override
  String get skillOffline => 'المزامنة';

  @override
  String get skillSecurity => 'الدخول الآمن';

  @override
  String get skillNfc => 'بطاقات NFC';

  @override
  String get skillFlutterBrief =>
      'أطوّر تطبيقات iOS وAndroid باستخدام Flutter للسجلات الطبية وبرامج المكافآت.';

  @override
  String get skillAndroidBrief =>
      'أستخدم Kotlin وJava لقراءة البطاقات الذكية وتشغيل المهام في الخلفية على Android.';

  @override
  String get skillRingBrief =>
      'ربطت خاتمًا ذكيًا بالهاتف لمتابعة نشاط القلب والنوم.';

  @override
  String get skillOfflineBrief =>
      'أُتيح البيانات عند انقطاع الشبكة وأزامنها عند عودة الاتصال.';

  @override
  String get skillNfcBrief =>
      'طوّرت قارئ البطاقات الذي تستخدمه العيادات للتحقّق من التأمين وتقديم المطالبات.';

  @override
  String get skillAuthBrief =>
      'أحمي سجلات المرضى بربط كل جلسة بالجهاز الذي بدأت منه.';

  @override
  String get skillQrBrief => 'أضيف قراءة رموز QR والباركود إلى تطبيقات الهاتف.';

  @override
  String get skillAlgoBrief =>
      'أستخدم الخوارزميات وهياكل البيانات لاختبار التطبيقات وتسريعها.';

  @override
  String get skillIosBrief =>
      'أستخدم أساسيات Swift لربط Flutter بميزات iOS الأصلية.';

  @override
  String get skillArchBrief =>
      'أفصل الشاشات عن منطق العمل ليسهل اختبار كل تغيير على حدة.';

  @override
  String get skillDesignBrief =>
      'أصمّم مكوّنات قابلة لإعادة الاستخدام لتسريع تطوير شاشات متناسقة.';

  @override
  String get skillGitBrief => 'أراجع الشيفرة وأختبر التعديلات قبل الإصدار.';

  @override
  String get skillSqlBrief =>
      'أتعامل مع قواعد SQL على الخادم وSQLite على الهاتف.';

  @override
  String get skillCryptoBrief =>
      'أستخدم التشفير لحماية البيانات الحساسة المخزّنة على الهاتف.';

  @override
  String get skillApiBrief =>
      'أربط تطبيقات الهاتف بأنظمة الشركات وأعالج انقطاع الطلبات.';

  @override
  String get skillFirebaseBrief =>
      'أستخدم Firebase في تطبيقات الهاتف التي أطلقتها للعملاء.';

  @override
  String get skillCdnBrief =>
      'أستخدم CloudFront لتوصيل الوسائط وملفات التطبيقات.';

  @override
  String get skillHealthBrief =>
      'أطوّر أدوات للمطالبات التأمينية وسجلات المرضى وأجهزة متابعة الصحة.';

  @override
  String get skillCommerceBrief =>
      'أطوّر تطبيقات للتسوّق والمخزون وإدارة الأعمال بالعربية والإنجليزية.';

  @override
  String get skillLanguageBrief =>
      'أعمل مع فرق دولية بالإنجليزية، والعربية لغتي الأم.';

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
  String get archTopicClean => 'بنية التطبيق';

  @override
  String get archTopicOffline => 'المزامنة دون اتصال';

  @override
  String get archTopicNfc => 'بطاقات NFC الذكية';

  @override
  String get archTopicKeystore => 'تسجيل الدخول الآمن';

  @override
  String get archTopicState => 'حالة التطبيق';

  @override
  String get archTopicTelemetry => 'الأجهزة القابلة للارتداء';

  @override
  String get archTopicDesignSystem => 'أنظمة التصميم';

  @override
  String get archTopicMediaIsolates => 'معالجة الوسائط والبث';

  @override
  String get archTopicGeoSafety => 'تتبّع GPS وبث WebRTC';

  @override
  String get archTopicPerfObservability => 'قياس الأداء والاختبارات';

  @override
  String get uiReadCaseStudy => 'قراءة دراسة الحالة';

  @override
  String get natHealthCardTitle => 'مشاريع الرعاية الصحية';

  @override
  String get natHealthCardProjects =>
      'E-Health Gate وNatRing وIrisGuard ونظام متابعة شكاوى شركات التأمين.';

  @override
  String get projectNameNatHealth => 'مطالبات E-Health Gate';

  @override
  String get projectNameEskadenia => 'تطبيقات المستشفيات والجامعات';

  @override
  String get projectNameSolutions => 'مكافآت الولاء وقصص الفيديو';

  @override
  String get projectNameFais => 'الدفع وبثّ التمارين';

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
  String get coverWorkedAtLabel => 'عملت لدى';

  @override
  String get heroFactPermitLabel => 'تصريح العمل';

  @override
  String get heroFactLanguagesLabel => 'اللغات';

  @override
  String get heroFactLanguagesValue => 'الإنجليزية (مهنية)، العربية (لغة أم)';

  @override
  String get heroFactStudyLabel => 'الدراسة';

  @override
  String get aboutTitle => 'نبذة';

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
      'انتظر المرضى بينما أعاد الموظفون إدخال بيانات التأمين.';

  @override
  String get projectSystemNatHealth =>
      'يتصل Flutter بكود Kotlin وSwift عبر واجهة موحّدة لقراءة البطاقات.';

  @override
  String get projectRoleNatHealth =>
      'قدت دمج تقنية NFC في الوصفات الطبية والتحاليل والمطالبات.';

  @override
  String get projectProblemEskadenia =>
      'أبطأت السجلات الطبية وقوائم الطلاب الطويلة الأجهزة اللوحية القديمة.';

  @override
  String get projectSystemEskadenia =>
      'تُحمّل القوائم الصفوف الظاهرة أولًا وتعيد استخدام السجلات المخزّنة مؤقتًا.';

  @override
  String get projectRoleEskadenia =>
      'حلّلت أداء الشاشات البطيئة وأعدت بناء كل ميزة على حدة.';

  @override
  String get projectProblemSolutions =>
      'احتاج موظفو الصندوق إلى مسح سريع للرموز. وكان رفع الصور الكبيرة يجمّد الكاميرا أحيانًا.';

  @override
  String get projectSystemSolutions =>
      'يتشارك التطبيقان مكوّنات Flutter، ويُستأنف رفع الصور بعد عودة الاتصال.';

  @override
  String get projectRoleSolutions =>
      'طوّرت ماسح القسائم ونقلت معالجة الصور إلى الخلفية.';

  @override
  String get projectProblemFais =>
      'قد يخفي انقطاع الاتصال نجاح الدفع أو يوقف بثّ التمرين.';

  @override
  String get projectSystemFais =>
      'تستخدم المحاولات مفتاح الدفع نفسه ويتكيّف التخزين المؤقت للفيديو مع سرعة الشبكة.';

  @override
  String get projectRoleFais =>
      'جعلت إعادة محاولة الدفع آمنة وحافظت على تشغيل صوت التمرين عند قفل الشاشة.';

  @override
  String engTiers(int count) {
    return '$count طبقات';
  }

  @override
  String get aboutStoryShort =>
      'منذ عام 2021، أُطوّر تطبيقات للصحة والتعليم والتجارة. واليوم أربط الهواتف ببطاقات التأمين الصحي والخواتم الذكية.';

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
  String get workLiveDemoBadge => 'مباشر';

  @override
  String get workHeaderSubtitle => 'دراسات حالة وتجربة تفاعلية ومشروع تخرّج';

  @override
  String get studyDiscussProject => 'ناقش مشروعاً مشابهاً';

  @override
  String get engTraceRequest => 'الطلب';

  @override
  String get engTraceRecovery => 'الاسترداد';

  @override
  String get engExpandAll => 'توسيع الكل';

  @override
  String get engCollapseAll => 'طيّ الكل';

  @override
  String get quickProfileSummaryTab => 'الملخّص';

  @override
  String get quickProfileCvTab => 'معاينة السيرة';

  @override
  String get quickProfileEducation => 'التعليم';

  @override
  String get quickProfileCertifications => 'الشهادات';

  @override
  String get raqibEyebrow => 'مشروع تخرّج Android';

  @override
  String get raqibUniversity => 'جامعة الحسين بن طلال · 2021';

  @override
  String get raqibTitle => 'رقيب جو (RaqibJo)';

  @override
  String get raqibDesc =>
      'تطبيق أمان عائلي ورقابة أبوية لنظام Android يجمع تتبّع GPS لحظي، وتنبيهات الخروج عن النطاق الآمن، واستغاثة SOS بضغطة واحدة مع المحادثة والفيديو.';

  @override
  String get raqibFrameBadge => 'مشروع تخرّج';

  @override
  String get raqibEduAction => 'اقرأ دراسة حالة مشروع التخرّج RaqibJo';

  @override
  String get studyRaqibIntro =>
      'طوّرت RaqibJo لمشروع تخرّجي ليتمكّن أفراد العائلة من مشاركة مواقعهم وطلب المساعدة في تطبيق Android واحد.';

  @override
  String get studyRaqibChallenge =>
      'كان يجب أن يستمر تحديث الموقع وإرسال تنبيهات الطوارئ حتى عند إطفاء الشاشة.';

  @override
  String get studyRaqibBuilt =>
      'ربطت خدمة تحديد الموقع بخريطة للنطاق الآمن وزر استغاثة ومحادثات ومكالمات فيديو.';

  @override
  String get studyRaqibResult =>
      'أصبح بإمكان الأهل معرفة موقع الطفل وتلقّي تنبيه عند مغادرة النطاق الآمن والاستجابة لنداء استغاثة.';

  @override
  String get studyRaqibOutcome1 =>
      'أمكن للأهل والأبناء تسجيل الدخول بصلاحيات منفصلة مع بقاء الحسابات مرتبطة كعائلة.';

  @override
  String get studyRaqibOutcome2 =>
      'استطاع الأهل تحديد منطقة آمنة على الخريطة وتلقّي تنبيه عند مغادرة الطفل لها.';

  @override
  String get studyRaqibOutcome3 =>
      'استطاع الأطفال إرسال استغاثة بلمسة واحدة، والتواصل مع العائلة عبر الدردشة أو المكالمات الصوتية والمرئية.';

  @override
  String get workBandClientEyebrow => '01 · أنظمة إنتاجية للشركات';

  @override
  String get workBandIndependentEyebrow => '02 · نموذج تفاعلي ومشروع تخرّج';

  @override
  String get projectNameNatRing => 'تطبيق الخاتم الذكي NatRing';

  @override
  String get projectOutcomeNatRing =>
      'أصبح بإمكان المستخدمين متابعة تخطيط القلب مباشرةً لمدة 30 ثانية ومراجعة مراحل النوم.';

  @override
  String get raqibPreviewHeader => 'بنية الأمان والقياس اللحظي';

  @override
  String get commandPaletteTitle => 'انتقال سريع';

  @override
  String get commandPaletteHint =>
      'ابحث عن الأقسام أو دراسات الحالة أو الإجراءات...';

  @override
  String get commandPaletteTrigger => 'بحث';

  @override
  String get commandPaletteEmpty => 'لا توجد عناصر مطابقة.';

  @override
  String get commandPaletteShortcut => 'لوحة الأوامر والانتقال السريع';

  @override
  String get commandPaletteCategorySections => 'الأقسام';

  @override
  String get commandPaletteCategoryStudies => 'دراسات الحالة والأعمال';

  @override
  String get commandPaletteCategoryActions => 'الإجراءات';
}
