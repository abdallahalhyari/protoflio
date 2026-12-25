import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:profile/core/bloc/locale/locale_bloc.dart';
import 'package:profile/core/bloc/locale/locale_event.dart';
import 'package:profile/core/bloc/locale/locale_state.dart';
import 'package:profile/core/config/profile_links.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/l10n/app_localizations.dart';

class BottomActions extends StatelessWidget {
  const BottomActions({super.key, required this.onDownloadResume});

  final VoidCallback onDownloadResume;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: Column(
        children: [
          const _SheetPreferencesRow(),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () {
                SoundService.instance.playClick();
                Navigator.of(context).pop();
                onDownloadResume();
              },
              icon: const Icon(Icons.download_rounded, size: 18),
              label: Text(
                AppLocalizations.of(context)!.uiDownloadResumePdf,
                style: const TextStyle(
                  fontSize: AppTypography.body,
                  fontWeight: FontWeight.w700,
                ),
              ),
              style: FilledButton.styleFrom(
                backgroundColor: scheme.primary,
                foregroundColor: scheme.onPrimary,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.control),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SocialButton(
                label: 'LinkedIn',
                url: ProfileLinks.linkedIn,
              ),
              SizedBox(width: 12),
              SocialButton(
                label: 'GitHub',
                url: ProfileLinks.github,
              ),
            ],
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

/// Compact language & audio controls inside the mobile menu sheet so compact
/// phones (< 460px, where the top bar hides the language toggle) always have
/// direct access to EN / AR / CS and sound effects.
class _SheetPreferencesRow extends StatelessWidget {
  const _SheetPreferencesRow();

  static const _locales = [
    ('en', 'EN', 'English'),
    ('ar', 'العربية', 'العربية'),
    ('cs', 'CS', 'Čeština'),
  ];

  @override
  Widget build(BuildContext context) {
    LocaleBloc? localeBloc;
    try {
      localeBloc = context.read<LocaleBloc>();
    } catch (_) {
      localeBloc = null;
    }
    if (localeBloc == null) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final isDark = context.isDarkMode;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.smd),
      child: Row(
        children: [
          Expanded(
            child: BlocBuilder<LocaleBloc, LocaleState>(
              bloc: localeBloc,
              builder: (context, state) {
                final active = state.locale.languageCode;
                return Semantics(
                  container: true,
                  label: l10n.changeLanguage,
                  child: Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      color: context.tonalSurface,
                      borderRadius: BorderRadius.circular(AppRadius.control),
                      border: Border.all(color: context.glassBorder),
                    ),
                    child: Row(
                      children: [
                        for (final (code, shortLabel, spoken) in _locales)
                          Expanded(
                            child: Semantics(
                              button: true,
                              selected: active == code,
                              label: spoken,
                              excludeSemantics: true,
                              child: InkWell(
                                borderRadius:
                                    BorderRadius.circular(AppRadius.sm),
                                onTap: active == code
                                    ? null
                                    : () {
                                        HapticFeedback.selectionClick();
                                        SoundService.instance.playClick();
                                        localeBloc!.add(LocaleChanged(code));
                                      },
                                child: AnimatedContainer(
                                  duration: AppMedia.reduceMotion(context)
                                      ? Duration.zero
                                      : AppMotion.snap,
                                  curve: AppMotion.easeOutSnappy,
                                  constraints:
                                      const BoxConstraints(minHeight: 38),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: active == code
                                        ? scheme.primary.withValues(
                                            alpha: isDark ? 0.18 : 0.12)
                                        : Colors.transparent,
                                    borderRadius:
                                        BorderRadius.circular(AppRadius.sm),
                                    border: active == code
                                        ? Border.all(
                                            color: scheme.primary.withValues(
                                                alpha: isDark ? 0.36 : 0.28))
                                        : null,
                                  ),
                                  child: Text(
                                    shortLabel,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: AppTypography.label,
                                      fontWeight: active == code
                                          ? FontWeight.w700
                                          : FontWeight.w600,
                                      color: active == code
                                          ? context.accentText
                                          : context.mutedText,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          ValueListenableBuilder<bool>(
            valueListenable: SoundService.instance.isEnabled,
            builder: (context, enabled, _) => Semantics(
              button: true,
              toggled: enabled,
              label: enabled ? l10n.muteSoundEffects : l10n.enableSoundEffects,
              child: Tooltip(
                message: enabled
                    ? l10n.soundEffectsOnTooltip
                    : l10n.soundEffectsMutedTooltip,
                excludeFromSemantics: true,
                child: InkWell(
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  onTap: () {
                    HapticFeedback.lightImpact();
                    SoundService.instance.toggle();
                  },
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: context.tonalSurface,
                      shape: BoxShape.circle,
                      border: Border.all(color: context.glassBorder),
                    ),
                    alignment: Alignment.center,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Icon(
                          enabled
                              ? Icons.volume_up_rounded
                              : Icons.volume_off_rounded,
                          size: 18,
                          color:
                              enabled ? context.onSurface : context.mutedText,
                        ),
                        if (enabled)
                          Positioned(
                            right: -1,
                            top: -1,
                            child: Container(
                              width: 5,
                              height: 5,
                              decoration: const BoxDecoration(
                                color: AppColors.teal,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SocialButton extends StatelessWidget {
  final String label;
  final String url;

  const SocialButton({
    super.key,
    required this.label,
    required this.url,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        SoundService.instance.playClick();
        final uri = Uri.parse(url);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        }
      },
      borderRadius: BorderRadius.circular(AppRadius.control),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                color: context.mutedText,
                fontSize: AppTypography.body,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.arrow_outward_rounded,
              size: 13,
              color: context.mutedText,
            ),
          ],
        ),
      ),
    );
  }
}
