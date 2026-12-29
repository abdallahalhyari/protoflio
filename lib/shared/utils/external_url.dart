import 'package:flutter/material.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/widgets/app_toast.dart';
import 'package:url_launcher/url_launcher.dart';

/// Safely parses and opens [url] in an external browser or platform handler,
/// optionally playing a click, logging analytics, and showing a toast on error.
Future<bool> openExternalUrl(
  BuildContext? context,
  String url, {
  String? analyticsEvent,
  Map<String, Object>? analyticsParams,
  bool playClick = true,
  bool showErrorToast = true,
  String? errorMessage,
}) async {
  if (playClick) SoundService.instance.playClick();
  if (analyticsEvent != null) {
    Analytics.event(analyticsEvent, params: analyticsParams);
  }
  final uri = Uri.tryParse(url);
  if (uri != null && uri.hasScheme) {
    try {
      if (await launchUrl(uri, mode: LaunchMode.externalApplication)) {
        return true;
      }
    } catch (_) {}
  }
  if (showErrorToast && context != null && context.mounted) {
    final message =
        errorMessage ?? AppLocalizations.of(context)!.projectOpenError(url);
    AppToast.showGlass(
      context,
      status: ToastStatus.warn,
      message: message,
    );
  }
  return false;
}
