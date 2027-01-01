part of 'case_study_nathealth.dart';

List<Widget> _buildEHealthGateChapter({
  required AppLocalizations l10n,
  required bool isDesktop,
  required bool isDark,
}) =>
    [
      EnglishContent(
        child: NfcArchitectureDiagram(
          isDesktop: isDesktop,
          isDark: isDark,
          showTitle: false,
        ),
      ),
      const SizedBox(height: AppSpacing.md),
      Prose(l10n.studyNatArchIntro),
      const SizedBox(height: AppSpacing.lg),
      TechnicalChapter(
        title: l10n.studyNatCh1Title,
        steps: [
          TechStep(
            layer: l10n.studyNatCh1S1Layer,
            title: l10n.studyNatCh1S1Title,
            body: l10n.studyNatCh1S1Body,
          ),
          TechStep(
            layer: l10n.studyNatCh1S2Layer,
            title: l10n.studyNatCh1S2Title,
            body: l10n.studyNatCh1S2Body,
          ),
          TechStep(
            layer: l10n.studyNatCh1S3Layer,
            title: l10n.studyNatCh1S3Title,
            body: l10n.studyNatCh1S3Body,
          ),
        ],
      ),
    ];

List<Widget> _buildNatRingChapter({
  required AppLocalizations l10n,
  required bool isDesktop,
  required bool isDark,
}) =>
    [
      EnglishContent(
        child: NatRingTelemetryDiagram(
          isDesktop: isDesktop,
          isDark: isDark,
        ),
      ),
      const SizedBox(height: AppSpacing.md),
      Prose(l10n.studyRingArchIntro),
      const SizedBox(height: AppSpacing.md),
      TechnicalChapter(
        title: l10n.studyNatCh2Title,
        steps: [
          TechStep(
            layer: l10n.studyNatCh2S1Layer,
            title: l10n.studyNatCh2S1Title,
            body: l10n.studyNatCh2S1Body,
          ),
          TechStep(
            layer: l10n.studyNatCh2S2Layer,
            title: l10n.studyNatCh2S2Title,
            body: l10n.studyNatCh2S2Body,
          ),
          TechStep(
            layer: l10n.studyNatCh2S3Layer,
            title: l10n.studyNatCh2S3Title,
            body: l10n.studyNatCh2S3Body,
          ),
        ],
      ),
    ];

Widget _buildBackgroundSyncGovernanceChapter(AppLocalizations l10n) =>
    TechnicalChapter(
      title: l10n.studyNatCh3Title,
      steps: [
        TechStep(
          layer: l10n.studyNatCh3S1Layer,
          title: l10n.studyNatCh3S1Title,
          body: l10n.studyNatCh3S1Body,
        ),
        TechStep(
          layer: l10n.studyNatCh3S2Layer,
          title: l10n.studyNatCh3S2Title,
          body: l10n.studyNatCh3S2Body,
        ),
        TechStep(
          layer: l10n.studyNatCh3S3Layer,
          title: l10n.studyNatCh3S3Title,
          body: l10n.studyNatCh3S3Body,
        ),
      ],
    );
