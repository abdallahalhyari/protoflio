import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:profile/core/config/profile_links.dart';
import 'package:profile/core/services/analytics_service.dart';
import 'package:profile/core/services/cv_service.dart';
import 'package:profile/core/services/sound_service.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/about/presentation/about_navigation.dart';
import 'package:profile/features/about/presentation/widgets/credential_sheet.dart';
import 'package:profile/l10n/app_localizations.dart';
import 'package:profile/shared/utils/mailto.dart';
import 'package:profile/shared/widgets/app_toast.dart';
import 'package:profile/shared/widgets/page_activity.dart';
import 'package:profile/shared/widgets/screen_shell.dart';
import 'package:profile/shared/widgets/scrollable_screen_shell.dart';
import 'package:profile/shared/widgets/section_masthead.dart';
import 'package:profile/shared/widgets/staggered_entrance.dart';
import 'package:url_launcher/url_launcher.dart';

/// Contact actions and a short profile, split into sections on phones.
class AboutContactPage extends StatefulWidget {
  final bool isContinuousMobile;
  final int? initialTab;

  const AboutContactPage({
    super.key,
    this.isContinuousMobile = false,
    this.initialTab,
  });

  @override
  State<AboutContactPage> createState() => _AboutContactPageState();
}

class _AboutContactPageState extends State<AboutContactPage>
    with AutomaticKeepAliveClientMixin, ActivePageFocusMixin {
  final FocusNode _focusNode = FocusNode(debugLabel: 'AboutContactFocus');

  Timer? _copyReset;
  bool _copied = false;
  bool _copying = false;
  bool _animateCheck = false;

  @override
  FocusNode get pageFocusNode => _focusNode;

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _copyReset?.cancel();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _open(String url) async {
    SoundService.instance.playClick();
    final uri = Uri.parse(url);
    try {
      final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (opened || uri.scheme != 'mailto') return;
    } on PlatformException {
      if (uri.scheme != 'mailto') rethrow;
    }
    if (!mounted) return;
    AppToast.showGlass(context,
        status: ToastStatus.warn,
        message: AppLocalizations.of(context)!.contactMailFailure);
  }

  Future<void> _openMail() async {
    Analytics.ctaEmail();
    final mailUri = mailtoUri(
      ProfileLinks.email,
      subject: '[Inquiry] Senior Mobile Engineering - Abdallah Alhyari',
    );
    await _open(mailUri.toString());
  }

  Future<void> _copyEmail() async {
    if (_copying) return;
    _copying = true;
    final keyboard = HardwareKeyboard.instance.logicalKeysPressed.isNotEmpty;
    SoundService.instance.playClick();
    try {
      await Clipboard.setData(const ClipboardData(text: ProfileLinks.email));
    } on PlatformException {
      if (!mounted) return;
      _copyReset?.cancel();
      setState(() => _copied = false);
      AppToast.showGlass(context,
          status: ToastStatus.warn,
          message: AppLocalizations.of(context)!.contactCopyFailed);
      return;
    } finally {
      _copying = false;
    }
    if (!mounted) return;
    _copyReset?.cancel();
    if (!_copied) {
      setState(() {
        _copied = true;
        _animateCheck = !keyboard && !AppMedia.reduceMotion(context);
      });
    }
    _copyReset = Timer(AppMotion.toast, () => setState(() => _copied = false));
    unawaited(SemanticsService.sendAnnouncement(
      View.of(context),
      AppLocalizations.of(context)!.copiedToClipboard(ProfileLinks.email),
      Directionality.of(context),
    ));
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final l10n = AppLocalizations.of(context)!;
    final isDesktop = AppBreakpoints.isDesktop(context);

    // The phone column lists About and Contact as separate sections, both
    // backed by this page; give each its half of the sheet instead of the
    // whole sheet twice. The desktop pager shows it once, in full.
    final part = !widget.isContinuousMobile
        ? CredentialSheetPart.full
        : switch (widget.initialTab) {
            AboutTabs.contact => CredentialSheetPart.reach,
            AboutTabs.profile => CredentialSheetPart.holder,
            _ => CredentialSheetPart.full,
          };

    return Focus(
      focusNode: _focusNode,
      child: ScrollableAppScreenShell(
        maxWidth: kSectionMaxWidth,
        verticalPadding: AppSpacing.md,
        isContinuousMobile: widget.isContinuousMobile,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // The reach half opens on its own question, under the
            // section divider that already names it.
            if (part != CredentialSheetPart.reach) ...[
              // Desktop shows both halves under the nav's own name; the
              // phone column's About section is the holder half alone.
              SectionMasthead(
                chapter: isDesktop ? '05' : '06',
                title: part == CredentialSheetPart.full
                    ? aboutAndContactLabel(l10n)
                    : l10n.aboutTitle,
                isDesktop: isDesktop,
              ),
              const SizedBox(height: AppSpacing.sectionContent),
            ],
            StaggeredEntrance(
              isVisible:
                  widget.isContinuousMobile || PageActivity.isActiveOf(context),
              delayMs: 50,
              child: CredentialSheet(
                part: part,
                isDesktop: isDesktop,
                onSendEmail: () => unawaited(_openMail()),
                onCopyEmail: _copyEmail,
                copied: _copied,
                animateCheck: _animateCheck,
                onOpenUrl: (url) => unawaited(_open(url)),
                onOpenCv: () => unawaited(CvService.open(context)),
              ),
            ),
            const SizedBox(height: AppSpacing.xxl),
          ],
        ),
      ),
    );
  }
}
