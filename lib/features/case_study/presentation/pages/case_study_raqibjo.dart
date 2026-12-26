import 'package:flutter/material.dart';
import 'package:profile/core/theme/tokens.dart';
import 'package:profile/features/case_study/presentation/pages/related_case_studies.dart';
import 'package:profile/features/case_study/presentation/widgets/case_study_widgets.dart';
import 'package:profile/features/case_study/presentation/widgets/raqibjo_safety_demo.dart';
import 'package:profile/features/projects/presentation/widgets/raqibjo_safety_diagram.dart';
import 'package:profile/l10n/app_localizations.dart';

/// Deep-dive case study on RaqibJo, Abdallah Alhyari's B.Sc. Software
/// Engineering graduation project built in native Android (Java).
class RaqibJoCaseStudy extends StatelessWidget {
  const RaqibJoCaseStudy({super.key});

  static const String routePath = '/work/raqibjo';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return CaseStudyScaffold(
      slug: 'raqibjo',
      appBarTitle: l10n.studyCaseStudy('RaqibJo'),
      shareTitle: 'RaqibJo — Android Graduation Project',
      sliversBuilder: (context, keys, isDesktop) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return [
          CaseStudyMasthead(
            chapter: '05',
            rolePeriod: l10n.raqibUniversity,
            title: 'RaqibJo',
            slug: 'raqibjo',
            heroImagePath: 'assets/images/projects/raqibjo.webp',
            intro: l10n.studyRaqibIntro,
            summary: CaseStudyAtAGlance(
              slug: 'raqibjo',
              challenge: l10n.studyRaqibChallenge,
              built: l10n.studyRaqibBuilt,
              result: l10n.studyRaqibResult,
              outcomesKey: keys.outcomesKey,
              isDesktop: isDesktop,
            ),
            techStack: const [
              'Android (Java)',
              'FusedLocationProvider',
              'Google Maps SDK',
              'Firebase Auth',
              'Cloud Firestore',
              'Realtime Database',
              'FCM Push',
              'PeerJS / WebRTC',
            ],
            company: 'Al-Hussein Bin Talal University',
            isDesktop: isDesktop,
            heroFit: BoxFit.contain,
          ),
          CaseStudyLanguageNote(l10n.studyEnglishNote),
          const SizedBox(height: AppSpacing.xxl),
          KeyedSubtree(
            key: keys.problemKey,
            child: ChapterHeading(l10n.studyProblem),
          ),
          const SizedBox(height: AppSpacing.md),
          const Prose(
            'Built as my Software Engineering graduation project at Al-Hussein Bin Talal '
            'University, RaqibJo addresses a practical family safety gap: parents needed '
            'a single mobile workspace to view a child device\'s live location on a map, '
            'define an expected safety boundary, receive immediate alerts when that perimeter '
            'is crossed or an SOS distress button is pressed, and open a direct message or '
            'video call without switching tools.',
          ),
          const SizedBox(height: AppSpacing.md),
          const Prose(
            'The engineering constraints centered on Android lifecycle survival and real-time '
            'state coordination: child location tracking must keep streaming inside a '
            'Notification-backed foreground service rather than being suspended when the app '
            'moves off-screen, while family memberships, device notification tokens, safety '
            'radii, and chat payloads must stay synchronized across linked parent and child devices.',
          ),
          const SizedBox(height: AppSpacing.xxl),
          KeyedSubtree(
            key: keys.roleKey,
            child: ChapterHeading(l10n.studyRole),
          ),
          const SizedBox(height: AppSpacing.md),
          const BulletList(items: [
            'Architected and implemented the native Android Java client cleanly across registration, map monitoring, foreground GPS tracking, SOS triggers, messaging, and video calling.',
            'Engineered an Android foreground LocationServices pipeline powered by FusedLocationProviderClient writing live coordinates to linked family subtrees in Firebase Realtime Database.',
            'Built the Google Maps safety monitor (MapsActivity) rendering live markers, an adjustable perimeter circle overlay, and great-circle boundary distance checks.',
            'Implemented the one-tap SOS screen (Help_Press) alongside Firebase Cloud Messaging dispatch, Realtime Database group chat, and an embedded PeerJS WebRTC calling bridge.',
          ]),
          const SizedBox(height: AppSpacing.xxl),
          KeyedSubtree(
            key: keys.archKey,
            child: ChapterHeading(l10n.studyArchitecture),
          ),
          const SizedBox(height: AppSpacing.md),
          EnglishContent(
            child: RaqibJoSafetyDiagram(
              isDesktop: isDesktop,
              isDark: isDark,
              showTitle: false,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          const EnglishContent(
            child: RaqibJoSafetyDemo(),
          ),
          const SizedBox(height: AppSpacing.md),
          const Prose(
            'RaqibJo pairs Cloud Firestore user profiles (storing role assignments and linked '
            'family parentid identifiers after Firebase Auth email verification) with low-latency '
            'Firebase Realtime Database channels for live coordinates, safety-radius selection, '
            'FCM device token fan-out, and chat threads.',
          ),
          const SizedBox(height: AppSpacing.xxl),
          const TechnicalChapter(
            title: 'Foreground GPS tracking & family pairing',
            steps: [
              TechStep(
                layer: 'Auth & Roles',
                title: 'Parent-child account linking',
                body:
                    'Registration splits accounts into parent and child roles backed by Firebase Authentication email verification and Firestore user documents indexed by a shared family parentid.',
              ),
              TechStep(
                layer: 'Location',
                title: 'Persistent foreground service',
                body:
                    'Started LocationServices on a dedicated Android NotificationChannel using FusedLocationProviderClient at high accuracy so active location updates survive background navigation.',
              ),
              TechStep(
                layer: 'Realtime Sync',
                title: 'Scoped Realtime Database paths',
                body:
                    'Published live child latitude and longitude nodes under the parent family subtree so guardian devices observing that group reflect movement as updates arrive.',
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),
          const TechnicalChapter(
            title: 'Google Maps perimeter & safety-radius alerts',
            steps: [
              TechStep(
                layer: 'Visualization',
                title: 'Hybrid map & safety circle overlay',
                body:
                    'Configured Google Maps with hybrid satellite imagery, per-member markers, and a red translucent Circle overlay dynamically sized from the parent\'s chosen kilometer perimeter.',
              ),
              TechStep(
                layer: 'Controls',
                title: 'Role-gated perimeter configuration',
                body:
                    'Restricted the perimeter radius selector in the UI to parent accounts and synchronized the chosen radius node across Firebase Realtime Database.',
              ),
              TechStep(
                layer: 'Detection',
                title: 'Great-circle distance checks',
                body:
                    'Evaluated surface distance in meters between parent and child coordinates against the active perimeter radius and dispatched high-priority notifications whenever a boundary breach occurred.',
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),
          const TechnicalChapter(
            title: 'One-tap SOS alerts, family chat & WebRTC calls',
            steps: [
              TechStep(
                layer: 'SOS Trigger',
                title: 'Instant family push fan-out',
                body:
                    'Help_Press resolves registered family FCM tokens under the parent node (excluding the sender) and dispatches high-priority Firebase Cloud Messaging alerts displayed immediately on guardian lock screens.',
              ),
              TechStep(
                layer: 'Messaging',
                title: 'Family chat room & photo sharing',
                body:
                    'Implemented group messaging inside ChatRoom using Firebase Realtime Database listeners, custom list adapters, Camera/Storage FileProvider image capture, and Firebase Storage uploads.',
              ),
              TechStep(
                layer: 'Audio / Video',
                title: 'PeerJS WebRTC calling bridge',
                body:
                    'Built a WebView JavascriptInterface bridge running PeerJS local and remote video streams with native microphone and camera mute toggles.',
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),
          KeyedSubtree(
            key: keys.outcomesKey,
            child: ChapterHeading(l10n.studyOutcomes),
          ),
          const SizedBox(height: AppSpacing.md),
          OutcomeNotes(
            items: [
              l10n.studyRaqibOutcome1,
              l10n.studyRaqibOutcome2,
              l10n.studyRaqibOutcome3,
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),
          KeyedSubtree(
            key: keys.lessonsKey,
            child: ChapterHeading(l10n.studyLessons),
          ),
          const SizedBox(height: AppSpacing.md),
          const Prose(
            'Building RaqibJo early in my career gave me first-hand experience with real-world '
            'Android background restrictions, GPS battery tradeoffs, and multi-device Firebase state. '
            'Looking back as a Senior Engineer, revisiting this architecture highlights concrete '
            'production upgrades I apply today: moving notification fan-out from client HTTP calls '
            'into authenticated Cloud Functions, detaching Firestore listeners on service teardown '
            'inside ViewModel/WorkManager scopes, using Android\'s hardware GeofencingClient for '
            'power-efficient perimeter triggers, and replacing the embedded WebView bridge with '
            'native WebRTC.',
          ),
          const SizedBox(height: AppSpacing.xxl),
          RelatedCaseStudies(
            currentSlug: 'raqibjo',
            isDesktop: isDesktop,
          ),
          const SizedBox(height: AppSpacing.xxl),
          const CaseStudyFooterCta(slug: 'raqibjo'),
          const SizedBox(height: AppSpacing.xl),
        ];
      },
    );
  }
}
