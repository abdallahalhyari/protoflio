import 'package:profile/features/projects/domain/entities/project.dart';
import 'package:profile/l10n/app_localizations.dart';

const natRingStack = [
  'Flutter',
  'BLE',
  'TelemetryBloc',
  'SQLCipher',
  'Live ECG'
];

/// The project's title. Descriptive, so it is translated; the company
/// name inside it is not.
String localizedProjectName(AppLocalizations loc, Project project) {
  return switch (project.company) {
    'NatHealth' => loc.projectNameNatHealth,
    'ESKADENIA Software' => loc.projectNameEskadenia,
    'Solutions Now IT' => loc.projectNameSolutions,
    'Future Advanced Internet Solutions' => loc.projectNameFais,
    _ => project.name,
  };
}

String localizedProjectTagline(AppLocalizations loc, Project project) {
  return switch (project.company) {
    'NatHealth' => loc.projectTaglineNatHealth,
    'ESKADENIA Software' => loc.projectTaglineEskadenia,
    'Solutions Now IT' => loc.projectTaglineSolutions,
    'Future Advanced Internet Solutions' => loc.projectTaglineFais,
    _ => project.tagline,
  };
}

String? localizedProjectOutcome(AppLocalizations loc, Project project) {
  if (project.results == null || project.results!.isEmpty) return null;

  return switch (project.company) {
    'NatHealth' => loc.projectOutcomeNatHealth,
    'ESKADENIA Software' => loc.projectOutcomeEskadenia,
    'Solutions Now IT' => loc.projectOutcomeSolutions,
    'Future Advanced Internet Solutions' => loc.projectOutcomeFais,
    _ => project.results!.first,
  };
}

/// Metric numbers are intentionally omitted on Work cards so each entry leads
/// with its plain qualitative outcome instead of headline figures.
({String value, String label})? localizedProjectFigure(
        AppLocalizations loc, Project project) =>
    null;

/// The case study in three lines: what was hard, how it was built, and
/// what I personally did.
({String problem, String system, String role})? localizedProjectCase(
    AppLocalizations loc, Project project) {
  return switch (project.company) {
    'NatHealth' => (
        problem: loc.projectProblemNatHealth,
        system: loc.projectSystemNatHealth,
        role: loc.projectRoleNatHealth,
      ),
    'ESKADENIA Software' => (
        problem: loc.projectProblemEskadenia,
        system: loc.projectSystemEskadenia,
        role: loc.projectRoleEskadenia,
      ),
    'Solutions Now IT' => (
        problem: loc.projectProblemSolutions,
        system: loc.projectSystemSolutions,
        role: loc.projectRoleSolutions,
      ),
    'Future Advanced Internet Solutions' => (
        problem: loc.projectProblemFais,
        system: loc.projectSystemFais,
        role: loc.projectRoleFais,
      ),
    _ => null,
  };
}
