import 'package:flutter/material.dart';
import 'package:profile/core/services/boot_handoff.dart';
import 'package:profile/core/theme/app_theme.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/shell/presentation/widgets/app_bar/signature_mark.dart';

/// Branded initial loading screen shown before bootstrap completes or while
/// delaying transient startup errors.
class StartupLoadingScreen extends StatefulWidget {
  const StartupLoadingScreen({super.key});

  @override
  State<StartupLoadingScreen> createState() => _StartupLoadingScreenState();
}

class _StartupLoadingScreenState extends State<StartupLoadingScreen>
    with SingleTickerProviderStateMixin {
  late final bool _hiddenBehindHtmlCover = bootScreenShowsCover();
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AppMotion.entry,
    );
    _fade = CurvedAnimation(
      parent: _controller,
      curve: AppMotion.easeOutSnappy,
    );
    _scale = CurvedAnimation(
      parent: _controller,
      curve: AppMotion.spring,
    );
    if (!_hiddenBehindHtmlCover) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // While #boot-loader in index.html covers the viewport, avoid painting
    // an animated spinner underneath that burns cold-startup CanvasKit frames.
    if (_hiddenBehindHtmlCover) {
      return const ColoredBox(color: AppColors.darkSurface);
    }
    final theme = AppTheme.dark();
    final accent = AppColors.gold;
    final panelBorder = AppColors.goldSoft.withValues(alpha: 0.24);

    return Theme(
      data: theme,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Material(
          color: AppColors.darkSurface,
          child: DecoratedBox(
            decoration: const BoxDecoration(
              color: AppColors.darkSurface,
            ),
            child: Center(
              child: FadeTransition(
                opacity: _fade,
                child: ScaleTransition(
                  scale: _scale,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 28,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.darkCard,
                      borderRadius: BorderRadius.circular(AppRadius.container),
                      border: Border.all(color: panelBorder),
                      boxShadow: AppElevation.modal(true),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(bottom: 16),
                          child: SignatureMark(),
                        ),
                        const Text(
                          'Abdallah Alhyari',
                          style: TextStyle(
                            fontFamily: AppTypography.editorialFont,
                            fontSize: AppTypography.projectTitle,
                            fontWeight: FontWeight.w400,
                            letterSpacing: -0.5,
                            color: AppColors.ivory,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Senior mobile engineer, Flutter & Android',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: AppColors.goldSoft,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 22),
                        SizedBox(
                          width: 220,
                          child: LinearProgressIndicator(
                            minHeight: 2,
                            borderRadius: BorderRadius.circular(AppRadius.xxs),
                            backgroundColor:
                                Colors.white.withValues(alpha: 0.08),
                            valueColor: AlwaysStoppedAnimation<Color>(accent),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          'Loading portfolio…',
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: AppColors.ivory.withValues(alpha: 0.65),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Recovery screen displayed when startup initialization fails past the splash delay.
class StartupErrorScreen extends StatelessWidget {
  const StartupErrorScreen({super.key, required this.onRetry});

  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.dark();
    final actionAccent = AppColors.gold;
    final errorAccent = AppColors.signalLight;
    final surface = AppColors.darkSurface;

    return Theme(
      data: theme,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Material(
          color: surface,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: surface,
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Container(
                  width: 420,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 28,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.darkCard,
                    borderRadius: BorderRadius.circular(AppRadius.container),
                    border: Border.all(
                      color: AppColors.ivory.withValues(alpha: 0.14),
                    ),
                    boxShadow: AppElevation.modal(true),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: errorAccent.withValues(alpha: 0.12),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: errorAccent.withValues(alpha: 0.35),
                          ),
                        ),
                        child: Icon(
                          Icons.error_outline_rounded,
                          color: errorAccent,
                          size: 26,
                        ),
                      ),
                      const SizedBox(height: 18),
                      const Text(
                        'Startup failed',
                        style: TextStyle(
                          fontFamily: AppTypography.editorialFont,
                          fontSize: AppTypography.heading,
                          fontWeight: FontWeight.w400,
                          color: AppColors.ivory,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Unable to start the portfolio.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withValues(alpha: 0.7),
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 18),
                      FilledButton.icon(
                        onPressed: () async {
                          await onRetry();
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: actionAccent,
                          foregroundColor: AppColors.onAccent(actionAccent),
                        ),
                        icon: const Icon(Icons.refresh_rounded),
                        label: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
