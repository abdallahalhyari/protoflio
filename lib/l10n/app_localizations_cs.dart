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
  String get viewMyWork => 'Prohlédnout projekty';

  @override
  String get downloadResume => 'Stáhnout životopis';

  @override
  String get introDownloadResume => 'Stáhnout CV';

  @override
  String get introSeniorEngineer => 'Senior mobilní vývojář';

  @override
  String get introSummary =>
      'Vyvíjím bezpečné mobilní aplikace, které se snadno ovládají.';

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
  String get footerRightsReserved => '© 2026 Abdallah Alhyari';

  @override
  String get contactCall => 'Volat';

  @override
  String get contactWhatsapp => 'WhatsApp';

  @override
  String get cardFactStudyValue =>
      'M.Sc. Open Informatics, Mendelova univerzita, od února 2027';

  @override
  String get cardFactPermitValue =>
      'V Česku při studiu na plný úvazek není potřeba';

  @override
  String get contactVcard => 'Vizitka';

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
  String get projectDossierDecision => 'Klíčové rozhodnutí';

  @override
  String readCaseStudyFor(String project) {
    return 'Přečíst případovou studii: $project';
  }

  @override
  String get projectTaglineNatHealth =>
      'Zdravotní pojištění, data z chytrého prstenu a kontrola dodržování předpisů.';

  @override
  String get projectTaglineEskadenia =>
      'Přístup ke zdravotním záznamům a seznamům studentů z mobilu.';

  @override
  String get projectTaglineSolutions =>
      'Dvě aplikace pro čerpání věrnostních bodů a sdílení krátkých videí.';

  @override
  String get projectTaglineFais =>
      'Platby a přehrávání tréninků při nestabilním připojení.';

  @override
  String get projectOutcomeNatHealth =>
      'Na klinikách nahradilo papírové formuláře bezkontaktní ověření karty.';

  @override
  String get projectOutcomeEskadenia =>
      'Při procházení záznamů pacientů během dlouhých směn aplikace méně často padala.';

  @override
  String get projectOutcomeFais =>
      'Více zákazníků dokončilo nákup a méně jich kvůli neúspěšné objednávce potřebovalo pomoc.';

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
      'Obě aplikace vyšly včas. Zákazníci mohli čerpat odměny a tvůrci sdílet videa.';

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
  String get studyCompanySources => 'O firmě a zdroje';

  @override
  String get studyNatBackground =>
      'NatHealth spravuje zdravotní pojištění. V systému E-Health Gate mohou lékaři načíst kartu pojištěnce, objednat vyšetření a získat souhlas bez papírových formulářů.';

  @override
  String get studyEskBackground =>
      'Nemocniční systém ESKA Carenet propojuje oddělení prostřednictvím sdílených záznamů pacientů. ESKA Universities podporuje správu studia od zápisu po promoci.';

  @override
  String get studySolBackground =>
      'Solutions Now vyvíjí aplikace ve Flutteru pro iOS a Android. Příkladem z nabídky firmy je Yalla, kde zákazníci obchodů sbírají body a mění je za odměny.';

  @override
  String get studyFaisBackground =>
      'Future Advanced Internet Solutions vystupuje pod názvem FuAIS. Tým v Ammánu vyvíjí firemní weby a mobilní aplikace. Firemní profil popisuje služby, zatímco obě ukázky vycházejí z mé vlastní práce.';

  @override
  String get studyMobileServices => 'Vývoj mobilních aplikací';

  @override
  String get studyCardWorkflow => 'Jak funguje E-Health Gate';

  @override
  String get studyLoyaltyExample => 'Věrnostní program Yalla';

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
  String get studySwitch => 'Změnit projekt';

  @override
  String get studyShowDemo => 'Ukázka';

  @override
  String get studyReplay => 'Znovu';

  @override
  String get studyNextStep => 'Další krok';

  @override
  String get studyPreviousStep => 'Předchozí krok';

  @override
  String get studyNfcDemo => 'Ověření kartou';

  @override
  String get studyGateMode => 'E-Health Gate · NFC APDU';

  @override
  String get studyRingMode => 'NatRing · Telemetrie BLE';

  @override
  String get studyNfc1 => 'Přiložení karty';

  @override
  String get studyNfc1Body =>
      'Poskytovatel přiloží čipovou kartu. Nativní kód pro Android a iOS propojí čtečku s Flutterem.';

  @override
  String get studyNfc2 => 'Sekvence APDU';

  @override
  String get studyNfc2Body =>
      'Čtečka vybere aplikaci na kartě, ověří PIN a přečte záznam.';

  @override
  String get studyNfc3 => 'Podpis žádosti';

  @override
  String get studyNfc3Body =>
      'Telefon podepíše token klíčem uloženým v Android Keystore nebo v Secure Enclave na iOS.';

  @override
  String get studyNfc4 => 'Odeslání žádosti';

  @override
  String get studyNfc4Body =>
      'Aplikace odešle podepsanou žádost přes HTTPS k dalšímu zpracování.';

  @override
  String get studyRingDemo => 'Signál NatRing';

  @override
  String get studyRing1 => 'Příjem dat';

  @override
  String get studyRing1Body =>
      'Prsten odesílá údaje o srdeční činnosti do telefonu přes Bluetooth Low Energy.';

  @override
  String get studyRing2 => 'Kontrola paketů';

  @override
  String get studyRing2Body =>
      'TelemetryMapper kontroluje příchozí pakety a převádí je na hodnoty pro aplikaci.';

  @override
  String get studyRing3 => 'Dávkový zápis';

  @override
  String get studyRing3Body =>
      'Každé dvě sekundy uloží jediný zapisovací proces šifrovanou dávku do SQLCipher.';

  @override
  String get studyRing4 => 'Vykreslení EKG';

  @override
  String get studyRing4Body =>
      'TelemetryBloc aktualizuje živý 30sekundový záznam EKG. Ukládání běží nezávisle.';

  @override
  String get studySafetyDemo => 'Bezpečí rodiny';

  @override
  String get studySafety1 => 'Sdílení polohy';

  @override
  String get studySafety1Body =>
      'Služba na popředí v Androidu posílá polohu GPS propojené rodině přes Firebase.';

  @override
  String get studySafety2 => 'Kontrola hranice';

  @override
  String get studySafety2Body =>
      'MapsActivity porovnává vzdálenost obou telefonů s bezpečným poloměrem, který nastavil rodič.';

  @override
  String get studySafety3 => 'Upozornění rodiny';

  @override
  String get studySafety3Body =>
      'Překročení hranice nebo stisknutí SOS odešle upozornění propojenému rodiči.';

  @override
  String get studySafety4 => 'Spojení s rodinou';

  @override
  String get studySafety4Body =>
      'Rodič může reagovat v rodinném chatu nebo zahájit hlasový či videohovor přes WebRTC.';

  @override
  String get studyRecordDemo => 'Vyhledání záznamu';

  @override
  String get studyRecord1 => 'Otevření záznamu';

  @override
  String get studyRecord1Body =>
      'Pracovník otevře záznam. Obrazovka požádá svůj model zobrazení o data.';

  @override
  String get studyRecord2 => 'Kontrola mezipaměti';

  @override
  String get studyRecord2Body =>
      'Repozitář hledá uloženou kopii v paměti a místní databázi SQLite.';

  @override
  String get studyRecord3 => 'Načtení chybějících dat';

  @override
  String get studyRecord3Body =>
      'Pokud kopie chybí, aplikace získá záznam přes API a ověří formát odpovědi.';

  @override
  String get studyRecord4 => 'Zobrazení řádků';

  @override
  String get studyRecord4Body =>
      'Flutter vytváří řádky při posouvání. Další vyhledání může využít data z mezipaměti.';

  @override
  String get studyPhotoDemo => 'Nahrání příběhu';

  @override
  String get studyPhoto1 => 'Pořízení snímku';

  @override
  String get studyPhoto1Body =>
      'Fotoaparát předá snímek do Flutteru přes nativní kanál platformy.';

  @override
  String get studyPhoto2 => 'Příprava obrázku';

  @override
  String get studyPhoto2Body =>
      'Izolát na pozadí upraví velikost obrázku a zakóduje ho. Fotoaparát dál reaguje.';

  @override
  String get studyPhoto3 => 'Nahrání po částech';

  @override
  String get studyPhoto3Body =>
      'Aplikace posílá části souboru přímo do Amazon S3 přes předem podepsané adresy URL.';

  @override
  String get studyPhoto4 => 'Obnovení přenosu';

  @override
  String get studyPhoto4Body =>
      'Po obnovení připojení aplikace pokračuje v nahrávání zbývajících částí.';

  @override
  String get studyOrderDemo => 'Obnovení objednávky';

  @override
  String get studyOrder1 => 'Uložení objednávky';

  @override
  String get studyOrder1Body =>
      'Aplikace uloží objednávku v telefonu a přiřadí platbě jedinečný klíč.';

  @override
  String get studyOrder2 => 'Výpadek spojení';

  @override
  String get studyOrder2Body =>
      'Platba proběhne, ale spojení vypadne dříve, než telefon dostane potvrzení.';

  @override
  String get studyOrder3 => 'Bezpečný druhý pokus';

  @override
  String get studyOrder3Body =>
      'Telefon znovu odešle stejný klíč platby. Server rozpozná původní požadavek.';

  @override
  String get studyOrder4 => 'Potvrzení jedné platby';

  @override
  String get studyOrder4Body =>
      'Aplikace potvrdí původní objednávku bez dalšího stržení peněz.';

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
  String get aboutRecommendation =>
      '„Jeho práce je vždy na špičkové úrovni a vítá zpětnou vazbu i návrhy na zlepšení.“';

  @override
  String get aboutRecommendationSource => 'Doporučení na LinkedInu · překlad';

  @override
  String get studyRingIntro =>
      'Propojil jsem prsten s telefonem přes Bluetooth, aby lidé mohli sledovat srdeční aktivitu a spánek.';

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
      'V NatHealth jsem vedl návrh architektury tří mobilních aplikací pro pojistné nároky, data z chytrého prstenu a kontrolu dodržování předpisů.';

  @override
  String get studyNatChallenge =>
      'Papírové žádosti zdržovaly proplácení a zvyšovaly riziko podvodů.';

  @override
  String get studyNatBuilt =>
      'Propojil jsem jednu čtečku NFC s recepty, žádankami o vyšetření a úhradami v lékárnách.';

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
      'Přepracoval jsem obrazovky ve Flutteru pro zdravotníky kontrolující výsledky testů a pro studijní oddělení pracující se seznamy studentů.';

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
      'Vyvinul jsem dvě aplikace pro iOS a Android. Jedna sloužila k čerpání bodů v obchodech, druhá k natáčení a sdílení krátkých videí.';

  @override
  String get studySolChallenge =>
      'Před vydáním obou aplikací docházelo na některých telefonech s Androidem při natáčení k únikům paměti a zkreslení videa.';

  @override
  String get studySolBuilt =>
      'Vytvořil jsem čtečku poukazů, nahrávání fotek na pozadí a sdílené ovládací prvky ve Flutteru.';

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
      'Ve FuAIS jsem řešil výpadky spojení při placení objednávek a přehrávání tréninků.';

  @override
  String get studyFaisChallenge =>
      'Ztracené potvrzení mohlo vést k dvojí platbě. Úsporný režim mohl zastavit trénink.';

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
  String get projectNameNatHealth => 'Pojistné nároky v E-Health Gate';

  @override
  String get projectNameEskadenia => 'Aplikace pro nemocnice a školy';

  @override
  String get projectNameSolutions => 'Věrnostní odměny a videopříběhy';

  @override
  String get projectNameFais => 'Platby a přenos fitness lekcí';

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
  String get coverWorkedAtLabel => 'Pracoval v';

  @override
  String get heroFactPermitLabel => 'Pracovní povolení';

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
      'Pacienti čekali, než personál znovu přepíše údaje o pojištění.';

  @override
  String get projectSystemNatHealth =>
      'Flutter komunikuje se čtečkou v Kotlinu a Swiftu přes společné rozhraní.';

  @override
  String get projectRoleNatHealth =>
      'Vedl jsem integraci NFC pro recepty, laboratorní testy a pojistné nároky.';

  @override
  String get projectProblemEskadenia =>
      'Dlouhé zdravotní záznamy a seznamy studentů zpomalovaly starší tablety.';

  @override
  String get projectSystemEskadenia =>
      'Seznamy načítají nejdřív viditelné řádky a využívají záznamy z mezipaměti.';

  @override
  String get projectRoleEskadenia =>
      'Změřil jsem výkon pomalých obrazovek a postupně přepracoval jednotlivé funkce.';

  @override
  String get projectProblemSolutions =>
      'Pokladní potřebovali rychle skenovat kódy. Nahrávání velkých souborů blokovalo kameru.';

  @override
  String get projectSystemSolutions =>
      'Obě aplikace sdílejí komponenty Flutteru. Po výpadku připojení nahrávání fotek pokračuje.';

  @override
  String get projectRoleSolutions =>
      'Vytvořil jsem čtečku poukazů a přesunul zpracování fotek mimo hlavní vlákno.';

  @override
  String get projectProblemFais =>
      'Při výpadku spojení mohlo zmizet potvrzení platby nebo se zastavit přehrávání tréninku.';

  @override
  String get projectSystemFais =>
      'Opakovaná platba používá původní klíč. Vyrovnávací paměť videa se přizpůsobuje rychlosti sítě.';

  @override
  String get projectRoleFais =>
      'Zajistil jsem bezpečné opakování platby a přehrávání zvuku i při zamčené obrazovce.';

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
      'Uživatelé mohli sledovat 30 sekund EKG v reálném čase a prohlížet si fáze spánku.';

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
