import 'package:flutter/material.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/l10n/app_localizations.dart';

enum _Phase { ready, offline, queued, synced }

/// One fictional claim. No connectivity, persistence or patient data is involved.
class OfflineClaimDemo extends StatefulWidget {
  const OfflineClaimDemo({super.key});

  @override
  State<OfflineClaimDemo> createState() => _OfflineClaimDemoState();
}

class _OfflineClaimDemoState extends State<OfflineClaimDemo> {
  _Phase _phase = _Phase.ready;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final (status, action, icon, next) = switch (_phase) {
      _Phase.ready => (
          loc.claimReady,
          loc.claimDrop,
          Icons.wifi_off_rounded,
          _Phase.offline
        ),
      _Phase.offline => (
          loc.claimDisconnected,
          loc.claimSubmit,
          Icons.send_rounded,
          _Phase.queued
        ),
      _Phase.queued => (
          loc.claimQueued,
          loc.claimRestore,
          Icons.wifi_rounded,
          _Phase.synced
        ),
      _Phase.synced => (
          loc.claimSynced,
          loc.claimReset,
          Icons.replay_rounded,
          _Phase.ready
        ),
    };
    final connected = _phase == _Phase.ready || _phase == _Phase.synced;
    final scheme = Theme.of(context).colorScheme;
    final color = connected ? context.sequenceLine : context.accentText;
    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
            header: true,
            child: Text(loc.claimDemoTitle,
                style: TextStyle(
                    color: context.onSurface,
                    fontWeight: FontWeight.w700,
                    fontSize: AppTypography.title))),
        const SizedBox(height: AppSpacing.sm),
        Semantics(
            liveRegion: true,
            child: AnimatedSwitcher(
              duration: AppMedia.reduceMotion(context)
                  ? AppMotion.reducedFade
                  : AppMotion.snap,
              switchInCurve: AppMotion.easeOutSnappy,
              switchOutCurve: AppMotion.easeOutSnappy,
              child: Column(
                key: ValueKey<_Phase>(_phase),
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(connected ? loc.claimOnline : loc.claimOffline,
                      style: TextStyle(
                          color: connected
                              ? context.adaptiveAccentText(color)
                              : context.accentText,
                          fontSize: AppTypography.body,
                          fontWeight: FontWeight.w700)),
                  const SizedBox(height: AppSpacing.xs),
                  Text(status,
                      style: TextStyle(
                          color: context.mutedText,
                          fontSize: AppTypography.body)),
                ],
              ),
            )),
      ],
    );
    final button = FilledButton.icon(
      key: const Key('claim_demo_action'),
      style: FilledButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md, vertical: AppSpacing.smd),
          minimumSize: const Size(0, 48),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.control))),
      onPressed: () {
        if (next == _Phase.offline) {
          Analytics.event('case_study_demo_start',
              params: {'study': 'nathealth'});
        } else if (next == _Phase.synced) {
          Analytics.event('case_study_demo_complete',
              params: {'study': 'nathealth'});
        }
        setState(() => _phase = next);
      },
      icon: Icon(icon, size: 18),
      label: Text(action),
    );
    final route = ExcludeSemantics(
      child: SizedBox(
          width: 168,
          child: Row(children: [
            Icon(
                _phase == _Phase.queued
                    ? Icons.save_rounded
                    : Icons.phone_android_rounded,
                size: 30,
                color: context.onSurface),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
                child: Stack(alignment: Alignment.center, children: [
              Row(children: [
                for (int i = 0; i < 6; i++)
                  Expanded(
                      child: Container(
                          height: 2,
                          margin: EdgeInsets.symmetric(
                              horizontal: connected ? 0 : 3),
                          color: connected ? color : context.mutedText)),
              ]),
              if (_phase == _Phase.queued || _phase == _Phase.synced)
                AnimatedAlign(
                    duration: AppMedia.reduceMotion(context)
                        ? Duration.zero
                        : AppMotion.entry,
                    curve: AppMotion.easeOutSnappy,
                    alignment: _phase == _Phase.queued
                        ? AlignmentDirectional.centerStart
                        : AlignmentDirectional.centerEnd,
                    child: ColoredBox(
                        color: context.cardGlass,
                        child: Icon(Icons.description_rounded,
                            color: color, size: 20))),
            ])),
            const SizedBox(width: AppSpacing.sm),
            Icon(
                !connected
                    ? Icons.cloud_off_rounded
                    : _phase == _Phase.synced
                        ? Icons.cloud_done_rounded
                        : Icons.cloud_rounded,
                size: 32,
                color: color),
          ])),
    );
    return Container(
      decoration: BoxDecoration(
          color: context.cardGlass,
          borderRadius: BorderRadius.circular(AppRadius.card)),
      padding: const EdgeInsets.all(AppSpacing.md),
      child: LayoutBuilder(builder: (context, box) {
        if (box.maxWidth >= 720 &&
            MediaQuery.textScalerOf(context).scale(16) <= 19) {
          return Row(children: [
            Expanded(child: details),
            const SizedBox(width: AppSpacing.md),
            route,
            const SizedBox(width: AppSpacing.lg),
            SizedBox(width: 218, child: button),
          ]);
        }
        return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              details,
              const SizedBox(height: AppSpacing.md),
              Center(child: route),
              const SizedBox(height: AppSpacing.md),
              button,
            ]);
      }),
    );
  }
}
