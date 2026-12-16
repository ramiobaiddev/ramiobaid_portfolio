import 'package:ramiobaid_portfolio/models/project_model.dart';
import 'package:ramiobaid_portfolio/projects/movify/movify_project.dart';

/// Single source of truth for all portfolio projects and their case studies.
///
/// To add a new project:
/// 1. Create `lib/projects/<id>/<id>_assets.dart` and `<id>_project.dart`.
/// 2. Add the [ProjectEntry] to [portfolioRegistry] below.
const List<ProjectEntry> portfolioRegistry = [
  movifyProject,
];

/// All project cards displayed in the portfolio showcase.
List<ProjectItem> get portfolioProjects => [
  for (final entry in portfolioRegistry) entry.item,
];

/// Lookup a [ProjectEntry] by its [id].
ProjectEntry? findProjectEntry(String? id) {
  if (id == null) return null;
  final normalized = id.toLowerCase();
  for (final entry in portfolioRegistry) {
    if (entry.item.id.toLowerCase() == normalized) {
      return entry;
    }
  }
  return null;
}
