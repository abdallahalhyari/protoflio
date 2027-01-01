import 'dart:async';

import 'package:flutter/material.dart';
import 'package:profile/app/boot_screens.dart';
import 'package:profile/core/bloc/locale/locale_bloc.dart';
import 'package:profile/core/bloc/theme/theme_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:profile/core/di/injection.dart';
import 'package:profile/features/contact/domain/repositories/contact_repository.dart';
import 'package:profile/features/engineering/domain/repositories/architecture_repository.dart';
import 'package:profile/features/experience/domain/repositories/experience_repository.dart';
import 'package:profile/features/projects/domain/repositories/project_repository.dart';
import 'package:profile/features/skills/domain/repositories/skill_repository.dart';
import 'package:profile/features/experience/data/repositories/local_experience_repository.dart';
import 'package:profile/features/projects/data/repositories/local_project_repository.dart';
import 'package:profile/features/skills/data/repositories/local_skill_repository.dart';
import 'package:profile/core/services/boot_handoff.dart';
import 'package:profile/core/services/sound_service.dart';

const _kSplashErrorDelay = Duration(milliseconds: 700);
const _themePrefsKey = ThemeBloc.prefsKey;
const _localePrefsKey = LocaleBloc.prefsKey;
ThemeMode readInitialThemeMode(SharedPreferences prefs, {Uri? uri}) {
  return ThemeBloc.resolveInitial(
    uri: uri ?? Uri.base,
    stored: prefs.getString(_themePrefsKey),
  );
}

Locale readInitialLocale(SharedPreferences prefs, {Uri? uri}) {
  return LocaleBloc.resolveInitial(
    uri: uri ?? Uri.base,
    stored: prefs.getString(_localePrefsKey),
  );
}

Future<void> loadInitialData({
  required LocalProjectRepository projectRepo,
  required LocalExperienceRepository experienceRepo,
  required LocalSkillRepository skillRepo,
}) async {
  final sound =
      SoundService.instance.load().catchError((Object error, StackTrace st) {
    FlutterError.reportError(FlutterErrorDetails(
      exception: error,
      stack: st,
      library: 'profile',
      context: ErrorDescription('Failed to load sound effects.'),
    ));
  });
  unawaited(sound);
  await Future.wait([
    projectRepo.load(),
    experienceRepo.load(),
    skillRepo.load(),
  ]);
}

class AppBootstrapData {
  const AppBootstrapData({
    required this.initialTheme,
    required this.initialLocale,
    required this.projectRepo,
    required this.experienceRepo,
    required this.skillRepo,
    required this.architectureRepo,
    required this.contactRepo,
  });

  final ThemeMode initialTheme;
  final Locale initialLocale;
  final LocalProjectRepository projectRepo;
  final LocalExperienceRepository experienceRepo;
  final LocalSkillRepository skillRepo;
  final ArchitectureRepository architectureRepo;
  final ContactRepository contactRepo;
}

class AppBootstrapper extends StatefulWidget {
  const AppBootstrapper({
    super.key,
    required this.builder,
    this.bootstrapOverride,
  });

  final Widget Function(AppBootstrapData data) builder;
  final Future<AppBootstrapData>? bootstrapOverride;

  @override
  State<AppBootstrapper> createState() => _AppBootstrapperState();
}

class _AppBootstrapperState extends State<AppBootstrapper> {
  late Future<AppBootstrapData> _bootstrapFuture;
  bool _didMinimumSplashTimePass = false;
  bool _announcedReady = false;
  Timer? _minimumSplashTimer;
  Timer? _readyTimer;

  @override
  void initState() {
    super.initState();
    _bootstrapFuture = widget.bootstrapOverride ?? _bootstrap();
    _scheduleMinimumSplash();
  }

  @override
  void dispose() {
    _minimumSplashTimer?.cancel();
    _readyTimer?.cancel();
    super.dispose();
  }

  void _scheduleMinimumSplash() {
    _minimumSplashTimer?.cancel();
    _minimumSplashTimer = Timer(_kSplashErrorDelay, () {
      if (!mounted) return;
      setState(() {
        _didMinimumSplashTimePass = true;
      });
    });
  }

  Future<void> _retry() async {
    setState(() {
      _didMinimumSplashTimePass = false;
      _bootstrapFuture = widget.bootstrapOverride ?? _bootstrap();
    });
    _scheduleMinimumSplash();
  }

  /// Lets the HTML boot screen go once a real screen (the app, or the
  /// retry screen) has painted under it. Waits one more frame past the
  /// first: on the web the frame is drawn off the main thread and can
  /// reach the screen after this frame's callbacks have run.
  void _announceReady() {
    if (_announcedReady) return;
    _announcedReady = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _readyTimer?.cancel();
      _readyTimer = Timer(Duration.zero, () {
        if (mounted) signalAppReady();
      });
    });
  }

  Future<AppBootstrapData> _bootstrap() async {
    late final ThemeMode initTheme;
    late final Locale initLocale;

    try {
      final prefs = await SharedPreferences.getInstance();
      initTheme = readInitialThemeMode(prefs);
      initLocale = readInitialLocale(prefs);
      if (LocaleBloc.languageFromUrl(Uri.base) case final code?) {
        unawaited(LocaleBloc.persist(code));
      }
    } catch (error, stackTrace) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'profile',
          context: ErrorDescription('Failed to read startup preferences.'),
        ),
      );
      initTheme = ThemeMode.dark;
      initLocale = const Locale('en');
    }

    PaintingBinding.instance.imageCache.maximumSizeBytes = 100 * 1024 * 1024;
    PaintingBinding.instance.imageCache.maximumSize = 100;

    if (!ServiceLocator.instance.isRegistered<ProjectRepository>()) {
      ServiceLocator.instance.setup();
    }

    final projectRepo = ServiceLocator.instance.get<ProjectRepository>()
        as LocalProjectRepository;
    final experienceRepo = ServiceLocator.instance.get<ExperienceRepository>()
        as LocalExperienceRepository;
    final skillRepo =
        ServiceLocator.instance.get<SkillRepository>() as LocalSkillRepository;
    final architectureRepo =
        ServiceLocator.instance.get<ArchitectureRepository>();
    final contactRepo = ServiceLocator.instance.get<ContactRepository>();

    await loadInitialData(
      projectRepo: projectRepo,
      experienceRepo: experienceRepo,
      skillRepo: skillRepo,
    );

    return AppBootstrapData(
      initialTheme: initTheme,
      initialLocale: initLocale,
      projectRepo: projectRepo,
      experienceRepo: experienceRepo,
      skillRepo: skillRepo,
      architectureRepo: architectureRepo,
      contactRepo: contactRepo,
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<AppBootstrapData>(
      future: _bootstrapFuture,
      builder: (context, snapshot) {
        // Content shows as soon as it's ready: holding it for the minimum
        // splash cost ~570ms of first content on the live site. The
        // minimum only fronts the error screen, so a quick failure (or
        // a retry) doesn't flash between loading and error.
        if (snapshot.hasData) {
          _announceReady();
          return widget.builder(snapshot.data!);
        }
        if (snapshot.hasError && _didMinimumSplashTimePass) {
          _announceReady();
          return StartupErrorScreen(onRetry: _retry);
        }
        return const StartupLoadingScreen();
      },
    );
  }
}
