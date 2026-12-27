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
          StudySection(
            key: keys.problemKey,
            title: l10n.studyProblem,
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Prose(
                  'For my Software Engineering graduation project at Al-Hussein Bin Talal '
                  'University, I built RaqibJo around a family’s response to an alert. A '
                  'parent needed to check the map, see whether a child had left a safe '
                  'area and start a chat or video call in the same app.',
                ),
                SizedBox(height: AppSpacing.md),
                Prose(
                  'Location updates had to continue with the screen off. A foreground '
                  'service with a persistent notification handled tracking, while the two '
                  'devices needed to keep family membership, notification tokens, safety '
                  'boundaries and messages in sync.',
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.roleKey,
            title: l10n.studyRole,
            child: const BulletList(items: [
              'I built the native Android app in Java, from registration and family '
                  'pairing to live location sharing.',
              'I connected the foreground GPS service to Firebase and built the live map,'
                  ' adjustable safety radius and boundary checks in MapsActivity.',
              'I added one-tap SOS alerts, family chat and audio and video calls with '
                  'PeerJS and WebRTC.',
            ]),
          ),
          const SizedBox(height: AppSpacing.xxl),
          KeyedSubtree(
            key: keys.archKey,
            child: ChapterHeading(l10n.studyArchitecture, withRule: true),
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
            'After email verification, Firestore stores each person’s role and family '
            'ID. Firebase Realtime Database keeps the map coordinates, safety radius, '
            'messaging tokens and family chat in sync.',
          ),
          const SizedBox(height: AppSpacing.lg),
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
          const SizedBox(height: AppSpacing.sm),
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
          const SizedBox(height: AppSpacing.sm),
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
          StudySection(
            key: keys.outcomesKey,
            title: l10n.studyOutcomes,
            child: OutcomeNotes(
              items: [
                l10n.studyRaqibOutcome1,
                l10n.studyRaqibOutcome2,
                l10n.studyRaqibOutcome3,
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          StudySection(
            key: keys.lessonsKey,
            title: l10n.studyLessons,
            child: const Prose(
              'Keeping a family map current taught me how quickly GPS drains a battery. '
              'Today I’d use Android geofencing for boundary alerts, move notification '
              'delivery to authenticated Cloud Functions, remove listeners when tracking '
              'stops and use native WebRTC.',
              emphasis: true,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          const CaseStudyFooterCta(slug: 'raqibjo'),
          const SizedBox(height: AppSpacing.xxl),
          RelatedCaseStudies(
            currentSlug: 'raqibjo',
            isDesktop: isDesktop,
          ),
        ];
      },
    );
  }
}
