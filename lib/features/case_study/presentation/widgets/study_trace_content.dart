part of 'interactive_pipeline_trace.dart';

extension _StudyExampleContent on StudyExample {
  (String, List<_Step>) _content(AppLocalizations l) => switch (this) {
        StudyExample.nfc => (
            l.studyNfcDemo,
            [
              (Icons.contactless_rounded, l.studyNfc1, l.studyNfc1Body),
              (Icons.memory_rounded, l.studyNfc2, l.studyNfc2Body),
              (Icons.vpn_key_rounded, l.studyNfc3, l.studyNfc3Body),
              (Icons.verified_user_rounded, l.studyNfc4, l.studyNfc4Body),
            ]
          ),
        StudyExample.ring => (
            l.studyRingDemo,
            [
              (Icons.bluetooth_rounded, l.studyRing1, l.studyRing1Body),
              (Icons.tune_rounded, l.studyRing2, l.studyRing2Body),
              (Icons.storage_rounded, l.studyRing3, l.studyRing3Body),
              (Icons.monitor_heart_rounded, l.studyRing4, l.studyRing4Body),
            ]
          ),
        StudyExample.safety => (
            l.studySafetyDemo,
            [
              (Icons.my_location_rounded, l.studySafety1, l.studySafety1Body),
              (Icons.radar_rounded, l.studySafety2, l.studySafety2Body),
              (
                Icons.notifications_active_rounded,
                l.studySafety3,
                l.studySafety3Body
              ),
              (Icons.video_call_rounded, l.studySafety4, l.studySafety4Body),
            ]
          ),
        StudyExample.record => (
            l.studyRecordDemo,
            [
              (Icons.folder_open_rounded, l.studyRecord1, l.studyRecord1Body),
              (Icons.storage_rounded, l.studyRecord2, l.studyRecord2Body),
              (
                Icons.cloud_download_rounded,
                l.studyRecord3,
                l.studyRecord3Body
              ),
              (Icons.view_list_rounded, l.studyRecord4, l.studyRecord4Body),
            ]
          ),
        StudyExample.photo => (
            l.studyPhotoDemo,
            [
              (Icons.photo_camera_rounded, l.studyPhoto1, l.studyPhoto1Body),
              (Icons.crop_rounded, l.studyPhoto2, l.studyPhoto2Body),
              (Icons.cloud_upload_rounded, l.studyPhoto3, l.studyPhoto3Body),
              (Icons.cloud_done_rounded, l.studyPhoto4, l.studyPhoto4Body),
            ]
          ),
        StudyExample.order => (
            l.studyOrderDemo,
            [
              (Icons.shopping_bag_rounded, l.studyOrder1, l.studyOrder1Body),
              (Icons.wifi_off_rounded, l.studyOrder2, l.studyOrder2Body),
              (Icons.sync_rounded, l.studyOrder3, l.studyOrder3Body),
              (
                Icons.check_circle_outline_rounded,
                l.studyOrder4,
                l.studyOrder4Body
              ),
            ]
          ),
      };
}

class _StudyModePicker extends StatelessWidget {
  const _StudyModePicker({
    required this.selectedExample,
    required this.l10n,
    required this.onSelect,
  });

  final StudyExample selectedExample;
  final AppLocalizations l10n;
  final ValueChanged<StudyExample> onSelect;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.xs,
      children: [
        for (final mode in [StudyExample.nfc, StudyExample.ring])
          Semantics(
            selected: selectedExample == mode,
            child: TextButton(
              style: TextButton.styleFrom(
                minimumSize: const Size(44, 44),
                backgroundColor: selectedExample == mode
                    ? context.accentText.withValues(alpha: .12)
                    : context.tonalSurface,
                foregroundColor: selectedExample == mode
                    ? context.accentText
                    : context.onSurface,
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.smd, vertical: AppSpacing.sm),
                textStyle: const TextStyle(
                    fontSize: AppTypography.caption,
                    fontWeight: FontWeight.w600),
              ),
              onPressed: () => onSelect(mode),
              child: Text(mode == StudyExample.nfc
                  ? l10n.studyGateMode
                  : l10n.studyRingMode),
            ),
          ),
      ],
    );
  }
}
