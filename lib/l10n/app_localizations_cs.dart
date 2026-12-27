// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get navHome => 'Domů';

  @override
  String get navWork => 'Práce';

  @override
  String get navEngineering => 'Inženýrství';

  @override
  String get navExperience => 'Zkušenosti';

  @override
  String get navStack => 'Dovednosti';

  @override
  String get navAbout => 'O mně';

  @override
  String get navContact => 'Kontakt';

  @override
  String get coverBrno => 'V Brně osobně od února 2027';

  @override
  String get roleDetails => 'Podrobnosti o pozici';

  @override
  String get engineeringDetails => 'Technické podrobnosti';

  @override
  String get contactMore => 'Další možnosti spojení';

  @override
  String get roleNatHealth =>
      'Nahradil jsem papírové žádosti okamžitým ověřením karty přes NFC a přenesl živá data z prstenu NatRing do mobilu.';

  @override
  String get roleEskadenia =>
      'Zrychlil jsem zobrazení zdravotních záznamů a přepracoval nemocniční a univerzitní aplikace bez výpadků.';

  @override
  String get roleSolutions =>
      'Díky společnému design systému ve Flutteru jsem včas vydal aplikace pro věrnostní odměny a video.';

  @override
  String get roleFais =>
      'Zvýšil jsem podíl dokončených nákupů a snížil počet dotazů na podporu kvůli neúspěšným objednávkám.';

  @override
  String get navResume => 'Životopis';

  @override
  String get introLocation => 'Ammán, Jordánsko; Brno od února 2027';

  @override
  String get sectionEducation => 'Vzdělání';

  @override
  String get sectionCertifications => 'Certifikace';

  @override
  String get contactHeroEyebrow => 'E-mail';

  @override
  String get contactReplyWindow => 'Odpověď do 24 hodin, anglicky nebo arabsky';

  @override
  String get contactSendEmailBtn => 'Odeslat e-mail';

  @override
  String get contactCopyAddressBtn => 'Kopírovat adresu';

  @override
  String get contactCopied => 'Zkopírováno';

  @override
  String get contactCopyFailed =>
      'Kopírování se nezdařilo. Vyberte e-mailovou adresu a zkopírujte ji ručně.';

  @override
  String get skillsEmptyTitle =>
      'V této kategorii zatím nejsou žádné dovednosti';

  @override
  String skillsNoMatch(String query) {
    return 'Hledání „$query“ nenašlo žádnou dovednost';
  }

  @override
  String get skillsNoMatchHint =>
      'Hledejte podle nástroje nebo tématu, například Kotlin nebo offline synchronizace.';

  @override
  String get skillsEmptyShowAll => 'Zobrazit vše';

  @override
  String get keyboardHintTitle => 'Klávesové zkratky';

  @override
  String get keyboardHintDigits => '1–7   přejít na sekci';

  @override
  String get keyboardHintArrows => 'Předchozí nebo další stránka';

  @override
  String get keyboardHintHome => 'První stránka';

  @override
  String get keyboardHintEnd => 'Poslední stránka';

  @override
  String get closeTooltip => 'Zavřít';

  @override
  String get shortcutJumpPrimary =>
      'Přejít na Práci / Zkušenosti / Inženýrství';

  @override
  String get shortcutJumpSecondary => 'Přejít na Dovednosti / O mně / Kontakt';

  @override
  String get shortcutToggleTheme => 'Přepnout režim motivu';

  @override
  String get shortcutToggleAudio => 'Ztlumit / zapnout zvuk';

  @override
  String get shortcutViewCv => 'Zobrazit životopis';

  @override
  String get showHelpShortcut => 'Zobrazit tuto nápovědu';

  @override
  String get changeLanguage => 'Změnit jazyk';

  @override
  String changeLanguageCurrent(String code) {
    return 'Změnit jazyk. Aktuální: $code';
  }

  @override
  String get switchToLightMode => 'Přepnout na světlý režim';

  @override
  String get switchToDarkMode => 'Přepnout na tmavý režim';

  @override
  String get muteSoundEffects => 'Ztlumit zvukové efekty';

  @override
  String get enableSoundEffects => 'Zapnout zvukové efekty';

  @override
  String get soundEffectsOnTooltip =>
      'Zvukové efekty: zapnuté (kliknutím ztlumíte)';

  @override
  String get soundEffectsMutedTooltip =>
      'Zvukové efekty: ztlumené (kliknutím zapnete)';

  @override
  String get openNavigationMenu => 'Otevřít navigační nabídku';

  @override
  String get menuLabel => 'NABÍDKA';

  @override
  String get sectionNavigationLabel => 'Navigace mezi sekcemi';

  @override
  String get downloadResumePdf => 'Stáhnout životopis (PDF)';

  @override
  String get previousSection => 'Předchozí sekce';

  @override
  String get engineeringTopic => 'Téma';

  @override
  String get previousTopic => 'Předchozí téma';

  @override
  String get nextTopic => 'Další téma';

  @override
  String get nextSection => 'Další sekce';

  @override
  String get scrollToTop => 'Přejít nahoru';

  @override
  String resumeOpenError(Object publicUrl) {
    return 'Nepodařilo se otevřít životopis — navštivte $publicUrl';
  }

  @override
  String projectOpenError(Object url) {
    return 'Nepodařilo se otevřít $url';
  }

  @override
  String emailCopied(Object email) {
    return 'Zkopírováno: $email';
  }

  @override
  String get viewMyWork => 'Prohlédnout projekty';

  @override
  String get downloadResume => 'Stáhnout životopis';

  @override
  String get introDownloadResume => 'Stáhnout CV';

  @override
  String get introSeniorEngineer => 'Senior mobilní vývojář';

  @override
  String get introSummary =>
      'Vyvíjím bezpečné aplikace pro čipové karty NFC a nositelná zařízení s BLE.';

  @override
  String get introAvailability =>
      'Sídlím v Ammánu. Mohu ihned pracovat na dálku i na zakázku.';

  @override
  String get introEmailMe => 'Napište mi';

  @override
  String get introRoleLine => 'Seniorní vývojář pro Flutter a Android';

  @override
  String get introWorkEligibility => 'Stěhování do Brna v únoru 2027';

  @override
  String get introAvailableContracts => 'K dispozici pro kontrakty';

  @override
  String get contactPdfSize => 'PDF, 238 KB';

  @override
  String get footerRightsReserved => '© 2026 Abdallah Alhyari';

  @override
  String get contactPhone => 'Telefon';

  @override
  String get contactCall => 'Volat';

  @override
  String get contactDownload => 'Stáhnout';

  @override
  String get contactWhatsapp => 'WhatsApp';

  @override
  String get cardFactAvailableValue => 'Práce na dálku a zakázky, hned';

  @override
  String get cardFactBasedValue => 'Ammán, Jordánsko; Brno od února 2027';

  @override
  String get cardFactStudyValue =>
      'M.Sc. Open Informatics, Mendelova univerzita, od února 2027';

  @override
  String get cardFactPermitValue =>
      'V Česku při studiu na plný úvazek není potřeba';

  @override
  String get contactHiringValue => 'Role, praxe a technologie na jedné straně';

  @override
  String get contactView => 'Zobrazit';

  @override
  String get contactVcard => 'Vizitka';

  @override
  String get contactVcardValue => 'Naskenujte a uložte si kontakt';

  @override
  String get contactShowQr => 'Zobrazit QR';

  @override
  String get contactViewProfile => 'Zobrazit';

  @override
  String contactMessageWhatsapp(String number) {
    return 'Napsat na WhatsApp $number';
  }

  @override
  String contactCallNumber(String number) {
    return 'Volat $number';
  }

  @override
  String get contactLinkedin => 'LinkedIn';

  @override
  String get contactGithub => 'GitHub';

  @override
  String get semanticPortrait => 'Portrét Abdallaha Alhyariho';

  @override
  String get semanticTitle => 'Abdallah Alhyari, Senior mobilní vývojář';

  @override
  String get introTechStack =>
      'Flutter, Android (Kotlin), iOS, Clean Architecture, BLoC a GoRouter, offline-first SQLCipher, NFC APDU, BLE a EKG telemetrie, zabezpečení JWT, CI pojistky design systému';

  @override
  String get introBasedIn => 'Lokace';

  @override
  String get introStatus => 'Dostupnost';

  @override
  String get introOpenForRoles => 'Otevřen pro seniorní role';

  @override
  String get navSectionCover => 'Úvod';

  @override
  String get navSubCover => 'Senior Flutter & Android vývojář';

  @override
  String get navSectionExperience => 'Zkušenosti';

  @override
  String get navSubExperience => 'Pět let podnikového mobilního vývoje';

  @override
  String get navSectionWork => 'Práce';

  @override
  String get navSubWork => 'Případové studie z produkčních aplikací';

  @override
  String get navSectionStack => 'Dovednosti';

  @override
  String get navSubStack => 'Nástroje a disciplíny';

  @override
  String get navSectionEngineering => 'Inženýrství';

  @override
  String get navSubEngineering => 'Jak jsou aplikace postavené';

  @override
  String get navSectionAbout => 'O mně';

  @override
  String get navSubAbout => 'Zázemí a dostupnost';

  @override
  String get navSectionContact => 'Kontakt';

  @override
  String get navSubContact => 'E-mail, telefon a profily';

  @override
  String copiedToClipboard(String value) {
    return 'Zkopírováno $value do schránky';
  }

  @override
  String get skillsSearchHint =>
      'Hledat dovednosti, nástroje nebo architektury...';

  @override
  String skillsCountAll(int count) {
    return '$count dovedností';
  }

  @override
  String skillsCountFiltered(int filtered, int total) {
    return '$filtered z $total dovedností';
  }

  @override
  String get skillsClearSearch => 'Vymazat hledání';

  @override
  String get sectionSubtitleWork =>
      'Čtyři zaměstnavatelé, čtyři systémy. Každý případ ukazuje problém, jak byl postaven a co se změnilo.';

  @override
  String get sectionSubtitleExperience =>
      'Čtyři role od roku 2021, od dodávání funkcí po vlastnictví nativní a bezpečnostní vrstvy.';

  @override
  String get projectDossierDecision => 'Klíčové rozhodnutí';

  @override
  String readCaseStudyFor(String project) {
    return 'Přečíst případovou studii: $project';
  }

  @override
  String get projectTaglineNatHealth =>
      'Kritická zdravotnická sada: BLE biometrická telemetrie chytrého prstenu (Ring App), NFC čipové karty (E-Health Gate) a soulad s předpisy.';

  @override
  String get projectTaglineEskadenia =>
      'Výkonné podnikové mobilní aplikace pro nemocniční informační systémy a vzdělávací platformy.';

  @override
  String get projectTaglineSolutions =>
      'Platforma věrnostních odměn a aplikace pro dočasná videa a příběhy navržené pro široké využití.';

  @override
  String get projectTaglineFais =>
      'Výkonné mobilní nákupní procesy a aplikace pro nepřetržité streamování médií.';

  @override
  String get projectOutcomeNatHealth =>
      'Papírové žádosti o pojistné nároky nahradilo okamžité bezkontaktní ověření čipovou kartou.';

  @override
  String get projectOutcomeEskadenia =>
      'Udržení 60 snímků za sekundu ve složitých datově náročných nemocničních a univerzitních procesech.';

  @override
  String get projectOutcomeFais => 'Více zákazníků dokončilo nákup.';

  @override
  String get contactTemplates => 'Návrhy e-mailů';

  @override
  String get contactRoleDraft => 'Nabídka práce';

  @override
  String get contactAuditDraft => 'Revize architektury';

  @override
  String get contactAppDraft => 'Vývoj aplikace';

  @override
  String get contactAdviceDraft => 'Technická konzultace';

  @override
  String get contactMailFailure =>
      'E-mailovou aplikaci se nepodařilo otevřít. Zkopírujte si adresu.';

  @override
  String get workImplementation => 'Technické řešení';

  @override
  String get projectOutcomeSolutions =>
      'Věrnostní i video aplikace byly spuštěny včas.';

  @override
  String get workSwipe => 'Další projekty zobrazíte přejetím nahoru';

  @override
  String workPosition(int current, int total) {
    return 'Projekt $current z $total';
  }

  @override
  String get contactHeaderTitle => 'Napište mi';

  @override
  String get contactHeaderSubtitle =>
      'Hledáte seniorního mobilního vývojáře nebo plánujete projekt? Napište mi přímo nebo si před odesláním upravte návrh e-mailu.';

  @override
  String get skillsHeaderTitle => 'Dovednosti';

  @override
  String get skillsHeaderSubtitle =>
      'S čím pracuji a kde jsem to použil — uspořádáno od mobilních platforem po protokoly a obory.';

  @override
  String get sectionSubtitleEngineering =>
      'Architektury za mými mobilními sadami: vrstvy, offline synchronizace, NFC a zabezpečení tokenů.';

  @override
  String get folioNext => 'Dále';

  @override
  String get folioBackToStart => 'Zpět na začátek';

  @override
  String welcomeBack(String section) {
    return 'Vítejte zpět — pokračovat v sekci $section?';
  }

  @override
  String get continueAction => 'Pokračovat';

  @override
  String get quickProfileTitle => 'Shrnutí pro nábor';

  @override
  String get quickProfileRole => 'Pozice';

  @override
  String get quickProfileExperience => 'Praxe';

  @override
  String quickProfileYears(int years) {
    return '$years+ let v mobilním vývoji';
  }

  @override
  String get quickProfileStack => 'Hlavní technologie';

  @override
  String get quickProfileRecent => 'Poslední pozice';

  @override
  String get quickProfileEmail => 'E-mail';

  @override
  String get quickProfileCopy => 'Kopírovat shrnutí';

  @override
  String get quickProfileCopied => 'Shrnutí profilu zkopírováno';

  @override
  String get quickProfileVcard => 'QR vizitka';

  @override
  String get vcardDialogTitle => 'Kontaktní karta pro náboráře';

  @override
  String get vcardScanHint => 'Naskenujte fotoaparátem telefonu';

  @override
  String get vcardCopyText => 'Kopírovat kontaktní kartu';

  @override
  String get vcardCopied => 'Kontaktní karta zkopírována do schránky';

  @override
  String get done => 'Hotovo';

  @override
  String studyCaseStudy(String company) {
    return 'Případová studie $company';
  }

  @override
  String get studyProblem => 'Problém';

  @override
  String get studyRole => 'Moje role';

  @override
  String get studyArchitecture => 'Architektura systému';

  @override
  String get studyOutcomes => 'Výsledky';

  @override
  String get studyLessons => 'Ponaučení';

  @override
  String get studyMore => 'Další případové studie';

  @override
  String get studyDockProblem => 'Problém';

  @override
  String get studyDockProblemShort => 'Probl.';

  @override
  String get studyDockRole => 'Role';

  @override
  String get studyDockArch => 'Návrh';

  @override
  String get studyDockOutcomes => 'Výsledky';

  @override
  String get studyDockOutcomesShort => 'Výsl.';

  @override
  String get studyDockLessons => 'Ponaučení';

  @override
  String get studyBackToPortfolio => 'Zpět na portfolio';

  @override
  String get studyTop => 'Nahoru';

  @override
  String get studyBackToTop => 'Zpět nahoru';

  @override
  String studyJumpTo(String chapter) {
    return 'Přejít na $chapter';
  }

  @override
  String studyChapter(String chapter) {
    return 'Kapitola $chapter';
  }

  @override
  String get studyOfficialWebsite => 'Oficiální web';

  @override
  String studyVisitWebsite(String company) {
    return 'Navštívit oficiální web $company';
  }

  @override
  String get studyCompanyLinkedIn => 'LinkedIn firmy';

  @override
  String studyViewOnLinkedIn(String company) {
    return 'Zobrazit $company na LinkedIn';
  }

  @override
  String get studyShareButton => 'Sdílet odkaz na studii';

  @override
  String studyLinkCopied(String url) {
    return 'Odkaz na studii zkopírován: $url';
  }

  @override
  String get studyGlance => 'V kostce';

  @override
  String get studyChallenge => 'Výzva';

  @override
  String get studyBuilt => 'Co jsem vytvořil';

  @override
  String get studyResult => 'Výsledek';

  @override
  String get studySeeOutcomes => 'Zobrazit všechny výsledky';

  @override
  String get studyEnglishNote =>
      'Podrobný technický rozbor níže je v angličtině.';

  @override
  String studyOutcomeSemantics(String headline, String body) {
    return 'Klíčový výsledek: $headline. $body';
  }

  @override
  String get studyPresent => 'Současnost';

  @override
  String get studyRoleMobileDev => 'Mobilní vývojář';

  @override
  String get studyRoleFlutterDev => 'Flutter vývojář';

  @override
  String get currencyCacheSample =>
      'Ukázka na GitHubu · Ukládání měn do SQLite';

  @override
  String get claimDemoTitle => 'Ukázka offline žádosti';

  @override
  String get claimOnline => 'Připojeno';

  @override
  String get claimOffline => 'Bez připojení';

  @override
  String get claimReady => 'Vzorová žádost je připravena';

  @override
  String get claimDisconnected => 'Ordinace ztratila připojení.';

  @override
  String get claimQueued => 'Uloženo v telefonu. Čeká na synchronizaci.';

  @override
  String get claimSynced => 'Žádost odeslána. Fronta je prázdná.';

  @override
  String get claimDrop => 'Simulovat výpadek';

  @override
  String get claimSubmit => 'Odeslat žádost';

  @override
  String get claimRestore => 'Obnovit připojení';

  @override
  String get claimReset => 'Zkusit znovu';

  @override
  String get crashHeading => 'O 35 % nižší míra pádů aplikace';

  @override
  String get crashBasis =>
      'Relativní míra pádů během směn v nemocnici. Výchozí hodnota = 100.';

  @override
  String get crashBefore => 'Před úpravou';

  @override
  String get crashAfter => 'Po úpravě';

  @override
  String get aboutRecommendation =>
      '„Jeho práce je vždy na špičkové úrovni a vítá zpětnou vazbu i návrhy na zlepšení.“';

  @override
  String get aboutRecommendationSource => 'Doporučení na LinkedInu · překlad';

  @override
  String get studyRingIntro =>
      'NatRing propojuje chytrý prsten s telefonem. Uživatelé mohou sledovat srdeční aktivitu v reálném čase a prohlížet si údaje o spánku.';

  @override
  String get studyRingResult =>
      'Uživatelé mohli v jedné aplikaci sledovat živý 30sekundový záznam EKG i jednotlivé fáze spánku.';

  @override
  String get studyRingChallenge =>
      'Ukládání každé hodnoty zvlášť mohlo narušit plynulé zobrazení křivky EKG.';

  @override
  String get studyRingBuilt =>
      'Oddělil jsem živé zobrazení od ukládání a každé dvě sekundy zapisoval šifrovaná data po dávkách.';

  @override
  String get studyRingSystem =>
      'TelemetryBloc zpracovává data z BLE. Zápis do SQLCipher zajišťuje jediný proces.';

  @override
  String get studyNatIntro =>
      'Tři aplikace pro největšího správce zdravotního pojištění v Jordánsku řeší žádosti přes NFC, data z chytrého prstenu a dodržování předpisů.';

  @override
  String get studyNatChallenge =>
      'Papírové žádosti zdržovaly proplácení a zvyšovaly riziko podvodů.';

  @override
  String get studyNatBuilt =>
      'Pro E-Health Gate jsem vytvořil ověřování karet přes NFC a pro NatRing živý přenos EKG.';

  @override
  String get studyNatResult =>
      'Na klinikách lze kartu okamžitě ověřit přiložením k telefonu, a to i u levných modelů.';

  @override
  String get studyNatOutcome1 =>
      'Okamžité bezkontaktní ověření čipové karty od vlajkových po levné telefony.';

  @override
  String get studyNatOutcome2 =>
      'Sjednocené obrazovky NatRing na CI hlídaných šablonách AppScreen.';

  @override
  String get studyNatOutcome3 =>
      'Ochrana klinických a biometrických toků pomocí hardwarově vázaných JWT.';

  @override
  String get studyNatOutcome4 =>
      'Koordinovaní zdravotničtí klienti nasazení na jedné sdílené architektuře.';

  @override
  String get studyEskIntro =>
      'Nemocniční a univerzitní aplikace jsem přepracoval modul po modulu při plném provozu produkčních platforem.';

  @override
  String get studyEskChallenge =>
      'Rozsáhlé záznamy pacientů zpomalovaly zobrazení a aplikace na starších tabletech během dlouhých směn padala.';

  @override
  String get studyEskBuilt =>
      'Rozdělil jsem funkce do samostatných modulů a často používané záznamy uložil do mezipaměti.';

  @override
  String get studyEskResult =>
      'Procházení klinických tabulek bylo plynulé a aplikace byly stabilnější i během dlouhých směn.';

  @override
  String get studyEskOutcome1 =>
      'Plynulé vykreslování rozsáhlých nemocničních tabulek a zdravotních grafů.';

  @override
  String get studyEskOutcome2 =>
      'Vyšší stabilita klientské aplikace během mnohahodinových klinických směn.';

  @override
  String get studyEskOutcome4 =>
      'Nasazené podnikové platformy pro HIS, kliniky, univerzity a školy.';

  @override
  String get studySolIntro =>
      'Pro iOS a Android jsem vytvořil dvě aplikace, jednu pro čerpání odměn a druhou pro sdílení krátkých videí.';

  @override
  String get studySolChallenge =>
      'Před vydáním obou aplikací docházelo na některých telefonech s Androidem při natáčení k únikům paměti a zkreslení videa.';

  @override
  String get studySolBuilt =>
      'Vytvořil jsem hardwarově akcelerované zpracování videa a společnou knihovnu komponent ve Flutteru.';

  @override
  String get studySolResult =>
      'Obě aplikace vyšly včas. Videa se přehrávala plynule a sdílené komponenty urychlily vývoj dalších funkcí.';

  @override
  String get studySolOutcome1 =>
      'Silné uživatelské přijetí v App Store i Google Play.';

  @override
  String get studySolOutcome2 =>
      'Rychlejší dodávání dalších funkcí díky sdílené knihovně komponent.';

  @override
  String get studySolOutcome3 =>
      'Plynulé posouvání karuselu příběhů bez zadrhávání.';

  @override
  String get studySolOutcome4 =>
      'Produkční spotřebitelské aplikace spuštěné společně a včas.';

  @override
  String get studyFaisIntro =>
      'Vytvořil jsem platební proces pro nákupní aplikaci a streamování pro fitness aplikaci.';

  @override
  String get studyFaisChallenge =>
      'Při slabém připojení se platby strhávaly dvakrát a úsporný režim přerušoval přehrávání.';

  @override
  String get studyFaisBuilt =>
      'Umožnil jsem bezpečné opakování platby a zajistil přehrávání na pozadí.';

  @override
  String get studyFaisResult =>
      'Více zákazníků dokončilo nákup a méně jich žádalo o pomoc s neúspěšnou objednávkou.';

  @override
  String get studyFaisOutcome1 =>
      'Vyšší míra dokončených objednávek a méně opuštěných košíků.';

  @override
  String get studyFaisOutcome2 =>
      'Méně požadavků na podporu kvůli neúspěšným objednávkám.';

  @override
  String get studyFaisOutcome3 =>
      'Problémy v provozu dohledané a opravené podle produkčních dat.';

  @override
  String get skillCatAll => 'Vše';

  @override
  String get skillCatDomain => 'Oborová expertíza';

  @override
  String get skillCatMobile => 'Mobilní systémy';

  @override
  String get skillCatSecurity => 'Bezpečnost a protokoly';

  @override
  String get skillCatArchitecture => 'Architektura a stav';

  @override
  String get skillCatCloud => 'Cloud a infrastruktura';

  @override
  String get skillCatLanguages => 'Jazyky a komunikace';

  @override
  String get archTopicClean => 'Čistá mobilní architektura';

  @override
  String get archTopicOffline => 'Synchronizace offline-first';

  @override
  String get archTopicNfc => 'Zpracování čipových karet ISO-7816 a NFC';

  @override
  String get archTopicKeystore =>
      'Hardwarové úložiště klíčů a životní cyklus JWT';

  @override
  String get archTopicState => 'Reaktivní správa stavu (BLoC)';

  @override
  String get archTopicTelemetry => 'BLE telemetrie a EKG';

  @override
  String get archTopicDesignSystem => 'Design systém a CI pojistky';

  @override
  String get uiReadCaseStudy => 'Číst případovou studii';

  @override
  String get projectNameNatHealth => 'NFC a nositelná elektronika';

  @override
  String get projectNameEskadenia => 'Aplikace pro nemocnice a školy';

  @override
  String get projectNameSolutions => 'Věrnostní program a videa';

  @override
  String get projectNameFais => 'Platby a streamování';

  @override
  String get uiPortfolioSections => 'Sekce portfolia';

  @override
  String get uiDownloadResumePdf => 'Stáhnout životopis (PDF)';

  @override
  String get uiRetry => 'Zkusit znovu';

  @override
  String get uiWebsite => 'Web';

  @override
  String expRoleAtCompany(String role, String company, String period) {
    return '$role ve firmě $company, $period';
  }

  @override
  String get uiArchRationale => 'Proč tato volba';

  @override
  String get uiKeySafeguards => 'Pojistky';

  @override
  String get cardSurname => 'Alhyari';

  @override
  String get cardGivenName => 'Abdallah';

  @override
  String get cardFieldSurname => 'Příjmení';

  @override
  String get cardFieldGiven => 'Jméno';

  @override
  String get cardFieldRole => 'Role';

  @override
  String get cardRole => 'Senior mobilní vývojář';

  @override
  String get cardBase => 'Ammán; Brno od února 2027';

  @override
  String get coverWorkedAtLabel => 'Pracoval v';

  @override
  String get coverWorkedAtValue => 'NatHealth, ESKADENIA, Solutions Now, FAIS';

  @override
  String get projectFigureValueNatHealth => '400 000+';

  @override
  String get projectFigureLabelNatHealth => 'pojištěnců ve třech zemích';

  @override
  String get projectFigureValueEskadenia => '35 %';

  @override
  String get projectFigureLabelEskadenia => 'méně pádů';

  @override
  String get projectFigureValueSolutions => '4,7+';

  @override
  String get projectFigureLabelSolutions =>
      'průměrné hodnocení v obou obchodech';

  @override
  String get heroFactAvailableLabel => 'Dostupnost';

  @override
  String get heroFactPermitLabel => 'Pracovní povolení';

  @override
  String get heroFactBasedLabel => 'Působiště';

  @override
  String get heroFactLanguagesLabel => 'Jazyky';

  @override
  String get heroFactLanguagesValue =>
      'angličtina (profesionální), arabština (rodilý mluvčí)';

  @override
  String get heroFactStudyLabel => 'Studium';

  @override
  String get aboutTitle => 'O mně';

  @override
  String get aboutHeaderSubtitle =>
      'Kdo jsem, kam směřuji a jak mě zastihnout.';

  @override
  String get aboutExperienceLabel => 'Praxe';

  @override
  String aboutExperienceValue(int years) {
    return '$years+ let v mobilním vývoji';
  }

  @override
  String get projectLblProblem => 'Problém';

  @override
  String get projectLblSystem => 'Systém';

  @override
  String get projectLblRole => 'Moje role';

  @override
  String get projectProblemNatHealth =>
      'Papírové formuláře a ruční ověřování zpomalovaly vyřizování žádostí a zvyšovaly riziko podvodů.';

  @override
  String get projectSystemNatHealth =>
      'Kotlin ISO-7816 NFC a JWT pro E-Health Gate; NatRing BLE + TelemetryBloc s 2s dávkovaným SQLCipher a WorkManager synchronizací.';

  @override
  String get projectRoleNatHealth =>
      'Vedl jsem mobilní architekturu napříč E-Health Gate (NFC/JWT) a NatRing (BLE/BLoC telemetrie).';

  @override
  String get projectProblemEskadenia =>
      'Starší nemocniční a univerzitní aplikace zahazovaly snímky, měly propletený stav a zabíraly příliš paměti.';

  @override
  String get projectSystemEskadenia =>
      'Oddělené funkční balíčky MVVM, typované vrstvy REST a cachované repozitáře.';

  @override
  String get projectRoleEskadenia =>
      'Vedl jsem architektonický refaktoring, profilování a vyčleňování balíčků.';

  @override
  String get projectProblemSolutions =>
      'Dvě spotřebitelské aplikace s vysokým provozem, věrnostní systém a živé příběhy, bylo třeba dodat v těsných termínech.';

  @override
  String get projectSystemSolutions =>
      'Sdílená knihovna komponent ve Flutteru, hardwarově urychlené pipeline kamery a videa, dynamické modely REST.';

  @override
  String get projectRoleSolutions =>
      'Stanovil jsem standardy mobilního designu a vytvořil pipeline kamery a integraci backendu.';

  @override
  String get projectProblemFais =>
      'Vícekrokový nákup a nepřetržité streamování médií musely běžet bez úniků paměti a souběhů stavů.';

  @override
  String get projectSystemFais =>
      'Integrace nákupních API od začátku do konce s klíči idempotence a diagnostika živých problémů z telemetrie.';

  @override
  String get projectRoleFais =>
      'Koordinoval jsem integraci backendu a frontendu a řešil produkční problémy.';

  @override
  String engTiers(int count) {
    return 'Vrstev: $count';
  }

  @override
  String get aboutStoryShort =>
      'Od roku 2021 vyvíjím aplikace pro zdravotnictví, školství a obchod. Dnes propojuji telefony s kartami pojištěnců a chytrými prsteny.';

  @override
  String projectCopyCaseStudyLink(String project) {
    return 'Zkopírovat odkaz na případovou studii $project';
  }

  @override
  String get brandBackToTop => 'Abdallah Alhyari, zpět nahoru';

  @override
  String get archCostLabel => 'Co to stojí';

  @override
  String get archUsedAtLabel => 'Použito v';

  @override
  String get demoPreviewEn => 'Náhled přehledu prodeje v angličtině';

  @override
  String get demoPreviewAr => 'Náhled přehledu prodeje v arabštině';

  @override
  String get demoDashboard => 'Přehled prodeje v aplikaci Mizan';

  @override
  String get demoLiveEyebrow => 'Ukázka ve Flutter Web';

  @override
  String get demoJordanErpTitle => 'Mizan ERP';

  @override
  String get demoJordanErpDesc =>
      'Přepínejte role a prozkoumejte prodej, sklad a simulovanou fakturaci JoFotara u jordánského distributora.';

  @override
  String get demoLaunchLive => 'Spustit živou ukázku';

  @override
  String get demoSourceRepo => 'Repozitář GitHub';

  @override
  String get demoSimulatedNote => 'Ukázková data';

  @override
  String get workPrevProject => 'Předchozí projekt';

  @override
  String get workNextProject => 'Další projekt';

  @override
  String get workLiveDemoBadge => 'ŽIVĚ';

  @override
  String get workHeaderSubtitle =>
      'Případové studie, živá ukázka a absolventský projekt';

  @override
  String get studyDiscussProject => 'Probrat podobný projekt';

  @override
  String get engTraceRequest => 'Požadavek';

  @override
  String get engTraceRecovery => 'Obnova';

  @override
  String get engExpandAll => 'Rozbalit vše';

  @override
  String get engCollapseAll => 'Sbalit vše';

  @override
  String get quickProfileSummaryTab => 'Přehled';

  @override
  String get quickProfileCvTab => 'Náhled CV';

  @override
  String get quickProfileEducation => 'Vzdělání';

  @override
  String get quickProfileCertifications => 'Certifikace';

  @override
  String get skillProvenInLabel => 'Ověřeno v';

  @override
  String get raqibEyebrow => 'Absolventský projekt pro Android';

  @override
  String get raqibUniversity => 'Univerzita Al-Hussein Bin Talal · 2021';

  @override
  String get raqibTitle => 'RaqibJo';

  @override
  String get raqibDesc =>
      'Rodičovská a bezpečnostní aplikace pro Android spojující živé sledování polohy, geofencingové výstrahy, nouzové SOS upozornění a rodinnou komunikaci.';

  @override
  String get raqibFrameBadge => 'BAKALÁŘKA';

  @override
  String get raqibEduAction => 'Přečíst případovou studii RaqibJo';

  @override
  String get studyRaqibIntro =>
      'V rámci bakalářské práce jsem vytvořil RaqibJo pro Android. Rodiny mohou v jedné aplikaci sdílet polohu a požádat o pomoc.';

  @override
  String get studyRaqibChallenge =>
      'Aktualizace polohy a nouzová upozornění musely fungovat i při vypnuté obrazovce.';

  @override
  String get studyRaqibBuilt =>
      'Propojil jsem sledování polohy s mapou bezpečné zóny, tlačítkem SOS, chatem a videohovory.';

  @override
  String get studyRaqibResult =>
      'Rodiče mohli sledovat polohu dítěte, dostávat upozornění při opuštění bezpečné zóny a reagovat na SOS.';

  @override
  String get studyRaqibOutcome1 =>
      'Párování rolí rodiče a dítěte napříč Firebase Authentication, Cloud Firestore a Firebase Realtime Database.';

  @override
  String get studyRaqibOutcome2 =>
      'Nepřetržité GPS aktualizace ve foreground službě vykreslené v Google Maps s nastavitelnou zónou bezpečí a výstrahami.';

  @override
  String get studyRaqibOutcome3 =>
      'Jednodotykové SOS výstrahy, rodinný chat se sdílením fotografií a PeerJS WebRTC audio/video hovory v nativní Javě.';

  @override
  String get workBandClientEyebrow => '01 · Klientské systémy';

  @override
  String get workBandIndependentEyebrow => '02 · Živý prototyp a bakalářka';

  @override
  String get workSwitchHealthGate => 'Zobrazit náhled E-Health Gate NFC';

  @override
  String get workSwitchNatRing => 'Zobrazit náhled chytrého prstenu NatRing';

  @override
  String get projectNameNatRing =>
      'Doprovodná aplikace chytrého prstenu NatRing';

  @override
  String get projectOutcomeNatRing =>
      'Uživatelé mohli sledovat živou křivku EKG a prohlížet si fáze spánku zaznamenané prstenem.';

  @override
  String get raqibPreviewHeader => 'Architektura bezpečnosti a telemetrie';

  @override
  String get commandPaletteTitle => 'Rychlý skok';

  @override
  String get commandPaletteHint =>
      'Hledat sekce, případové studie nebo akce...';

  @override
  String get commandPaletteTrigger => 'Hledat';

  @override
  String get commandPaletteEmpty => 'Žádné odpovídající položky.';

  @override
  String get commandPaletteShortcut => 'Rychlý skok a paleta příkazů';

  @override
  String get commandPaletteCategorySections => 'Sekce';

  @override
  String get commandPaletteCategoryStudies => 'Případové studie a práce';

  @override
  String get commandPaletteCategoryActions => 'Akce';
}
