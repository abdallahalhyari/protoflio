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
  String get keyboardHintArrows => 'Posunout nahoru nebo dolů';

  @override
  String get keyboardHintHome => 'První sekce';

  @override
  String get keyboardHintEnd => 'Poslední sekce';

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
  String get footerRightsReserved => '© 2027 Abdallah Alhyari';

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
      'Ověřování průkazů pojištěnců, měření chytrým prstenem a sledování stížností.';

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
      'S E-Health Gate kliniky nahradily papírové formuláře přiložením kartičky pojištěnce.';

  @override
  String get projectOutcomeEskadenia =>
      'Zdravotníci mohli procházet rozsáhlé záznamy pacientů a aplikace méně často padala.';

  @override
  String get projectOutcomeFais =>
      'Zákazníci mohli bezpečně zopakovat platbu. Zvuk tréninku hrál i po zamknutí telefonu.';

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
      'Zákazníci mohli využít poukázky i offline. Tvůrci mohli navázat na přerušené nahrávání fotek.';

  @override
  String get workSwipe => 'Další projekty zobrazíte přejetím nahoru';

  @override
  String workPosition(int current, int total) {
    return 'Projekt $current z $total';
  }

  @override
  String get contactHeaderTitle => 'Napište mi';

  @override
  String get skillsHeaderTitle => 'Dovednosti';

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
  String get studyNext => 'Další čtení';

  @override
  String get studyMore => 'Ostatní případové studie';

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
  String get studyChooseChapter => 'Vybrat kapitolu';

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
      'V systému E-Health Gate od NatHealth lékař přiloží kartu pojištěnce k tabletu, objedná vyšetření nebo předepíše lék a elektronicky obdrží schválení.';

  @override
  String get studyEskBackground =>
      'ESKA Carenet propojuje nemocniční oddělení od příjmu pacienta po propuštění, včetně laboratoře, radiologie a lékárny. ESKA Universities vede záznamy o studentech od zápisu po promoci.';

  @override
  String get studySolBackground =>
      'Solutions Now vyvíjí aplikace pro iOS a Android ve Flutteru. Příkladem z nabídky firmy je věrnostní aplikace Yalla, kde zákazníci sbírají body v obchodech a mění je za odměny.';

  @override
  String get studyFaisBackground =>
      'Future Advanced Internet Solutions (FuAIS) sídlí v jordánském Ammánu a vyvíjí weby a mobilní aplikace.';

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
  String get studyNatRoleBrief =>
      'Navrhl jsem jednotné rozhraní pro čtení několika typů čipových karet. S bezpečnostním týmem jsem také propojil každý nárok s telefonem, který ho odeslal.';

  @override
  String get studyRingRoleBrief =>
      'Navrhl jsem, jak telefon přijímá a ukládá údaje z prstenu NatRing. Živé zobrazení EKG jsem oddělil od zápisu do databáze.';

  @override
  String get studyNatOtherClaims => 'Jak E-Health Gate čte kartičky pojištěnců';

  @override
  String get studyNatOtherRing => 'Jak NatRing zaznamenává živé EKG';

  @override
  String get studyNatTicketsTitle => 'Sledování stížností pojišťoven';

  @override
  String get studyNatTickets =>
      'V aplikaci Compliance System mohou pojišťovny podat stížnost a sledovat ji podle čísla požadavku. U každé stížnosti vidí datum podání, stav a odpovědné oddělení. Seznam mohou filtrovat podle stavu nebo oddělení.';

  @override
  String get studyNatIntro =>
      'Pro E-Health Gate jsem vyvinul mobilní čtečku, která zdravotníkům umožňuje ověřovat průkazy pojištěnců na Androidu i iOS. V NatHealth jsem pracoval také na projektech NatRing, IrisGuard a Compliance System.';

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
  String get studyRingOutcome =>
      'Živá křivka EKG se plynule vykreslovala, zatímco telefon ukládal šifrovaná data každé dvě sekundy.';

  @override
  String get studyNatLesson =>
      'Pacient může kartu oddálit uprostřed čtení. Když jsem čtečku oddělil od obrazovky žádosti, mohl jsem přerušení otestovat i bez fyzické karty.';

  @override
  String get studyRingLesson =>
      'Živý graf a databáze pracují různou rychlostí. Díky oddělenému načasování aktualizací zůstala křivka EKG plynulá i při ukládání.';

  @override
  String get studyEskLesson =>
      'Převod po jednotlivých modulech nám umožnil ověřovat výkon na nemocničních tabletech za běžného provozu.';

  @override
  String get studySolLesson =>
      'Fotoaparát musel být připravený na další snímek, i když se ten předchozí ještě ukládal. Proto jsem zpracování fotek přesunul na pozadí.';

  @override
  String get studyFaisLesson =>
      'Po vypršení časového limitu víme jen to, že telefon nedostal odpověď. Platba už mohla proběhnout. Proto jsem ukládal objednávku a při každém opakování použil stejný klíč.';

  @override
  String get studyRaqibLesson =>
      'Nepřetržité sledování GPS vybíjelo baterii. Dnes bych pro upozornění využil geofencing v Androidu, při ukončení sledování odpojil posluchače, oznámení odesílal přes ověřené Cloud Functions a použil nativní WebRTC.';

  @override
  String get studyNatOutcome1 =>
      'U receptů, laboratorních vyšetření a lékárenských nároků nahradilo ruční zadávání jediné přiložení karty.';

  @override
  String get studyNatOutcome2 =>
      'Automatické kontroly udržovaly jednotný vzhled obrazovek NatRing i při přidávání funkcí.';

  @override
  String get studyNatOutcome3 =>
      'Díky tokenům vázaným na zařízení mohla služba ověřit, který telefon žádost odeslal.';

  @override
  String get studyNatOutcome4 =>
      'E-Health Gate, NatRing a Compliance System sdílejí modulární architekturu.';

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
      'Nemocniční personál mohl procházet rozsáhlé tabulky při 60 snímcích za sekundu. Během dlouhých směn aplikace méně padala.';

  @override
  String get studyEskOutcome1 =>
      'Dlouhé seznamy reagovaly plynule, protože aplikace vytvářela řádky až při posouvání do zobrazení.';

  @override
  String get studyEskOutcome2 =>
      'Nedávno zobrazené léky nebo známky si pracovníci mohli znovu otevřít bez čekání na síť.';

  @override
  String get studyEskOutcome4 =>
      'Během migrace týmy dál vydávaly aktualizace pro nemocnice, kliniky, univerzity a školy.';

  @override
  String get studySolIntro =>
      'Ve Flutteru jsem vytvořil dvě aplikace pro iOS a Android, jednu pro zákazníky obchodů a druhou pro sdílení krátkých videí.';

  @override
  String get studySolChallenge =>
      'Před vydáním obou aplikací docházelo na některých telefonech s Androidem při natáčení k únikům paměti a zkreslení videa.';

  @override
  String get studySolBuilt =>
      'Vytvořil jsem čtečku poukazů, nahrávání fotek na pozadí a sdílené ovládací prvky ve Flutteru.';

  @override
  String get studySolResult =>
      'Pokladní mohli načíst a uplatnit poukázku za méně než 300 ms. Obě aplikace vyšly včas.';

  @override
  String get studySolOutcome1 =>
      'Zákazníci mohli uplatnit uložené poukázky i při výpadku připojení v obchodě.';

  @override
  String get studySolOutcome2 =>
      'Oba týmy mohly opravit společný ovládací prvek jedinou změnou.';

  @override
  String get studySolOutcome3 =>
      'Uživatelé mohli plynule přecházet mezi příběhy, zatímco se fotky nahrávaly na pozadí.';

  @override
  String get studySolOutcome4 =>
      'Po výpadku spojení aplikace pokračovala od poslední dokončené části nahrávání.';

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
      'Více zákazníků dokončilo nákup a méně jich opustilo košík.';

  @override
  String get studyFaisOutcome2 =>
      'Podpoře chodilo méně hlášení o neúspěšných objednávkách.';

  @override
  String get studyFaisOutcome3 =>
      'Díky záznamům přehrávání jsem odhalil a opravil výpadky při živých trénincích.';

  @override
  String get archBriefMedia =>
      'Fotky se nahrávají na pozadí a zvuk při cvičení hraje i se zamčenou obrazovkou.';

  @override
  String get archBriefGeoSafety =>
      'V aplikaci RaqibJo mohou rodiny sdílet polohu, volat si a posílat nouzová upozornění.';

  @override
  String get archBriefPerf =>
      'Hledal jsem příčiny pomalých obrazovek a pádů a testoval opravy bez fyzických zařízení.';

  @override
  String get archBriefClean =>
      'Oddělil jsem pravidla pojištění od čtečky, abych mohl testovat žádosti bez fyzické karty.';

  @override
  String get archBriefOffline =>
      'Uložené záznamy a odměny jsou dostupné offline. Po obnovení připojení aplikace změny synchronizuje.';

  @override
  String get archBriefAuth =>
      'Přihlášení jsem svázal s telefonem uživatele, abych chránil údaje pacientů při zkopírování tokenu.';

  @override
  String get archBriefState =>
      'Díky jedinému zdroji dat zobrazuje aplikace stejné hodnoty na všech obrazovkách.';

  @override
  String get archBriefDesign =>
      'Vytvořil jsem společné šablony, aby načítání, chyby a opakování akcí fungovaly v celé aplikaci stejně.';

  @override
  String get skillsCore => 'Hlavní dovednosti';

  @override
  String get skillsAll => 'Všechny dovednosti';

  @override
  String get skillsTools => 'Nástroje a postupy';

  @override
  String get skillPrevious => 'Předchozí dovednost';

  @override
  String get skillNext => 'Další dovednost';

  @override
  String get engineeringDiagram => 'Interaktivní schéma';

  @override
  String get archPlainClean =>
      'Oddělil jsem čtečky karet a proudy BLE za repozitáře v NatHealth a rozčlenil nemocniční aplikace na samostatné balíčky v ESKADENIA Software.';

  @override
  String get archPlainOffline =>
      'Lékařské záznamy, věrnostní poukazy i rozpracované objednávky se ukládají lokálně do šifrovaného SQLite a bezpečně synchronizují pomocí idempotence.';

  @override
  String get archPlainNfc =>
      'Personál kliniky ověří pojištění přiložením karty bez ručního přepisování údajů.';

  @override
  String get archPlainRing =>
      'Telefon zobrazuje živé EKG a na pozadí ukládá údaje z chytrého prstenu.';

  @override
  String get archPlainAuth =>
      'Od hardwarově vázaných JWT v NatHealth přes role v ESKADENIA až po ověření rodinných účtů v aplikaci RaqibJo.';

  @override
  String get archPlainState =>
      'Od striktní architektury BLoC v NatHealth po MVVM modely držící 60 FPS na hustých nemocničních seznamech v ESKADENIA Software.';

  @override
  String get archPlainDesign =>
      'Sjednotil jsem sémantické tokeny a šablony v NatHealth i přepínatelná témata pro obchodníky v Solutions Now IT.';

  @override
  String get archPlainMedia =>
      'Dart izoláty na pozadí kódují snímky kamery pro obnovitelné nahrávání na S3, zatímco adaptivní buffer chrání přehrávání cvičení při výpadcích sítě.';

  @override
  String get archPlainGeoSafety =>
      'Navrženo pro RaqibJo: stálá androidová služba polohy na popředí, bezpečný okruh na mapě, nouzová SOS upozornění FCM a rodinné hovory WebRTC.';

  @override
  String get archPlainPerf =>
      'Profilování paměti a snímků v DevTools, síťové interceptory, diagnostika pádů se záznamy serveru a testy s náhradním hardwarem napříč pěti projekty.';

  @override
  String get skillWearables => 'Bluetooth zařízení';

  @override
  String get skillOffline => 'Synchronizace';

  @override
  String get skillSecurity => 'Přihlášení';

  @override
  String get skillNfc => 'Karty NFC';

  @override
  String get skillFlutterBrief =>
      'Ve Flutteru vyvíjím aplikace pro iOS a Android od zdravotních záznamů po věrnostní programy.';

  @override
  String get skillAndroidBrief =>
      'V Kotlinu a Javě zajišťuji čtení karet a běh úloh na pozadí v Androidu.';

  @override
  String get skillRingBrief =>
      'Propojil jsem chytrý prsten s telefonem pro sledování srdeční aktivity a spánku.';

  @override
  String get skillOfflineBrief =>
      'Data zůstávají dostupná i bez připojení a po návratu do sítě se synchronizují.';

  @override
  String get skillNfcBrief =>
      'Vytvořil jsem čtečku, kterou kliniky používají k ověření pojištění a podání žádostí.';

  @override
  String get skillAuthBrief =>
      'Záznamy pacientů chráním tím, že každé přihlášení vážu na zařízení, ze kterého začalo.';

  @override
  String get skillQrBrief =>
      'Do mobilních aplikací přidávám čtení QR a čárových kódů.';

  @override
  String get skillAlgoBrief =>
      'Algoritmy a datové struktury využívám k testování a zrychlení aplikací.';

  @override
  String get skillIosBrief =>
      'Se základy Swiftu propojuji Flutter s funkcemi iOS.';

  @override
  String get skillArchBrief =>
      'Odděluji obrazovky od logiky aplikace, aby šlo změny testovat samostatně.';

  @override
  String get skillDesignBrief =>
      'Vytvářím opakovaně použitelné komponenty pro rychlejší vývoj jednotných obrazovek.';

  @override
  String get skillGitBrief => 'Před vydáním kontroluji kód a testuji změny.';

  @override
  String get skillSqlBrief =>
      'Pracuji s databázemi SQL na serveru a SQLite v telefonu.';

  @override
  String get skillCryptoBrief =>
      'Citlivá data uložená v telefonu chráním šifrováním.';

  @override
  String get skillApiBrief =>
      'Propojuji mobilní aplikace s firemními systémy a ošetřuji přerušené požadavky.';

  @override
  String get skillFirebaseBrief =>
      'Firebase používám v mobilních aplikacích pro zákazníky.';

  @override
  String get skillCdnBrief =>
      'Přes CloudFront doručuji média a soubory aplikací.';

  @override
  String get skillHealthBrief =>
      'Vyvíjím nástroje pro pojištění, záznamy pacientů a nositelná zařízení.';

  @override
  String get skillCommerceBrief =>
      'Pracuji na nákupních, skladových a podnikových aplikacích v arabštině a angličtině.';

  @override
  String get skillLanguageBrief =>
      'S mezinárodními týmy pracuji v angličtině. Mým rodným jazykem je arabština.';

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
  String get archTopicClean => 'Čistá architektura';

  @override
  String get archTopicOffline => 'Synchronizace dat';

  @override
  String get archTopicNfc => 'Chytré karty NFC';

  @override
  String get archTopicKeystore => 'Bezpečné přihlášení';

  @override
  String get archTopicState => 'Stav aplikace';

  @override
  String get archTopicTelemetry => 'Nositelná zařízení';

  @override
  String get archTopicDesignSystem => 'Design systémy';

  @override
  String get archTopicMediaIsolates => 'Média v izolátech a streaming';

  @override
  String get archTopicGeoSafety => 'Živé GPS a WebRTC';

  @override
  String get archTopicPerfObservability => 'Profilování a pojistky kvality';

  @override
  String get uiReadCaseStudy => 'Číst případovou studii';

  @override
  String get natHealthCardTitle => 'Projekty ve zdravotnictví';

  @override
  String get natHealthCardProjects =>
      'E-Health Gate, NatRing, IrisGuard a systém pro stížnosti pojišťoven.';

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
      'Rodiče a děti se přihlašovali s různými oprávněními a jejich účty zůstaly propojené.';

  @override
  String get studyRaqibOutcome2 =>
      'Rodiče mohli na mapě vymezit bezpečnou oblast a dostat upozornění, když ji dítě opustilo.';

  @override
  String get studyRaqibOutcome3 =>
      'Děti mohly jedním klepnutím odeslat SOS. Rodina se pak mohla spojit přes chat, hlasový hovor nebo video.';

  @override
  String get workBandClientEyebrow => 'Klientské systémy';

  @override
  String get workBandIndependentEyebrow => 'Živý prototyp a bakalářka';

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

  @override
  String get studyNatProblem1 =>
      'Před E-Health Gate přepisoval personál klinik a lékáren údaje o pojištění ručně z papírových poukazů. Pacient tak musel čekat, než pracovník ověřil recept nebo požádal o schválení vyšetření.';

  @override
  String get studyNatProblem2 =>
      'Stejné ověření karty muselo fungovat na obrazovkách diagnóz, laboratoře, radiologie i lékárny na Androidu i iOS. Předčasné oddálení karty mohlo kteroukoli z těchto kontrol přerušit.';

  @override
  String get studyRingProblem1 =>
      'NatRing musel vykreslovat živé 30sekundové EKG a zároveň ukládat hodnoty z Bluetooth prstenu. Zápis každého paketu zvlášť mohl narušit plynulost křivky.';

  @override
  String get studyRingProblem2 =>
      'Bluetooth spojení se může uprostřed měření přerušit. Bylo třeba vyřešit automatické znovupřipojení a šifrované ukládání bez zpomalení živého náhledu.';

  @override
  String get studyNatArchIntro =>
      'Kotlin a Swift předávají data karty do Flutteru přes platform channels. Klíče zařízení podepíší každý požadavek před odesláním přes HTTPS, WorkManager zajišťuje úlohy na pozadí a kontroly při spuštění ověřují pořadí načítání závislých modulů.';

  @override
  String get studyNatCh1Title => 'Protokol ISO-7816 APDU';

  @override
  String get studyNatCh1S1Layer => 'Hardware';

  @override
  String get studyNatCh1S1Title => 'Nízkoúrovňové APDU a procesy E-Health Gate';

  @override
  String get studyNatCh1S1Body =>
      'NFCCardReader jsem postavil kolem tří příkazů ISO-7816: vybere aplikaci na kartě, ověří PIN a přečte data. Kotlin a Swift vracejí výsledek do Flutteru pro recepty, laboratorní testy, radiologii, fyzioterapii, lékárny a pojistné nároky.';

  @override
  String get studyNatCh1S2Layer => 'Bezpečnost';

  @override
  String get studyNatCh1S2Title => 'Hardwarově vázané podepisování';

  @override
  String get studyNatCh1S2Body =>
      'Privátní klíče zůstávají v Android Keystore nebo iOS Secure Enclave. Každé čtení vygeneruje podepsaný token vázaný na zařízení, takže server může ověřit původ žádosti.';

  @override
  String get studyNatCh1S3Layer => 'Odolnost';

  @override
  String get studyNatCh1S3Title => 'Obnova při předčasném oddálení karty';

  @override
  String get studyNatCh1S3Body =>
      'Když uživatel kartu během příkazu oddálí, aplikace po vypršení limitu srovná svůj stav a přerušenou výměnu zopakuje.';

  @override
  String get studyRingArchIntro =>
      'NatRing posílá naměřená data z Bluetooth do TelemetryBloc pro živé zobrazení. Jediný zapisovač ukládá šifrované dávky každé dvě sekundy, aby křivka EKG plynula i během zápisu na disk.';

  @override
  String get studyNatCh2Title => 'Telemetrie NatRing BLE a TelemetryBloc';

  @override
  String get studyNatCh2S1Layer => 'Zpracování dat';

  @override
  String get studyNatCh2S1Title =>
      'Dávkový zápis do SQLCipher jedním zapisovačem (ADR-0001)';

  @override
  String get studyNatCh2S1Body =>
      'VitalsIngestionService sbírá naměřená data po dobu dvou sekund, TelemetryMapper převádí pakety na metriky a jediný zapisovač uloží dávku do SQLCipher. Příznak sestavení umožňuje změnu bezpečně vrátit.';

  @override
  String get studyNatCh2S2Layer => 'Biometrie';

  @override
  String get studyNatCh2S2Title => 'Živé 30s EKG, tréninky a export do FHIR';

  @override
  String get studyNatCh2S2Body =>
      'Během 30sekundového EKG aplikace vyhodnocuje kvalitu signálu a rozlišuje sinusový rytmus, fibrilaci síní i nezařazené záznamy. Sleduje také tep, SpO2, HRV, spánek a 12 režimů cvičení s exportem do PDF, CSV a FHIR.';

  @override
  String get studyNatCh2S3Layer => 'Sjednocení';

  @override
  String get studyNatCh2S3Title => 'Postupné sjednocení telemetrie (ADR-0004)';

  @override
  String get studyNatCh2S3Body =>
      'Jednorázová měření a průběžná data z Bluetooth měla oddělené cesty. Převedl jsem je postupně do TelemetryBloc, aby šla každá úprava testovat samostatně.';

  @override
  String get studyNatCh3Title =>
      'Synchronizace na pozadí a správa architektury';

  @override
  String get studyNatCh3S1Layer => 'Synchronizace';

  @override
  String get studyNatCh3S1Title => 'Šifrovaný SQLCipher a úlohy WorkManager';

  @override
  String get studyNatCh3S1Body =>
      'SQLCipher šifruje lokální data pomocí AES-256. WorkManager a BGTaskScheduler řeší kontroly stavu, obnovu tokenů a plánovanou synchronizaci s postupným prodlužováním prodlev mezi opakováními.';

  @override
  String get studyNatCh3S2Layer => 'Standardy';

  @override
  String get studyNatCh3S2Title =>
      'Tmavé UI a jednotné šablony AppScreen (ADR-0003)';

  @override
  String get studyNatCh3S2Body =>
      'Sjednotil jsem obrazovky na šablony AppScreen a přidal automatické kontroly do CI. Přehled používá stejné komponenty pro měření, připravenost i milníky a startovací kontroly hlídají pořadí závislostí.';

  @override
  String get studyNatCh3S3Layer => 'Přístupnost a testy';

  @override
  String get studyNatCh3S3Title =>
      'Redukce pohybu u EKG a testy s náhradním hardwarem (ADR-0002)';

  @override
  String get studyNatCh3S3Body =>
      'Přerušované čtení jsem testoval přes maketu NFC kanálu. Zobrazení EKG respektuje omezený pohyb a překresluje jen měnící se stopu. AppLogger neukládá osobní údaje.';

  @override
  String get studyEskProblem1 =>
      'Lékař otevírající laboratorní výsledek i univerzitní referent procházející seznam studentů naráželi na stejné zpomalení. Dlouhé seznamy se při posouvání zadrhávaly a na starších odděleních paměť na tabletech narůstala až k pádu aplikace.';

  @override
  String get studyEskProblem2 =>
      'Ve stávajících Flutter aplikacích závisely obrazovky přímo na databázových modelech. Změna sdíleného formátu dat mohla rozbít nesouvisející obrazovku. Závislosti jsme museli nahradit za plného provozu.';

  @override
  String get studyEskRole1 =>
      'Vedl jsem refaktoring ve Flutteru napříč obrazovkami pro nemocnice, kliniky, laboratoře, radiologii a lékárny i v aplikacích pro školy, univerzity a školicí centra.';

  @override
  String get studyEskRole2 =>
      'Pomocí Flutter DevTools a Android Profileru jsem na nemocničních tabletech dohledával nárůsty paměti a zbytečné překreslování.';

  @override
  String get studyEskRole3 =>
      'Postupně jsem každou funkci vyčlenil do samostatného balíčku s view modelem, typovanými odpověďmi API a mezipamětí, takže týmy mohly dál vydávat aktualizace.';

  @override
  String get studyEskArchIntro =>
      'Obrazovky sledují své view modely přes streamy a ValueNotifiery. Repozitář obsluhuje požadavky z místní mezipaměti nebo přes REST službu a service locator dovoluje v testech podvrhnout falešný repozitář bez úprav UI.';

  @override
  String get studyEskCh1Title => 'Vyčlenění modulárních balíčků';

  @override
  String get studyEskCh1S1Layer => 'Audit';

  @override
  String get studyEskCh1S1Title => 'Zmapování závislostí';

  @override
  String get studyEskCh1S1Body =>
      'Před oddělením klinických modulů, jako je lékárna či radiologie, od administrativy jsem zmapoval cyklické závislosti a sdílený stav.';

  @override
  String get studyEskCh1S2Layer => 'Oddělení';

  @override
  String get studyEskCh1S2Title => 'Jeden balíček pro jednu funkci';

  @override
  String get studyEskCh1S2Body =>
      'Každá funkce získala vlastní Dart balíček s malým veřejným rozhraním, zatímco sdílený balíček zajišťoval přihlášení, síť, stylování a úložiště.';

  @override
  String get studyEskCh1S3Layer => 'Injektáž';

  @override
  String get studyEskCh1S3Title => 'Service locator a repozitáře';

  @override
  String get studyEskCh1S3Body =>
      'REST klienta jsem ukryl za repozitář, takže testy mohly nahradit síť falešným repozitářem a spustit funkci bez startu celé aplikace.';

  @override
  String get studyEskCh2Title => 'Vykreslování hustých obrazovek';

  @override
  String get studyEskCh2S1Layer => 'Výřez obrazovky';

  @override
  String get studyEskCh2S1Title => 'Vlastní slivery a postupné načítání';

  @override
  String get studyEskCh2S1Body =>
      'Vnořené seznamy jsem nahradil za CustomScrollView a SliverList. Dlouhé rozpisy, laboratorní výsledky i katalogy předmětů vytvářejí řádky až při vstupu do zobrazení.';

  @override
  String get studyEskCh2S2Layer => 'Mezipaměť';

  @override
  String get studyEskCh2S2Title =>
      'Dvouúrovňová cache a prevence duplicitních dotazů';

  @override
  String get studyEskCh2S2Body =>
      'Aplikace nejprve zkontroluje rychlou paměť a poté indexované SQLite. Opakované dotazy na lékaře, léky nebo známky se obejdou bez dalšího síťového požadavku.';

  @override
  String get studyEskCh2S3Layer => 'Rasterizace';

  @override
  String get studyEskCh2S3Title => 'Levnější vykreslování a ořez';

  @override
  String get studyEskCh2S3Body =>
      'Odstranil jsem nadbytečné vrstvy průhlednosti a ořezu. RepaintBoundary odděluje statická záhlaví od každého posunu, takže husté nemocniční tabulky udržely 60 FPS.';

  @override
  String get studyEskCh3Title => 'Zpracování chyb';

  @override
  String get studyEskCh3S1Layer => 'Síť';

  @override
  String get studyEskCh3S1Title => 'Síťové interceptory';

  @override
  String get studyEskCh3S1Body =>
      'Přidal jsem časové limity, obnovu tokenů a opakované pokusy s rostoucí prodlevou pro nestabilní Wi-Fi na nemocničních odděleních.';

  @override
  String get studyEskCh3S2Layer => 'Validace';

  @override
  String get studyEskCh3S2Title => 'Typované API kontrakty';

  @override
  String get studyEskCh3S2Body =>
      'Vygenerované modely v Dartu kontrolují odpovědi dříve, než dorazí k UI. Repozitář může nahlásit neplatné pole, aniž by selhalo vykreslení obrazovky.';

  @override
  String get studyEskCh3S3Layer => 'Diagnostika';

  @override
  String get studyEskCh3S3Title => 'Hlášení pádů a logování';

  @override
  String get studyEskCh3S3Body =>
      'Hlášení pádů obsahují sled událostí před chybou, což pomohlo odhalit potíže projevující se až po hodinách používání.';

  @override
  String get studySolProblem1 =>
      'Zákazník předloží u pokladny poukaz a pokladní ho musí naskenovat i při slabém signálu v obchodě. Jednotliví obchodníci navíc potřebují vlastní vizuální styl na telefonech i tabletech.';

  @override
  String get studySolProblem2 =>
      'Druhá aplikace měla jiné úzké hrdlo: pořízení příběhu mohlo na středně výkonných telefonech zamrazit náhled a nahrávání více velkých fotek najednou vyčerpávalo paměť. Obě aplikace ale musely vyjít v termínu.';

  @override
  String get studySolRole1 =>
      'Vytvořil jsem čtení čárových i QR kódů pro poukázky a ukládal získané odměny do šifrované mezipaměti pro případ výpadku signálu.';

  @override
  String get studySolRole2 =>
      'Připravil jsem náhled kamery a ovládání blesku, přesunul kompresi i čištění metadat mimo hlavní vlákno a přidal navazující upload na S3.';

  @override
  String get studySolRole3 =>
      'Vytvořil jsem sdílené prvky ve Flutteru a typované REST modely, aby obchodníci mohli měnit vzhled bez nového sestavení aplikace.';

  @override
  String get studySolArchIntro =>
      'Kamera posílá surové snímky přes platform channel. Izoláty na pozadí upraví velikost, vodoznak a zakódují obrázek bez zasekávání rozhraní. Ve věrnostní aplikaci se při změně motivu přestaví jen dotčené widgety.';

  @override
  String get studySolCh1Title =>
      'Komprese v izolátu na pozadí a práce s kamerou';

  @override
  String get studySolCh1S1Layer => 'Kamera';

  @override
  String get studySolCh1S1Title => 'Hardwarově akcelerovaná kamera';

  @override
  String get studySolCh1S1Body =>
      'Propojil jsem náhled s ovladačem kamery a přidal ostření klepnutím, zámek expozice a blesk pro horší světelné podmínky.';

  @override
  String get studySolCh1S2Layer => 'Izoláty';

  @override
  String get studySolCh1S2Title => 'Kódování v izolátu na pozadí';

  @override
  String get studySolCh1S2Body =>
      'Dart izolát upraví orientaci, zmenší snímek a zakóduje ho do JPEG, zatímco obrazovka kamery zůstává plynulá.';

  @override
  String get studySolCh1S3Layer => 'Nahrávání';

  @override
  String get studySolCh1S3Title => 'Přímé vícedílné nahrávání na S3';

  @override
  String get studySolCh1S3Body =>
      'Aplikace nahrává snímky po částech přímo do S3 pomocí předem podepsaných URL. Výpadek spojení tak přeruší jen nedokončené části.';

  @override
  String get studySolCh2Title =>
      'Systém designu pro více značek a věrnostní logika';

  @override
  String get studySolCh2S1Layer => 'Tokeny';

  @override
  String get studySolCh2S1Title => 'Motivy pro jednotlivé obchodníky za běhu';

  @override
  String get studySolCh2S1Body =>
      'Konfigurace obchodníka dodává barvy, velikosti písma i zaoblení za běhu a překreslí pouze dotčené komponenty.';

  @override
  String get studySolCh2S2Layer => 'Čtečka kódů';

  @override
  String get studySolCh2S2Title => 'Skenování čárových a QR kódů';

  @override
  String get studySolCh2S2Body =>
      'Kamera přečte kód poukázky a místně ověří jeho kontrolní součet. Pokladní mohli poukaz uplatnit pod 300 milisekund.';

  @override
  String get studySolCh2S3Layer => 'Mezipaměť';

  @override
  String get studySolCh2S3Title => 'Offline uložení kupónů';

  @override
  String get studySolCh2S3Body =>
      'Aplikace ukládá odměny a kódy v šifrovaném úložišti, aby šly uplatnit i při ztrátě signálu v prodejně.';

  @override
  String get studySolCh3Title => 'Profilování výkonu a doladění rozhraní';

  @override
  String get studySolCh3S1Layer => 'Vykreslování';

  @override
  String get studySolCh3S1Title => 'Virtualizace sociálního feedu';

  @override
  String get studySolCh3S1Body =>
      'Omezil jsem počet obrázků držených v paměti a karty příběhů stavěl až při vstupu do výřezu obrazovky.';

  @override
  String get studySolCh3S2Layer => 'Animace';

  @override
  String get studySolCh3S2Title => 'Odezva na gesta';

  @override
  String get studySolCh3S2Body =>
      'Krátké animace a haptická odezva potvrzují uplatnění poukazu, lajk příběhu nebo otočení věrnostní karty.';

  @override
  String get studySolCh3S3Layer => 'Sdílení';

  @override
  String get studySolCh3S3Title => 'Společná knihovna komponent';

  @override
  String get studySolCh3S3Body =>
      'Oba týmy používaly stejná tlačítka, vstupy, spodní listy i notifikace, takže každá oprava pomohla oběma aplikacím.';

  @override
  String get studyFaisProblem1 =>
      'Ve Future Advanced Internet Solutions (FuAIS) mohl nakupující úspěšně zaplatit a ztratit spojení dřív, než dorazilo potvrzení. Opakování hrozilo dvojí platbou a odchod z aplikace ztrátou objednávky.';

  @override
  String get studyFaisProblem2 =>
      'Při sledování tréninku mohlo zamčení telefonu zastavit zvuk a náhlý pokles rychlosti sítě zaseknout video uprostřed cvičení.';

  @override
  String get studyFaisRole1 =>
      'Propojil jsem nákupní obrazovky ve Flutteru a nativním Androidu s platebními API, každou objednávku uložil lokálně a při opakování znovu použil původní klíč platby.';

  @override
  String get studyFaisRole2 =>
      'Vyvinul jsem WebRTC streamování pro fitness aplikaci, přizpůsobil buffer rychlosti sítě a zajistil přehrávání pomocí Android foreground služby.';

  @override
  String get studyFaisRole3 =>
      'Propojoval jsem hlášení pádů se záznamy ze serveru a časy přehrávání, abych odhalil chyby projevující se až v produkci.';

  @override
  String get studyFaisArchIntro =>
      'Pokladna ukládá každý přechod stavu do lokální SQL databáze, aby šla přerušená objednávka dokončit. U přehrávání komunikuje Flutter s nativním zvukem a videem Androidu a buffer se průběžně přizpůsobuje rychlosti sítě.';

  @override
  String get studyFaisCh1Title => 'Transakční nákupní proces a idempotence';

  @override
  String get studyFaisCh1S1Layer => 'Integrita';

  @override
  String get studyFaisCh1S1Title => 'Klíč idempotence generovaný na klientu';

  @override
  String get studyFaisCh1S1Body =>
      'Aplikace pro každou novou platbu vytvoří UUID. Při vypršení času odešle opakovaný pokus stejné UUID, aby server rozpoznal tentýž požadavek.';

  @override
  String get studyFaisCh1S2Layer => 'Stavový automat';

  @override
  String get studyFaisCh1S2Title => 'Předvídatelná navigace v pokladně';

  @override
  String get studyFaisCh1S2Body =>
      'Košík, doručení, platbu i potvrzení jsem oddělil do jasných stavů, takže během čekání na platbu nejde omylem spustit další platbu.';

  @override
  String get studyFaisCh1S3Layer => 'Uložení';

  @override
  String get studyFaisCh1S3Title => 'Objednávka nejprve uložená lokálně';

  @override
  String get studyFaisCh1S3Body =>
      'Před odesláním požadavku aplikace uloží košík a objednávku do SQLite, takže i po ukončení procesu Androidem může navázat.';

  @override
  String get studyFaisCh2Title => 'Streamování médií bez výpadků';

  @override
  String get studyFaisCh2S1Layer => 'Životní cyklus';

  @override
  String get studyFaisCh2S1Title => 'Foreground služba a audio fokus';

  @override
  String get studyFaisCh2S1Body =>
      'Pomocí foreground služby, notifikace přehrávače a posluchače audio fokusu hraje zvuk i při přepnutí aplikace nebo zamčení obrazovky.';

  @override
  String get studyFaisCh2S2Layer => 'Vyrovnávací paměť';

  @override
  String get studyFaisCh2S2Title => 'Adaptivní bufferování';

  @override
  String get studyFaisCh2S2Body =>
      'Přehrávač odhaduje rychlost z posledních přenosů a upravuje velikost bufferu zvuku i videa, aby nedocházelo k výpadkům.';

  @override
  String get studyFaisCh2S3Layer => 'Telemetrie';

  @override
  String get studyFaisCh2S3Title => 'Sledování kvality přehrávání';

  @override
  String get studyFaisCh2S3Body =>
      'Měřil jsem čas spuštění, datový tok i prázdné buffery, což pomohlo izolovat úzká místa v síti a doladit doručování obsahu.';

  @override
  String get studyFaisCh3Title => 'Diagnostika založená na datech';

  @override
  String get studyFaisCh3S1Layer => 'Monitoring';

  @override
  String get studyFaisCh3S1Title => 'Síťové interceptory';

  @override
  String get studyFaisCh3S1Body =>
      'Zaznamenával jsem odezvu, velikost dat a stavové kódy k odhalení pomalých koncových bodů dříve, než si jich všimli uživatelé.';

  @override
  String get studyFaisCh3S2Layer => 'Analýza';

  @override
  String get studyFaisCh3S2Title => 'Dohledání hlavní příčiny';

  @override
  String get studyFaisCh3S2Body =>
      'Porovnával jsem pády se záznamy ze serveru a odhalil případy, kdy si aplikace a starší služby vykládaly stejnou odpověď odlišně.';

  @override
  String get studyFaisCh3S3Layer => 'Efektivita';

  @override
  String get studyFaisCh3S3Title => 'Rychlejší zpracování JSON';

  @override
  String get studyFaisCh3S3Body =>
      'Z katalogu jsem parsoval jen pole potřebná pro aktuální obrazovku, čímž klesla paměťová náročnost rozsáhlého vyhledávání.';

  @override
  String get studyRaqibShareTitle =>
      'RaqibJo — absolventský projekt pro Android';

  @override
  String get studyRaqibProblem1 =>
      'Ve své bakalářské práci ze softwarového inženýrství na Univerzitě Al-Hussein Bin Talal jsem RaqibJo postavil kolem reakce rodiny na výstrahu. Rodič potřeboval zkontrolovat mapu, poznat opuštění bezpečné zóny a v téže aplikaci zahájit chat nebo videohovor.';

  @override
  String get studyRaqibProblem2 =>
      'Aktualizace polohy musely běžet i při vypnutém displeji pomocí služby na popředí s trvalým oznámením, zatímco obě zařízení udržovala v souladu členství v rodině, notifikační tokeny, bezpečné zóny a zprávy.';

  @override
  String get studyRaqibRole1 =>
      'Celou nativní aplikaci pro Android jsem napsal v Javě, od registrace a propojení rodiny až po živé sdílení polohy.';

  @override
  String get studyRaqibRole2 =>
      'Propojil jsem službu GPS na popředí s Firebase a v MapsActivity vytvořil živou mapu, nastavitelný poloměr a kontrolu opuštění zóny.';

  @override
  String get studyRaqibRole3 =>
      'Přidal jsem jednodotykové SOS upozornění, rodinný chat a hlasové i videohovory přes PeerJS a WebRTC.';

  @override
  String get studyRaqibArchIntro =>
      'Po ověření e-mailu ukládá Firestore roli uživatele a ID rodiny. Firebase Realtime Database pak průběžně synchronizuje souřadnice na mapě, bezpečný poloměr, tokeny oznámení a rodinný chat.';

  @override
  String get studyRaqibCh1Title => 'GPS sledování na popředí a párování rodiny';

  @override
  String get studyRaqibCh1S1Layer => 'Účty a role';

  @override
  String get studyRaqibCh1S1Title => 'Propojení účtů rodiče a dítěte';

  @override
  String get studyRaqibCh1S1Body =>
      'Registrace dělí účty na roli rodiče a dítěte s e-mailovým ověřením přes Firebase Authentication a dokumenty ve Firestore indexovanými pod společným rodinným klíčem parentid.';

  @override
  String get studyRaqibCh1S2Layer => 'Poloha';

  @override
  String get studyRaqibCh1S2Title => 'Trvalá služba na popředí';

  @override
  String get studyRaqibCh1S2Body =>
      'LocationServices běží na vlastním NotificationChannel přes FusedLocationProviderClient s vysokou přesností, takže sledování pokračuje i na pozadí.';

  @override
  String get studyRaqibCh1S3Layer => 'Živá synchronizace';

  @override
  String get studyRaqibCh1S3Title => 'Vymezené cesty v Realtime Database';

  @override
  String get studyRaqibCh1S3Body =>
      'Aktuální zeměpisná šířka a délka dítěte se zapisují pod větev rodičovské rodiny, aby zařízení rodičů okamžitě viděla pohyb.';

  @override
  String get studyRaqibCh2Title => 'Perimetr na Google Mapách a hlídání zóny';

  @override
  String get studyRaqibCh2S1Layer => 'Vizualizace';

  @override
  String get studyRaqibCh2S1Title => 'Hybridní mapa a vrstva bezpečného kruhu';

  @override
  String get studyRaqibCh2S1Body =>
      'Google Mapy kombinují hybridní satelitní podklad, značky členů rodiny a červenou poloprůhlednou kružnici, jejíž poloměr v kilometrech volí rodič.';

  @override
  String get studyRaqibCh2S2Layer => 'Oprávnění';

  @override
  String get studyRaqibCh2S2Title => 'Nastavení poloměru jen pro rodiče';

  @override
  String get studyRaqibCh2S2Body =>
      'Výběr bezpečného poloměru je v rozhraní omezen na rodičovské účty a zvolená hodnota se synchronizuje přes Firebase Realtime Database.';

  @override
  String get studyRaqibCh2S3Layer => 'Detekce';

  @override
  String get studyRaqibCh2S3Title => 'Výpočet povrchové vzdálenosti';

  @override
  String get studyRaqibCh2S3Body =>
      'Mezi souřadnicemi rodiče a dítěte se počítá vzdálenost v metrech vůči zvolenému poloměru a při překročení hranice odejde urgentní oznámení.';

  @override
  String get studyRaqibCh3Title => 'SOS tlačítko, rodinný chat a hovory WebRTC';

  @override
  String get studyRaqibCh3S1Layer => 'Spouštěč SOS';

  @override
  String get studyRaqibCh3S1Title => 'Okamžité rozeslání oznámení rodině';

  @override
  String get studyRaqibCh3S1Body =>
      'Help_Press dohledá registrované FCM tokeny rodiny pod uzlem rodiče (mimo odesílatele) a rozešle prioritní push oznámení Firebase Cloud Messaging přímo na zamčené obrazovky.';

  @override
  String get studyRaqibCh3S2Layer => 'Zprávy';

  @override
  String get studyRaqibCh3S2Title => 'Rodinný chat a posílání fotek';

  @override
  String get studyRaqibCh3S2Body =>
      'Skupinová konverzace v ChatRoom využívá posluchače Firebase Realtime Database, vlastní adaptéry, focení přes FileProvider a ukládání snímků do Firebase Storage.';

  @override
  String get studyRaqibCh3S3Layer => 'Audio / Video';

  @override
  String get studyRaqibCh3S3Title => 'Hovorový most PeerJS WebRTC';

  @override
  String get studyRaqibCh3S3Body =>
      'V WebView přes JavascriptInterface běží lokální i vzdálený video stream PeerJS s nativním přepínáním ztlumení mikrofonu a kamery.';

  @override
  String get skillTierPrimary => 'Hlavní specializace';

  @override
  String get skillTierProduction => 'Denní produkční praxe';

  @override
  String get skillTierFoundations => 'Meziplatformní základy';

  @override
  String get skillsProvenInLabel => 'Ověřeno v produkci';

  @override
  String get skillsViewBlueprint => 'Architektura systému';

  @override
  String skillsViewBlueprintSemantics(String topic) {
    return 'Otevřít interaktivní architektonický plán pro $topic';
  }

  @override
  String get skillsContractLabel => 'Produkční vzor';

  @override
  String get skillDetailFlutter =>
      'Produkční vývoj ve Flutteru a Dartu pro zdravotnictví, nositelnou elektroniku, e-learning, obchod a média: oddělení stavů v BLoC/Cubit, navigace GoRouter StatefulShellRoute, vlastní CustomPainter grafy (EKG a hypnogramy spánku), platform channels, šablony obrazovek vynucené v CI a profilování v DevTools.';

  @override
  String get skillDetailBle =>
      'Průběžné vyhledávání a párování chytrého prstenu přes BLE, obnova spojení a živý sběr biometrických dat: 30s EKG křivka s klasifikací rytmu, skóre připravenosti, fáze spánku, 12 režimů cvičení s tepovou zónou a GPS a dávkový zápis jedním vláknem každé 2 s do SQLCipher.';

  @override
  String get skillDetailAndroid =>
      'Nativní vývoj pro Android v Kotlinu a Javě: přístup k NFC a čipovým kartám, úlohy na pozadí přes WorkManager a nativní vrstva propojená s Flutterem.';

  @override
  String get skillDetailQr =>
      'Snímání a generování QR kódů a 1D/2D čárových kódů v mobilních aplikacích.';

  @override
  String get skillDetailAlgo =>
      'Aplikace algoritmů a datových struktur při testování a optimalizaci výkonu mobilních aplikací.';

  @override
  String get skillDetailIos =>
      'Základy Swiftu a iOS platform channels pro napojení Flutteru na nativní funkce iOS.';

  @override
  String get skillDetailArch =>
      'MVVM a Clean Architecture s jasnými pravidly pro BLoC vs. Cubit, uspořádanou injekcí závislostí, písemnými ADR záznamy a jednotnými šablonami obrazovek kontrolovanými v CI pro dlouhodobou udržitelnost a testovatelnost.';

  @override
  String get skillDetailOffline =>
      'Šifrované lokální úložiště v SQLCipher a synchronizace na pozadí: dávkový zápis jedním vláknem každé 2 s pro data z prstenu (ADR-0001) eliminující kolize zápisu při rychlém BLE streamu, doplněný úlohami WorkManager a exponenciálním opakováním.';

  @override
  String get skillDetailDesign =>
      'Třívrstvé sémantické tokeny (ThemeExtension), sjednocené šablony AppScreen se 4 stavy (ADR-0003), důraz na WCAG AA, RTL i omezení pohybu a automatické CI testy blokující netokenizované styly.';

  @override
  String get skillDetailGit =>
      'Práce s Git, GitHub a Bitbucket včetně code review a testování před každým vydáním.';

  @override
  String get skillDetailSql =>
      'Integrace s databázemi MySQL a SQL Server na straně serveru a lokální úložiště SQLite v offline aplikacích.';

  @override
  String get skillDetailNfc =>
      'Integrace NFC a čtení čipových karet přes ISO-7816 APDU. Navrhl jsem rozhraní NFCCardReader tak, aby více typů karet fungovalo pod jedním kontraktem napříč klinickými provozy.';

  @override
  String get skillDetailAuth =>
      'Životní cyklus tokenů: dvoukrokové vydání JWT, bezpečné uložení tokenů a navázání relace na GUID zařízení pro ochranu citlivých pacientských záznamů.';

  @override
  String get skillDetailCrypto =>
      'Nasazení RSA, AES a PBKDF2 s pečlivou správou klíčů spolu s hardwarově vázaným úložištěm tokenů pro citlivá data.';

  @override
  String get skillDetailApi =>
      'Integrace služeb REST a SOAP: typované datové vrstvy, síťové interceptory, strategie opakování a jednotné zpracování chyb pro podnikové systémy.';

  @override
  String get skillDetailFirebase =>
      'Využití platformy Firebase v produkčních mobilních aplikacích.';

  @override
  String get skillDetailCdn =>
      'Nasazení AWS CloudFront pro spolehlivé doručování mediálního obsahu a aplikačních zdrojů.';

  @override
  String get skillDetailHealth =>
      'Systémy pro zdravotnictví, nositelnou biometrii a chytré občanské/zdravotní průkazy: nároky přes ISO-7816 NFC karty, moduly pro diagnózy, laboratoře, radiologii i lékárny, průběžné sledování EKG z prstenu a exporty PDF, CSV a FHIR.';

  @override
  String get skillDetailCommerce =>
      'E-commerce, ERP a e-learning: dvojjazyčné arabsko-anglické ERP procesy (prodej, sklad a rozvoz, šeky, účetnictví, e-fakturace JoFotara), mobilní pokladny a virtuální výukové laboratoře.';

  @override
  String get skillDetailLanguage =>
      'Profesionální angličtina a rodilá arabština při spolupráci v mezinárodních týmech.';

  @override
  String get skillScopeCommerce => 'Podnikové a obchodní aplikace';

  @override
  String get skillScopeFoundations => 'Algoritmy a mobilní optimalizace';

  @override
  String get skillScopeCrossPlatform => 'Multiplatformní vývoj';

  @override
  String get skillScopeBackends => 'Podnikové backendy a SQLite';

  @override
  String get skillScopeFirebase => 'Produkční aplikace';

  @override
  String get skillScopeCdn => 'Doručování médií a aktiv';

  @override
  String get skillScopeInternational => 'Mezinárodní týmy';

  @override
  String engTraceLayersSemantics(int count) {
    return 'Sledovat vrstvy L1 až L$count';
  }

  @override
  String engTraceRecoverySemantics(int count) {
    return 'Sledovat obnovu L$count až L1';
  }
}
