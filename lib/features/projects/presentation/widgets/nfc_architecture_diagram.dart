import 'package:flutter/material.dart';

import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/shared/widgets/specular_spotlight.dart';

/// The NatHealth system as a flow: NFC hardware, the native Kotlin APDU
/// channel, the Flutter UI, background WorkManager sync and encrypted cache
/// side by side, then the TPA backend. A row where the nodes stay legible; a
/// column on narrow screens, where a scaled-down row became unreadable.
class NfcArchitectureDiagram extends StatelessWidget {
  final bool isDesktop;
  final bool isDark;

  /// Off where a heading above already names the diagram (case studies).
  final bool showTitle;

  const NfcArchitectureDiagram({
    super.key,
    required this.isDesktop,
    required this.isDark,
    this.showTitle = true,
  });

  /// Below this width the row would have to shrink its text; stack instead.
  static const double _rowMinWidth = 640;

  static const _source = (
    'NFC Hardware\n(ISO-7816)',
    Icons.nfc_rounded,
  );
  static const _channel = (
    'Native Kotlin\nAPDU Channel',
    Icons.android_rounded,
  );
  static const _ui = ('Flutter UI\n(Clean Arch)', Icons.layers_rounded);
  static const _queue = ('WorkManager\n(Background Sync)', Icons.sync_rounded);
  static const _cache =
      ('SQLCipher DB\n(Encrypted Cache)', Icons.storage_rounded);
  static const _backend = ('TPA Backend\n(REST API)', Icons.cloud_done_rounded);

  @override
  Widget build(BuildContext context) {
    final line = isDark ? AppColors.tealLight : AppColors.tealDeep;

    return Semantics(
      container: true,
      label: 'NatHealth architecture: NFC hardware to native Kotlin APDU '
          'channel to Flutter UI, then WorkManager background sync and '
          'encrypted SQLCipher cache, to the TPA backend',
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: SpecularSpotlight(
          borderRadius: AppRadius.card,
          tint: line,
          child: Container(
            padding:
                EdgeInsets.all(isDesktop ? AppSpacing.md + 2 : AppSpacing.smd),
            decoration: BoxDecoration(
              color: context.cardGlass,
              gradient: isDark
                  ? const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [AppColors.darkCardHover, AppColors.darkCard],
                      stops: [0.0, 0.5],
                    )
                  : null,
              borderRadius: BorderRadius.circular(AppRadius.card),
              border: Border.all(color: context.glassBorder),
              boxShadow: isDark
                  ? AppElevation.floating(true)
                  : AppElevation.subtle(false),
            ),
            child: ExcludeSemantics(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (showTitle) ...[
                    Row(
                      children: [
                        Container(
                          width: 3,
                          height: 13,
                          decoration: BoxDecoration(
                            color: context.accentText,
                            borderRadius: BorderRadius.circular(AppRadius.xxs),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'System architecture topology',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: AppTypography.monoFont,
                              color: context.accentText,
                              fontSize: AppTypography.label,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.6,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                  ],
                  LayoutBuilder(
                    builder: (context, c) => c.maxWidth >= _rowMinWidth
                        ? _row(context, line)
                        : _column(context, line),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _row(BuildContext context, Color line) {
    Widget arrow() => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Icon(Icons.arrow_forward_rounded, size: 16, color: line),
        );
    return Row(
      children: [
        Expanded(child: _node(context, _source, line)),
        arrow(),
        Expanded(child: _node(context, _channel, line)),
        arrow(),
        Expanded(child: _node(context, _ui, line)),
        arrow(),
        Expanded(
          child: Column(
            children: [
              _node(context, _queue, line),
              const SizedBox(height: 6),
              _node(context, _cache, line),
            ],
          ),
        ),
        arrow(),
        Expanded(child: _node(context, _backend, line)),
      ],
    );
  }

  Widget _column(BuildContext context, Color line) {
    Widget arrow() => Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Icon(Icons.arrow_downward_rounded, size: 16, color: line),
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _node(context, _source, line, inline: true),
        arrow(),
        _node(context, _channel, line, inline: true),
        arrow(),
        _node(context, _ui, line, inline: true),
        arrow(),
        // The queue and the cache work side by side.
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _node(context, _queue, line, inline: true)),
              const SizedBox(width: 6),
              Expanded(child: _node(context, _cache, line, inline: true)),
            ],
          ),
        ),
        arrow(),
        _node(context, _backend, line, inline: true),
      ],
    );
  }

  /// One box. [inline] puts the icon beside the label (stacked layout);
  /// otherwise above it (row layout).
  Widget _node(
    BuildContext context,
    (String, IconData) node,
    Color line, {
    bool inline = false,
  }) {
    final (label, icon) = node;
    final text = Text(
      label,
      textAlign: inline ? TextAlign.start : TextAlign.center,
      style: TextStyle(
        fontSize: AppTypography.label,
        fontWeight: FontWeight.w600,
        color: context.onSurface.withValues(alpha: 0.85),
        height: 1.3,
      ),
    );
    final iconWell = Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: line.withValues(alpha: isDark ? 0.14 : 0.10),
        shape: BoxShape.circle,
        border: Border.all(
          color: line.withValues(alpha: isDark ? 0.28 : 0.22),
        ),
      ),
      alignment: Alignment.center,
      child: Icon(icon, size: 15, color: line),
    );
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.035)
            : AppColors.paper.withValues(alpha: 0.75),
        borderRadius: BorderRadius.circular(AppRadius.smd),
        border: Border.all(color: context.glassBorder),
      ),
      child: inline
          ? Row(
              children: [
                iconWell,
                const SizedBox(width: AppSpacing.sm),
                Expanded(child: text),
              ],
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                iconWell,
                const SizedBox(height: 6),
                text,
              ],
            ),
    );
  }
}
