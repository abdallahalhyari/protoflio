import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/surface_tone.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/primary_button.dart';

class IntroCtaRow extends StatelessWidget {
  const IntroCtaRow({
    super.key,
    required this.onViewWork,
    required this.onContact,
    this.alignStart = false,
  });

  final VoidCallback onViewWork;
  final VoidCallback onContact;
  final bool alignStart;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final actions = [
      MergeSemantics(
        child: PrimaryButton(
          label: loc.viewMyWork,
          trailingIcon: Icons.arrow_forward_rounded,
          onPressed: () {
            SoundService.instance.playClick();
            onViewWork();
          },
        ),
      ),
      _SecondaryCtaButton(
        label: loc.introEmailMe,
        onPressed: () {
          SoundService.instance.playClick();
          Analytics.ctaStartConversation();
          onContact();
        },
      ),
    ];
    return LayoutBuilder(builder: (context, constraints) {
      if (constraints.maxWidth < 410 ||
          MediaQuery.textScalerOf(context).scale(14) > 18) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [actions.first, const SizedBox(height: 10), actions.last],
        );
      }
      return Wrap(
        spacing: 12,
        runSpacing: 10,
        crossAxisAlignment: WrapCrossAlignment.center,
        alignment: alignStart ? WrapAlignment.start : WrapAlignment.center,
        children: actions,
      );
    });
  }
}

class _SecondaryCtaButton extends StatefulWidget {
  const _SecondaryCtaButton({
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  State<_SecondaryCtaButton> createState() => _SecondaryCtaButtonState();
}

class _SecondaryCtaButtonState extends State<_SecondaryCtaButton> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final reduce = AppMedia.reduceMotion(context);
    final accent = context.accentText;
    return MouseRegion(
      onEnter: (e) {
        if (e.kind == PointerDeviceKind.mouse) setState(() => _hovered = true);
      },
      onExit: (_) {
        if (_hovered) setState(() => _hovered = false);
      },
      child: Listener(
        behavior: HitTestBehavior.translucent,
        onPointerDown: (e) {
          if (e.kind == PointerDeviceKind.mouse ||
              e.kind == PointerDeviceKind.touch) {
            setState(() => _pressed = true);
          }
        },
        onPointerUp: (_) {
          if (_pressed) setState(() => _pressed = false);
        },
        onPointerCancel: (_) {
          if (_pressed) setState(() => _pressed = false);
        },
        child: AnimatedScale(
          scale: !reduce && _pressed ? 0.97 : 1.0,
          duration: reduce
              ? Duration.zero
              : (_pressed ? AppMotion.micro : AppMotion.snap),
          curve: AppMotion.easeOutSnappy,
          child: OutlinedButton.icon(
            icon: Icon(
              Icons.mail_outline_rounded,
              size: 18,
              color: _hovered ? accent : context.onSurface,
            ),
            label: Text(widget.label),
            style: OutlinedButton.styleFrom(
              foregroundColor: _hovered ? accent : context.onSurface,
              backgroundColor:
                  _hovered ? context.tonalSurface : Colors.transparent,
              textStyle: const TextStyle(
                  fontSize: AppTypography.body, fontWeight: FontWeight.w600),
              minimumSize: const Size(0, 48),
              visualDensity: VisualDensity.standard,
              side: BorderSide(
                color: _hovered
                    ? accent.withValues(alpha: 0.65)
                    : context.onSurface.withValues(alpha: 0.35),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            onPressed: widget.onPressed,
          ),
        ),
      ),
    );
  }
}
