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
  String get keyboardHintArrows => 'التمرير لأعلى أو لأسفل';

  @override
  String get keyboardHintHome => 'القسم الأول';

  @override
  String get keyboardHintEnd => 'القسم الأخير';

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
  String get footerRightsReserved => '© 2027 عبدالله الحياري';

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
  String get skillsHeaderTitle => 'المهارات';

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
  String get studyNext => 'اقرأ أيضًا';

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
  String get studyChooseChapter => 'اختر قسمًا';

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
  String get workBandClientEyebrow => 'أنظمة إنتاجية للشركات';

  @override
  String get workBandIndependentEyebrow => 'نموذج تفاعلي ومشروع تخرّج';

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

  @override
  String get studyNatProblem1 =>
      'قبل تطبيق E-Health Gate، كان موظفو العيادات والصيدليات يعيدون إدخال بيانات التأمين يدويًا من القسائم الورقية، بينما ينتظر المريض لحين التحقق من الوصفة الطبية أو طلب الموافقة على الفحص.';

  @override
  String get studyNatProblem2 =>
      'كان لا بد من أن يعمل التحقق نفسه عبر شاشات التشخيص والمختبر والأشعة والصيدلية على Android وiOS، مع العلم أن سحب البطاقة قبل انتهاء القراءة قد يقطع أياً من هذه العمليات.';

  @override
  String get studyRingProblem1 =>
      'تطلّب تطبيق NatRing رسم تخطيط قلب مباشر لمدة 30 ثانية بالتوازي مع حفظ القراءات القادمة من خاتم البلوتوث، إذ إن كتابة كل حزمة على حدة كانت تهدّد استقرار الموجة.';

  @override
  String get studyRingProblem2 =>
      'قد ينقطع اتصال البلوتوث في منتصف القراءة، لذا احتجت إلى معالجة إعادة الاتصال والتخزين المشفّر دون تعطيل العرض المباشر.';

  @override
  String get studyNatArchIntro =>
      'يمرّر Kotlin وSwift بيانات البطاقة إلى Flutter عبر قنوات المنصّة. وتوقّع مفاتيح الجهاز كل مطالبة قبل إرسالها عبر HTTPS، بينما يتولّى WorkManager مهام الخلفية وتتحقّق فحوصات البدء من تحميل كل وحدة بعد اعتمادياتها.';

  @override
  String get studyNatCh1Title => 'بروتوكول ISO-7816 APDU';

  @override
  String get studyNatCh1S1Layer => 'العتاد';

  @override
  String get studyNatCh1S1Title => 'أوامر APDU المباشرة ومسارات E-Health Gate';

  @override
  String get studyNatCh1S1Body =>
      'بنيت NFCCardReader حول ثلاثة أوامر ISO-7816؛ حيث يختار القارئ التطبيق، ويتحقّق من رمز PIN، ثم يقرأ البيانات. ويعيد Kotlin وSwift النتيجة إلى Flutter في شاشات الوصفات والمختبر والأشعة والعلاج الطبيعي والصيدلية والمطالبات.';

  @override
  String get studyNatCh1S2Layer => 'الأمان';

  @override
  String get studyNatCh1S2Title => 'التوقيع المرتبط بعتاد الجهاز';

  @override
  String get studyNatCh1S2Body =>
      'أبقيت المفاتيح الخاصة داخل Android Keystore أو iOS Secure Enclave. وتُنتج كل قراءة رمزًا موقّعًا مرتبطًا بالجهاز لتتحقّق الخدمة من مصدر المطالبة.';

  @override
  String get studyNatCh1S3Layer => 'الاعتمادية';

  @override
  String get studyNatCh1S3Title => 'المعالجة عند سحب البطاقة مبكرًا';

  @override
  String get studyNatCh1S3Body =>
      'إذا أُبعدت البطاقة عن القارئ في منتصف الأمر، تنتهي مهلة الانتظار، ويُعيد التطبيق مزامنة حالته ثم يكرّر التبادل المنقطع.';

  @override
  String get studyRingArchIntro =>
      'يرسل NatRing قراءات البلوتوث إلى TelemetryBloc للعرض المباشر، بينما يحفظ كاتب موحّد الدفعات المشفّرة كل ثانيتين ليبقى تخطيط القلب متحركًا أثناء الكتابة في التخزين.';

  @override
  String get studyNatCh2Title => 'القياس اللحظي في NatRing وتدفق TelemetryBloc';

  @override
  String get studyNatCh2S1Layer => 'الاستيعاب';

  @override
  String get studyNatCh2S1Title => 'تجميع الكتابة في SQLCipher (ADR-0001)';

  @override
  String get studyNatCh2S1Body =>
      'يجمع VitalsIngestionService القراءات لمدة ثانيتين، ويحوّل TelemetryMapper الحزم إلى قياسات، ثم يلتزم كاتب منفرد بحفظ كل دفعة في SQLCipher. ويتيح علم بناء خاص التراجع عن التغيير بسرعة.';

  @override
  String get studyNatCh2S2Layer => 'المؤشرات الحيوية';

  @override
  String get studyNatCh2S2Title =>
      'تخطيط قلب 30 ثانية والتمارين والتصدير الطبي FHIR';

  @override
  String get studyNatCh2S2Body =>
      'يفحص التطبيق جودة الإشارة خلال تخطيط قلب مدته 30 ثانية ويميز بين النظم الجيبي والرجفان الأذيني والحالات غير المصنفة، كما يتابع نبض القلب وتشبع الأكسجين وتقلب النبض والنوم و12 نمط تمرين مع التصدير بصيغ PDF وCSV وFHIR.';

  @override
  String get studyNatCh2S3Layer => 'التوحيد';

  @override
  String get studyNatCh2S3Title => 'توحيد مسارات القياس على مراحل (ADR-0004)';

  @override
  String get studyNatCh2S3Body =>
      'كانت القياسات عند الطلب والتحديثات المستمرة عبر البلوتوث تسلك مسارين منفصلين، فنقلتهما تدريجيًا إلى TelemetryBloc لنتمكن من اختبار كل خطوة على حدة.';

  @override
  String get studyNatCh3Title => 'المزامنة الخلفية وحوكمة البنية';

  @override
  String get studyNatCh3S1Layer => 'المزامنة الخلفية';

  @override
  String get studyNatCh3S1Title => 'تشفير SQLCipher ومهام WorkManager';

  @override
  String get studyNatCh3S1Body =>
      'يشفّر SQLCipher البيانات المحلية بمعيار AES-256، بينما يتولى WorkManager وBGTaskScheduler فحوصات الحالة وتجديد الرموز والمزامنة المجدولة مع زيادة فواصل إعادة المحاولة عند الفشل.';

  @override
  String get studyNatCh3S2Layer => 'الحوكمة';

  @override
  String get studyNatCh3S2Title =>
      'واجهة داكنة وقوالب AppScreen الموحّدة (ADR-0003)';

  @override
  String get studyNatCh3S2Body =>
      'وحّدت الشاشات عبر قوالب AppScreen وأضفت فحوصات آلية في التكامل المستمر، وتعتمد لوحة المتابعة المكوّنات نفسها للقراءات والجاهزية والمراحل، مع فحص ترتيب الاعتماديات عند الإقلاع.';

  @override
  String get studyNatCh3S3Layer => 'إتاحة الوصول والاختبار';

  @override
  String get studyNatCh3S3Title =>
      'تقليل الحركة في ECG واختبارات محاكاة العتاد (ADR-0002)';

  @override
  String get studyNatCh3S3Body =>
      'استخدمت قناة NFC وهمية لاختبار انقطاع القراءة، كما يحترم عرض تخطيط القلب تفضيل تقليل الحركة ويحصر إعادة الرسم في مسار الموجة المتغير فقط، مع استبعاد AppLogger للبيانات الشخصية.';

  @override
  String get studyEskProblem1 =>
      'واجه الطبيب الذي يفتح نتيجة مختبر ومشرف الجامعة الذي يراجع قائمة الطلبة التأخير نفسه؛ فقد كانت القوائم الطويلة تتقطّع عند التمرير، وعلى الأجهزة اللوحية القديمة في الأقسام كان استهلاك الذاكرة يتراكم حتى يتعطّل التطبيق.';

  @override
  String get studyEskProblem2 =>
      'في تطبيقات Flutter القائمة، كانت الشاشات تعتمد مباشرةً على نماذج قاعدة البيانات، فكان أي تغيير في تنسيق بيانات مشترك قد يعطّل شاشة لا علاقة لها بالأمر. وكان علينا استبدال تلك الاعتماديات مع استمرار عمل التطبيقات في الميدان.';

  @override
  String get studyEskRole1 =>
      'قدت إعادة هيكلة Flutter عبر شاشات المستشفيات والعيادات والمختبرات والأشعة والصيدليات، إضافةً إلى تطبيقات المدارس والجامعات ومراكز التدريب.';

  @override
  String get studyEskRole2 =>
      'استخدمت Flutter DevTools وAndroid Profiler لاكتشاف تسرب الذاكرة وإعادة الرسم غير الضرورية على أجهزة الأقسام اللوحية.';

  @override
  String get studyEskRole3 =>
      'نقلت كل ميزة تباعًا إلى حزمة مستقلة تضم نموذج عرض واستجابات API محددة الأنواع وذاكرة مؤقتة، مما أتاح للفرق الاستمرار في إطلاق التحديثات أثناء الترحيل.';

  @override
  String get studyEskArchIntro =>
      'تستمع الواجهات إلى نماذج العرض عبر التدفقات وValueNotifiers. ويتولى المستودع كل طلب بالقراءة من الذاكرة المؤقتة المحلية أو استدعاء خدمة REST، كما يتيح محدد الخدمات استبدال المستودع بمحاكي في الاختبارات دون تعديل الشاشة.';

  @override
  String get studyEskCh1Title => 'استخراج الحزم المعيارية';

  @override
  String get studyEskCh1S1Layer => 'التدقيق';

  @override
  String get studyEskCh1S1Title => 'رسم خريطة الاعتماديات';

  @override
  String get studyEskCh1S1Body =>
      'حدّدت الاعتماديات الدائرية والحالة المشتركة قبل فصل المزايا السريرية كالصيدلية والأشعة عن شاشات الإدارة.';

  @override
  String get studyEskCh1S2Layer => 'فك الارتباط';

  @override
  String get studyEskCh1S2Title => 'حزمة مستقلة لكل ميزة';

  @override
  String get studyEskCh1S2Body =>
      'أصبحت كل ميزة حزمة Dart بواجهة عامة صغيرة، بينما تولّت حزمة مشتركة المصادقة والشبكة والتنسيق والتخزين.';

  @override
  String get studyEskCh1S3Layer => 'الحقن البرمجي';

  @override
  String get studyEskCh1S3Title => 'محدّد الخدمات والمستودعات';

  @override
  String get studyEskCh1S3Body =>
      'وضعت عميل REST خلف طبقة مستودع، فتمكنت الاختبارات من تمرير مستودع وهمي وتشغيل ميزة واحدة دون إقلاع التطبيق كاملًا.';

  @override
  String get studyEskCh2Title => 'عرض الشاشات عالية الكثافة';

  @override
  String get studyEskCh2S1Layer => 'نطاق العرض';

  @override
  String get studyEskCh2S1Title => 'قوائم CustomScrollView والتحميل الكسول';

  @override
  String get studyEskCh2S1Body =>
      'استبدلت القوائم المتداخلة بـ CustomScrollView وSliverList، لتُبنى صفوف الجداول أو نتائج المختبر أو المواد الدراسية عند دخولها نطاق الرؤية فقط.';

  @override
  String get studyEskCh2S2Layer => 'التخزين المؤقت';

  @override
  String get studyEskCh2S2Title => 'تخزين ثنائي المستوى ومنع تكرار الاستعلام';

  @override
  String get studyEskCh2S2Body =>
      'يتحقق التطبيق أولًا من ذاكرة سريعة ثم من قاعدة SQLite مفهرسة، فتتجنّب عمليات البحث المتكررة للأطباء والأدوية والدرجات طلبًا إضافيًا عبر الشبكة.';

  @override
  String get studyEskCh2S3Layer => 'الرسم';

  @override
  String get studyEskCh2S3Title => 'تقليل كلفة الرسم والقص';

  @override
  String get studyEskCh2S3Body =>
      'أزلت طبقات الشفافية والقص غير الضرورية، وعزلت الترويسات الثابتة عبر RepaintBoundary عن عمل كل إطار تمرير، فحافظت الجداول الطبية الكثيفة على 60 إطارًا في الثانية.';

  @override
  String get studyEskCh3Title => 'معالجة الأخطاء';

  @override
  String get studyEskCh3S1Layer => 'الشبكة';

  @override
  String get studyEskCh3S1Title => 'معترضات الشبكة';

  @override
  String get studyEskCh3S1Body =>
      'أضفت مهل انتظار وتجديدًا للرموز وإعادة محاولة بفواصل متزايدة للتعامل مع ضعف تغطية Wi-Fi في أجنحة المستشفيات.';

  @override
  String get studyEskCh3S2Layer => 'التحقق';

  @override
  String get studyEskCh3S2Title => 'عقود API محددة الأنواع';

  @override
  String get studyEskCh3S2Body =>
      'تتحقق نماذج Dart المولّدة من صحة الاستجابات قبل وصولها إلى الشاشة، فيتمكّن المستودع من الإبلاغ عن أي حقل غير صالح دون فشل الواجهة أثناء العرض.';

  @override
  String get studyEskCh3S3Layer => 'التشخيص';

  @override
  String get studyEskCh3S3Title => 'تقارير الأعطال والسجلات';

  @override
  String get studyEskCh3S3Body =>
      'تضمّن تقارير الأعطال تسلسل الأحداث التي سبقت الفشل، مما أتاح تتبع مشكلات لا تظهر إلا بعد ساعات من التشغيل المتواصل.';

  @override
  String get studySolProblem1 =>
      'يقدّم المتسوق قسيمة عند الصندوق، ويحتاج المحاسب إلى مسحها والتحقق من صلاحيتها حتى مع ضعف التغطية في المتجر، كما يحتاج كل تاجر إلى هويته البصرية الخاصة على الهواتف والأجهزة اللوحية.';

  @override
  String get studySolProblem2 =>
      'واجه التطبيق الثاني عنق زجاجة مختلفًا؛ إذ قد يتجمّد عرض الكاميرا أثناء تصوير قصة على الهواتف المتوسطة، وقد يستنفد رفع عدة صور عالية الدقة الذاكرة، ومع ذلك كان على التطبيقين الإطلاق في موعدهما.';

  @override
  String get studySolRole1 =>
      'طوّرت مسح الباركود ورموز QR للقسائم مع حفظ المكافآت في تخزين محلي مشفّر لاستخدامها عند انقطاع الاتصال.';

  @override
  String get studySolRole2 =>
      'بنيت معاينة الكاميرا وضوابط الفلاش، ونقلت ضغط الصور وتنظيف البيانات الوصفية خارج الخيط الرئيسي، وأضفت الرفع القابل للاستئناف نحو S3.';

  @override
  String get studySolRole3 =>
      'أنشأت عناصر Flutter مشتركة ونماذج REST محددة الأنواع، ليتمكن التجار من تغيير الهوية البصرية دون إعادة بناء التطبيق.';

  @override
  String get studySolArchIntro =>
      'ترسل الكاميرا الإطارات الخام عبر قناة المنصة، وتتولّى عُزَل الخلفية تحجيم الصور وإضافة العلامة المائية وترميزها بينما تبقى الواجهة سريعة الاستجابة. وفي تطبيق الولاء لا يُعاد بناء إلا العناصر المرتبطة برمز الهوية المتغيّر.';

  @override
  String get studySolCh1Title => 'ضغط الصور في الخلفية ومسار الكاميرا';

  @override
  String get studySolCh1S1Layer => 'الكاميرا';

  @override
  String get studySolCh1S1Title => 'معاينة كاميرا مسرّعة بالعتاد';

  @override
  String get studySolCh1S1Body =>
      'ربطت المعاينة بمتحكم الكاميرا وأضفت التركيز باللمس وقفل التعرض والتحكم بالفلاش للتصوير في الإضاءة المنخفضة.';

  @override
  String get studySolCh1S2Layer => 'العُزَل';

  @override
  String get studySolCh1S2Title => 'الترميز داخل Dart isolate';

  @override
  String get studySolCh1S2Body =>
      'تصحّح عزلة Dart في الخلفية اتجاه الصورة وتغيّر أبعادها وترمّزها بصيغة JPEG، بينما تظل شاشة الكاميرا سلسة أثناء التنفيذ.';

  @override
  String get studySolCh1S3Layer => 'الرفع';

  @override
  String get studySolCh1S3Title => 'رفع مباشر مجزّأ إلى S3';

  @override
  String get studySolCh1S3Body =>
      'يرفع التطبيق الصور مباشرةً إلى S3 على أجزاء عبر روابط موقّعة مسبقًا، فلا يضيع عند انقطاع الشبكة سوى الجزء غير المكتمل.';

  @override
  String get studySolCh2Title => 'نظام التصميم المتعدد والولاء التجاري';

  @override
  String get studySolCh2S1Layer => 'الرموز';

  @override
  String get studySolCh2S1Title => 'سمات مرنة لكل تاجر وقت التشغيل';

  @override
  String get studySolCh2S1Body =>
      'توفّر إعدادات التاجر الألوان وأحجام الخطوط وانحناءات الحواف وقت التشغيل، فتُحدّث المكوّنات المتأثرة فقط عند تبديل الهوية.';

  @override
  String get studySolCh2S2Layer => 'الباركود';

  @override
  String get studySolCh2S2Title => 'مسح الباركود ورموز QR';

  @override
  String get studySolCh2S2Body =>
      'تقرأ الكاميرا رمز القسيمة وتتحقّق من مجموع التدقيق محليًا، ليتمكّن المحاسب من مسح القسيمة واستبدالها في أقل من 300 ملّي ثانية.';

  @override
  String get studySolCh2S3Layer => 'التخزين';

  @override
  String get studySolCh2S3Title => 'حفظ القسائم للعمل دون اتصال';

  @override
  String get studySolCh2S3Body =>
      'يحفظ التطبيق المكافآت المكتسبة ورموز الباركود في تخزين محلي مشفّر لتستمر عملية الاستبدال عند انقطاع الشبكة داخل المتجر.';

  @override
  String get studySolCh3Title => 'تحسين الأداء وصقل الواجهة';

  @override
  String get studySolCh3S1Layer => 'الرسم';

  @override
  String get studySolCh3S1Title => 'تحسين ذاكرة خلاصة القصص';

  @override
  String get studySolCh3S1Body =>
      'حدّدت عدد الصور المحتفظ بها في الذاكرة ضمن الخلاصة وبنيت بطاقات القصص عند اقترابها من مجال الرؤية فقط.';

  @override
  String get studySolCh3S2Layer => 'الحركة';

  @override
  String get studySolCh3S2Title => 'استجابة الإيماءات';

  @override
  String get studySolCh3S2Body =>
      'تؤكّد الحركات الموجزة والاهتزاز اللمسي لحظة استبدال القسيمة أو الإعجاب بقصة أو قلب بطاقة المكافآت.';

  @override
  String get studySolCh3S3Layer => 'الحوكمة';

  @override
  String get studySolCh3S3Title => 'مكتبة مكوّنات مشتركة';

  @override
  String get studySolCh3S3Body =>
      'اعتمد الفريقان الأزرار والحقول واللوائح والتنبيهات نفسها، مما مكّننا من شحن أي إصلاح مرة واحدة للجميع.';

  @override
  String get studyFaisProblem1 =>
      'في شركة Future Advanced Internet Solutions (FuAIS)، كان المتسوّق قد يُتم الدفع بنجاح ثم يفقد الاتصال قبل ظهور شاشة التأكيد، مما يجعل إعادة المحاولة معرّضة لخصم ثانٍ أو إضاعة الطلب عند مغادرة التطبيق.';

  @override
  String get studyFaisProblem2 =>
      'أما أثناء متابعة التمارين، فكان قفل الهاتف قد يوقف الصوت، كما قد يؤدي هبوط سرعة الشبكة المفاجئ إلى تعثّر الفيديو في منتصف التمرين.';

  @override
  String get studyFaisRole1 =>
      'ربطت شاشات الدفع في Flutter وAndroid الأصلي بواجهات الدفع البرمجية، وحفظت كل طلب محليًا مع إعادة استخدام مفتاح الدفع نفسه عند المحاولات اللاحقة.';

  @override
  String get studyFaisRole2 =>
      'طوّرت مزايا بث WebRTC لتطبيق اللياقة البدنية، مع تكييف التخزين المؤقت حسب سرعة الاتصال واستخدام خدمة خلفية على Android لاستمرار الصوت.';

  @override
  String get studyFaisRole3 =>
      'طابقت تقارير الأعطال مع سجلات الخادم وتوقيتات التشغيل لكشف حالات الفشل التي لا تظهر إلا في بيئة الإنتاج.';

  @override
  String get studyFaisArchIntro =>
      'يحفظ مسار الدفع كل انتقال حالة في SQL محلي لتتمكن الطلبات المتوقفة من الاستئناف، بينما يتواصل Flutter في البث مع واجهات الصوت والفيديو الأصلية على Android ويتكيّف المخزن المؤقت مع تغيّر سرعة الشبكة.';

  @override
  String get studyFaisCh1Title => 'مسار الدفع ومفاتيح منع التكرار';

  @override
  String get studyFaisCh1S1Layer => 'النزاهة';

  @override
  String get studyFaisCh1S1Title => 'مفاتيح عدم التكرار المولّدة على الجهاز';

  @override
  String get studyFaisCh1S1Body =>
      'يولّد التطبيق معرّف UUID لكل دفعة جديدة، وإذا انتهت مهلة الاستجابة تحمل إعادة المحاولة المعرّف الأصلي نفسه ليتعرّف الخادم على العملية.';

  @override
  String get studyFaisCh1S2Layer => 'آلة الحالة';

  @override
  String get studyFaisCh1S2Title => 'توجيه متوقّع لمراحل الشراء';

  @override
  String get studyFaisCh1S2Body =>
      'نمذجت السلة والتوصيل والدفع والتأكيد كحالات منفصلة، فلا يمكن أثناء انتظار الدفع بدء عملية شراء ثانية بالخطأ.';

  @override
  String get studyFaisCh1S3Layer => 'الثبات';

  @override
  String get studyFaisCh1S3Title => 'حفظ الطلبات محليًا أولًا';

  @override
  String get studyFaisCh1S3Body =>
      'يخزّن التطبيق السلة والطلب في SQLite قبل إرسال الطلب، فإذا أوقف نظام Android العملية يستطيع الدفع متابعة الطلب نفسه.';

  @override
  String get studyFaisCh2Title => 'بث الوسائط دون توقّف';

  @override
  String get studyFaisCh2S1Layer => 'دورة الحياة';

  @override
  String get studyFaisCh2S1Title => 'خدمة الواجهة الأمامية والتركيز الصوتي';

  @override
  String get studyFaisCh2S1Body =>
      'استخدمت خدمة واجهة أمامية وإشعار تشغيل ومستمعًا لتركيز الصوت لإبقاء البث شغالًا عند تبديل التطبيق أو قفل الشاشة.';

  @override
  String get studyFaisCh2S2Layer => 'التخزين المؤقت';

  @override
  String get studyFaisCh2S2Title => 'مخزن مؤقت متكيّف';

  @override
  String get studyFaisCh2S2Body =>
      'يقدّر المشغّل سرعة الاتصال من التحميلات الحديثة، ويضبط سعة المخزن للصوت والفيديو مع تغيّر السرعة لتجنب التقطّع.';

  @override
  String get studyFaisCh2S3Layer => 'القياس';

  @override
  String get studyFaisCh2S3Title => 'رصد جودة التشغيل';

  @override
  String get studyFaisCh2S3Body =>
      'تتبّعت زمن بدء التشغيل ومعدل البت ونفاد المخزن المؤقت، وساعدت هذه القياسات في عزل اختناقات الشبكة وضبط تسليم المحتوى.';

  @override
  String get studyFaisCh3Title => 'الفرز والتحليل المبني على البيانات';

  @override
  String get studyFaisCh3S1Layer => 'المراقبة';

  @override
  String get studyFaisCh3S1Title => 'معترضات الشبكة';

  @override
  String get studyFaisCh3S1Body =>
      'سجّلت أزمنة الاستجابة وأحجام الحمولة ورموز الحالة لاكتشاف نقاط النهاية البطيئة قبل أن يبلّغ العملاء عنها.';

  @override
  String get studyFaisCh3S2Layer => 'التشخيص';

  @override
  String get studyFaisCh3S2Title => 'تحديد السبب الجذري';

  @override
  String get studyFaisCh3S2Body =>
      'طابقت تقارير الأعطال مع سجلات الخادم لرصد الحالات التي فسّر فيها التطبيق والخدمات الأقدم الاستجابة نفسها بشكل مختلف.';

  @override
  String get studyFaisCh3S3Layer => 'الكفاءة';

  @override
  String get studyFaisCh3S3Title => 'تحليل أسرع لبيانات JSON';

  @override
  String get studyFaisCh3S3Body =>
      'فككت حقول الدليل البرمجي بحسب ما تحتاجه الشاشة فعليًا، فانخفض استهلاك الذاكرة في نتائج البحث الكبيرة.';

  @override
  String get studyRaqibShareTitle => 'RaqibJo — مشروع تخرّج Android';

  @override
  String get studyRaqibProblem1 =>
      'في مشروع تخرّجي بهندسة البرمجيات في جامعة الحسين بن طلال، صمّمت تطبيق RaqibJo حول استجابة العائلة للتنبيهات؛ ليتمكن الأهل من فحص الخريطة ومعرفة خروج الطفل عن النطاق الآمن وبدء محادثة أو مكالمة فيديو داخل التطبيق نفسه.';

  @override
  String get studyRaqibProblem2 =>
      'كان لا بد من استمرار تحديث الموقع حتى عند إطفاء الشاشة عبر خدمة خلفية بإشعار دائم، مع مزامنة عضوية العائلة ورموز الإشعارات وحدود الأمان والرسائل بين الجهازين.';

  @override
  String get studyRaqibRole1 =>
      'طوّرت تطبيق Android الأصلي بلغة Java بالكامل، بدءًا من التسجيل وربط العائلة وصولًا إلى مشاركة الموقع المباشر.';

  @override
  String get studyRaqibRole2 =>
      'ربطت خدمة GPS الخلفية بـ Firebase، وبنيت الخريطة الحية ونطاق الأمان القابل للتعديل وفحص الحدود داخل MapsActivity.';

  @override
  String get studyRaqibRole3 =>
      'أضفت تنبيهات استغاثة SOS بلمسة واحدة ومحادثات العائلة والمكالمات الصوتية والمرئية باستخدام PeerJS وWebRTC.';

  @override
  String get studyRaqibArchIntro =>
      'بعد التحقق من البريد الإلكتروني، يحفظ Firestore دور كل فرد ومعرّف العائلة، بينما يحافظ Firebase Realtime Database على مزامنة الإحداثيات ونصف قطر الأمان ورموز الإشعارات ومحادثة العائلة.';

  @override
  String get studyRaqibCh1Title => 'تتبّع GPS في الواجهة الأمامية وربط العائلة';

  @override
  String get studyRaqibCh1S1Layer => 'الهوية والأدوار';

  @override
  String get studyRaqibCh1S1Title => 'ربط حسابات الأهل والأبناء';

  @override
  String get studyRaqibCh1S1Body =>
      'يقسّم التسجيل الحسابات إلى دور ولي الأمر ودور الطفل مع التحقق البريدي عبر Firebase Authentication وربط المستندات في Firestore عبر معرّف العائلة المشترك parentid.';

  @override
  String get studyRaqibCh1S2Layer => 'الموقع';

  @override
  String get studyRaqibCh1S2Title => 'خدمة موقع دائمة في الخلفية';

  @override
  String get studyRaqibCh1S2Body =>
      'شغّلت LocationServices على قناة NotificationChannel مخصّصة باستخدام FusedLocationProviderClient بدقة عالية لضمان استمرار التحديثات أثناء التنقل في الخلفية.';

  @override
  String get studyRaqibCh1S3Layer => 'المزامنة الحية';

  @override
  String get studyRaqibCh1S3Title => 'مسارات محدّدة في Realtime Database';

  @override
  String get studyRaqibCh1S3Body =>
      'تُنشر إحداثيات الطفل الحية ضمن شجرة العائلة التابعة لولي الأمر لتعكس أجهزة الأهل الحركة فور وصول التحديثات.';

  @override
  String get studyRaqibCh2Title => 'خرائط Google ونطاق الأمان والتنبيهات';

  @override
  String get studyRaqibCh2S1Layer => 'العرض الخرائطي';

  @override
  String get studyRaqibCh2S1Title => 'خريطة هجينة ودائرة أمان مرئية';

  @override
  String get studyRaqibCh2S1Body =>
      'أعددت خرائط Google بالعرض القمري الهجين وعلامات لكل فرد، مع دائرة حمراء نصف شفافة يتغيّر حجمها ديناميكيًا وفق نصف القطر بالكيلومترات.';

  @override
  String get studyRaqibCh2S2Layer => 'التحكّم';

  @override
  String get studyRaqibCh2S2Title => 'ضبط النطاق لحسابات الأهل فقط';

  @override
  String get studyRaqibCh2S2Body =>
      'قصرت عنصر اختيار نصف قطر الأمان في الواجهة على حسابات الأهل مع مزامنة القيمة المختارة عبر Firebase Realtime Database.';

  @override
  String get studyRaqibCh2S3Layer => 'الرصد';

  @override
  String get studyRaqibCh2S3Title => 'حساب المسافة السطحية عبر الحدود';

  @override
  String get studyRaqibCh2S3Body =>
      'تُقاس المسافة السطحية بالمتر بين إحداثيات الأهل والطفل مقارنةً بنصف القطر المفعّل مع إرسال إشعار فوري عالي الأولوية عند تجاوز الحدود.';

  @override
  String get studyRaqibCh3Title =>
      'تنبيهات SOS ومحادثة العائلة ومكالمات WebRTC';

  @override
  String get studyRaqibCh3S1Layer => 'نداء الاستغاثة';

  @override
  String get studyRaqibCh3S1Title => 'إرسال فوري لإشعارات العائلة';

  @override
  String get studyRaqibCh3S1Body =>
      'يجلب Help_Press رموز FCM المسجّلة للعائلة تحت عقدة ولي الأمر (باستثناء المرسل) ويرسل إشعارات Firebase Cloud Messaging عالية الأولوية تظهر فورًا على شاشات القفل.';

  @override
  String get studyRaqibCh3S2Layer => 'المراسلة';

  @override
  String get studyRaqibCh3S2Title => 'غرفة محادثة العائلة ومشاركة الصور';

  @override
  String get studyRaqibCh3S2Body =>
      'نفّذت المراسلة الجماعية في ChatRoom عبر مستمعي Firebase Realtime Database ومحوّلات قوائم مخصّصة والتقاط الصور عبر FileProvider ورفعها إلى Firebase Storage.';

  @override
  String get studyRaqibCh3S3Layer => 'الصوت والفيديو';

  @override
  String get studyRaqibCh3S3Title => 'جسر مكالمات PeerJS عبر WebRTC';

  @override
  String get studyRaqibCh3S3Body =>
      'بنيت جسر WebView JavascriptInterface لتشغيل بث فيديو PeerJS المحلي والبعيد مع أزرار كتم الميكروفون وإغلاق الكاميرا الأصلية.';

  @override
  String get skillTierPrimary => 'إتقان أساسي';

  @override
  String get skillTierProduction => 'استخدام إنتاجي يومي';

  @override
  String get skillTierFoundations => 'أسس متعددة المنصات';

  @override
  String get skillsProvenInLabel => 'مُثبت في الإنتاج';

  @override
  String get skillsViewBlueprint => 'المخطط المعماري';

  @override
  String skillsViewBlueprintSemantics(String topic) {
    return 'افتح المخطط الهندسي التفاعلي لموضوع $topic';
  }

  @override
  String get skillsContractLabel => 'النمط الهندسي';

  @override
  String get skillDetailFlutter =>
      'تطوير Flutter وDart لإنتاج تطبيقات الرعاية الصحية والقياس الحيوي والتعليم الإلكتروني والتجارة والوسائط: فصل الحالة عبر BLoC/Cubit، والتنقل بـ GoRouter StatefulShellRoute، والرسوميات المخصّصة (مخططات القلب والنوم)، وقنوات المنصّة، وقوالب الشاشات المحميّة باختبارات CI، وتحليل الأداء عبر DevTools.';

  @override
  String get skillDetailBle =>
      'اكتشاف خاتم البلوتوث الذكي وإقرانه واستعادة اتصاله وبث القراءات الحيوية لحظيًا: التقاط موجة تخطيط القلب لـ 30 ثانية وتصنيف الإيقاع، ومؤشرات الجاهزية، ومراحل النوم المتدرجة، و12 نمطًا للتمارين بنبض القلب وGPS، والكتابة المجمّعة كل ثانيتين إلى قاعدة SQLCipher عبر كاتب واحد.';

  @override
  String get skillDetailAndroid =>
      'تطوير Android الأصلي بلغتي Kotlin وJava: قراءة NFC والبطاقات الذكية، ومهام الخلفية عبر WorkManager، والطبقة الأصلية التي يستدعيها Flutter عبر Platform Channels.';

  @override
  String get skillDetailQr =>
      'مسح رموز QR والباركود الأحادي والثنائي وتوليدها داخل مسارات التطبيقات.';

  @override
  String get skillDetailAlgo =>
      'تطبيق الخوارزميات وهياكل البيانات في فحص الأداء وتحسين شيفرة التطبيقات المحمولة.';

  @override
  String get skillDetailIos =>
      'أساسيات Swift وقنوات Platform Channels على iOS لربط Flutter بقدرات النظام الأصلية.';

  @override
  String get skillDetailArch =>
      'بنية MVVM وClean Architecture مع سياسات واضحة بين BLoC وCubit، وحقن اعتماديات مرتّب، وسجلات قرارات معمارية ADR، وقوالب شاشات موحّدة تُفرض في CI لضمان قابلية الاختبار والصيانة.';

  @override
  String get skillDetailOffline =>
      'تخزين محلي مشفّر عبر SQLCipher ومزامنة في الخلفية: كتابة مجمّعة كل ثانيتين لبيانات الخاتم الذكي (ADR-0001) لمنع تعارض الكتابة تحت بث BLE السريع، مع مهام WorkManager وإعادة المحاولة بتأخير أسيّ.';

  @override
  String get skillDetailDesign =>
      'نظام دلالي ثلاثي الطبقات عبر ThemeExtension، وقوالب AppScreen موحّدة بحالاتها الأربع (ADR-0003)، ودعم WCAG AA والاتجاه RTL وتقليل الحركة، مع اختبارات CI تمنع الأنماط غير المرمّزة.';

  @override
  String get skillDetailGit =>
      'تنظيم العمل عبر Git وGitHub وBitbucket مع مراجعة الشيفرة والاختبار قبل كل إصدار.';

  @override
  String get skillDetailSql =>
      'استخدام MySQL وSQL Server في تكاملات الخلفية، وSQLite للتخزين المحلي في التطبيقات العاملة دون اتصال.';

  @override
  String get skillDetailNfc =>
      'تكامل NFC وقراءة البطاقات الذكية عبر أوامر ISO-7816 APDU، وتصميم واجهة NFCCardReader الموحدة لتشغيل تقنيات بطاقات مختلفة عبر عقد واحد في مسارات العيادات.';

  @override
  String get skillDetailAuth =>
      'إدارة دورة حياة التوكن: إصدار JWT على خطوتين، والتخزين الآمن، وربط الجلسة بمعرّف الجهاز GUID لحماية سجلات المرضى.';

  @override
  String get skillDetailCrypto =>
      'تطبيق RSA وAES وPBKDF2 مع إدارة دقيقة للمفاتيح وتخزين التوكن مرتبطًا بعتاد الجهاز لحماية البيانات الحساسة.';

  @override
  String get skillDetailApi =>
      'تكامل خدمات REST وSOAP عبر طبقات بيانات مرمّزة، ومعترضات طلبات، وسياسات إعادة محاولة، ومعالجة أخطاء متسقة لأنظمة المؤسسات.';

  @override
  String get skillDetailFirebase =>
      'توظيف خدمات Firebase في تطبيقات الإنتاج المنشورة للمستخدمين.';

  @override
  String get skillDetailCdn =>
      'استخدام AWS CloudFront لتسليم أصول التطبيقات والوسائط بسرعة موثوقة.';

  @override
  String get skillDetailHealth =>
      'أنظمة الرعاية الصحية والقياس الحيوي والهوية الذكية: مطالبات بطاقات NFC وفق ISO-7816، ووحدات العيادات والمختبرات والأشعة والصيدليات، ومراقبة القلب والحيويات من الخاتم الذكي، والتصدير بصيغ PDF وCSV وFHIR.';

  @override
  String get skillDetailCommerce =>
      'أنظمة التجارة وERP والتعليم الإلكتروني: مسارات ERP ثنائية اللغة (المبيعات والمخزون والمركبات والشيكات والمحاسبة والفوترة الإلكترونية JoFotara)، والدفع الإلكتروني، وتطبيقات المختبرات الافتراضية.';

  @override
  String get skillDetailLanguage =>
      'إجادة اللغة الإنجليزية مهنيًا واللغة العربية كلغة أم داخل فرق عمل دولية.';

  @override
  String get skillScopeCommerce => 'تطبيقات المؤسسات والتجارة';

  @override
  String get skillScopeFoundations => 'الخوارزميات وتحسين أداء الجوال';

  @override
  String get skillScopeCrossPlatform => 'التطوير متعدد المنصات';

  @override
  String get skillScopeBackends => 'خوادم المؤسسات وSQLite المحلي';

  @override
  String get skillScopeFirebase => 'تطبيقات إنتاجية';

  @override
  String get skillScopeCdn => 'توصيل الوسائط والأصول';

  @override
  String get skillScopeInternational => 'فرق عمل دولية';

  @override
  String engTraceLayersSemantics(int count) {
    return 'تتبّع الطبقات من L1 إلى L$count';
  }

  @override
  String engTraceRecoverySemantics(int count) {
    return 'تتبّع الاسترداد من L$count إلى L1';
  }
}
