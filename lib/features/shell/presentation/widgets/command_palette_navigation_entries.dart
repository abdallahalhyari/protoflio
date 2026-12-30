part of 'command_palette_entries.dart';

List<PaletteEntry> _buildSectionEntries(
  BuildContext hostContext,
  AppLocalizations l10n,
  HomeController controller,
) {
  final navLabels = TopNav.getLabels(hostContext);
  final sectionMeta = [
    (Icons.home_rounded, 'home intro cover hero #home'),
    (
      Icons.grid_view_rounded,
      'work projects portfolio showcase #work #projects'
    ),
    (Icons.timeline_rounded, 'experience career timeline roles #experience'),
    (
      Icons.auto_awesome_mosaic_rounded,
      'skills tech stack capabilities #stack #skills'
    ),
    (
      Icons.layers_rounded,
      'engineering architecture blueprint layers #engineering'
    ),
    (
      Icons.alternate_email_rounded,
      navLabels.length > 6
          ? 'about background brno resume #about'
          : 'about contact email brno resume #about #contact'
    ),
    (
      Icons.mail_outline_rounded,
      'contact reach email linkedin github #contact'
    ),
  ];
  return [
    for (var i = 0; i < navLabels.length && i < sectionMeta.length; i++)
      PaletteEntry(
        category: l10n.commandPaletteCategorySections,
        title: navLabels[i],
        subtitle: l10n.navHome == navLabels[i]
            ? l10n.navSubCover
            : switch (i) {
                1 => l10n.navSubWork,
                2 => l10n.navSubExperience,
                3 => l10n.navSubStack,
                4 => l10n.navSubEngineering,
                5 when navLabels.length > 6 => l10n.navSubAbout,
                _ => l10n.navSubContact,
              },
        icon: sectionMeta[i].$1,
        keywords: '${sectionMeta[i].$2} ${navLabels[i]}',
        badge: '${i + 1}',
        onRun: () {
          if (hostContext.mounted) controller.goTo(i);
        },
      ),
  ];
}

List<PaletteEntry> _buildStudyEntries(
  BuildContext hostContext,
  AppLocalizations l10n,
) {
  void openStudy(String slug, {bool showNatRing = false}) {
    if (!hostContext.mounted) return;
    if (CaseStudyRouter.hasOpen) {
      CaseStudyRouter.replace(hostContext, slug, showNatRing: showNatRing);
    } else {
      CaseStudyRouter.push(hostContext, slug, showNatRing: showNatRing);
    }
  }

  return [
    PaletteEntry(
      category: l10n.commandPaletteCategoryStudies,
      title: 'NatHealth — E-Health Gate',
      subtitle: l10n.projectOutcomeNatHealth,
      icon: Icons.contactless_rounded,
      keywords:
          'nathealth e-health gate nfc apdu jwt flutter kotlin swift #work/nathealth',
      onRun: () => openStudy('nathealth'),
    ),
    PaletteEntry(
      category: l10n.commandPaletteCategoryStudies,
      title: l10n.projectNameNatRing,
      subtitle: l10n.projectOutcomeNatRing,
      icon: Icons.monitor_heart_rounded,
      keywords:
          'natring wearable ble ring ecg telemetrybloc sqlcipher #work/nathealth',
      onRun: () => openStudy('nathealth', showNatRing: true),
    ),
    PaletteEntry(
      category: l10n.commandPaletteCategoryStudies,
      title: l10n.raqibTitle,
      subtitle: l10n.raqibUniversity,
      icon: Icons.radar_rounded,
      keywords:
          'raqibjo android java gps maps sos webrtc graduation capstone #work/raqibjo',
      onRun: () => openStudy('raqibjo'),
    ),
    PaletteEntry(
      category: l10n.commandPaletteCategoryStudies,
      title: 'ESKADENIA Software',
      subtitle: l10n.projectTaglineEskadenia,
      icon: Icons.apartment_rounded,
      keywords:
          'eskadenia hospital medical school erp enterprise flutter #work/eskadenia',
      onRun: () => openStudy('eskadenia'),
    ),
    PaletteEntry(
      category: l10n.commandPaletteCategoryStudies,
      title: 'Solutions Now IT',
      subtitle: l10n.projectNameSolutions,
      icon: Icons.movie_filter_rounded,
      keywords:
          'solutions now video camera hardware loyalty ios android #work/solutions',
      onRun: () => openStudy('solutions'),
    ),
    PaletteEntry(
      category: l10n.commandPaletteCategoryStudies,
      title: 'Future Advanced Internet Solutions (FuAIS)',
      subtitle: l10n.projectNameFais,
      icon: Icons.storefront_rounded,
      keywords:
          'fuais fais ecommerce streaming hls dash checkout mobile #work/fais',
      onRun: () => openStudy('fais'),
    ),
    PaletteEntry(
      category: l10n.commandPaletteCategoryStudies,
      title: l10n.demoJordanErpTitle,
      subtitle: l10n.demoLiveEyebrow,
      icon: Icons.open_in_new_rounded,
      keywords: 'mizan jordan erp demo arabic english rtl distribution #work',
      onRun: () => openExternalUrl(
        hostContext,
        ProfileLinks.jordanErpDemo,
        analyticsEvent: 'demo_click',
        analyticsParams: const {
          'project': 'jordan_erp',
          'action': 'command_palette',
        },
        playClick: false,
      ),
    ),
  ];
}

void _dispatchDeepLink(
  HomeController controller, {
  required int sectionIndex,
  required String hash,
  required VoidCallback applySubRoute,
}) {
  Analytics.event('command_palette_deep_link', params: {'hash': hash});
  if (controller.pageIndex.value != sectionIndex) {
    UrlSyncService.instance.pushHash(hash);
  } else {
    UrlSyncService.instance.updateHash(hash);
  }
  applySubRoute();
  // The sub-route above already owns the URL and its history entry.
  controller.goTo(sectionIndex, syncUrl: false);
}

List<PaletteEntry> _buildDeepLinkEntries(
  AppLocalizations l10n,
  HomeController controller,
) {
  return [
    for (var i = 0; i < kArchitectureTopics.length; i++)
      PaletteEntry(
        category: l10n.navEngineering,
        title: architectureTopicLabel(l10n, kArchitectureTopics[i].title),
        subtitle:
            '${kArchitectureTopics[i].usedAt} · #${EngineeringDeepLink.hashForIndex(i)}',
        icon: kArchitectureTopics[i].diagramSteps.isEmpty
            ? Icons.layers_rounded
            : kArchitectureTopics[i].diagramSteps.first.icon,
        keywords:
            '${kArchitectureTopics[i].id} ${kArchitectureTopics[i].title} ${kArchitectureTopics[i].category} ${kArchitectureTopics[i].usedAt} ${EngineeringDeepLink.searchKeywordsForIndex(i)}',
        onRun: () => _dispatchDeepLink(
          controller,
          sectionIndex: 4,
          hash: EngineeringDeepLink.hashForIndex(i),
          applySubRoute: () => engineeringTopicRequest.value = i,
        ),
      ),
    for (final category in kSkillStackOrder)
      PaletteEntry(
        category: l10n.navStack,
        title: skillCategoryLabel(l10n, category),
        subtitle: '#${SkillsDeepLink.hashForCategory(category)}',
        icon: skillCategoryIcon(category),
        keywords:
            '$category ${skillCategoryLabel(l10n, category)} #${SkillsDeepLink.hashForCategory(category)}',
        onRun: () => _dispatchDeepLink(
          controller,
          sectionIndex: 3,
          hash: SkillsDeepLink.hashForCategory(category),
          applySubRoute: () => skillsCategoryRequest.value = category,
        ),
      ),
  ];
}
