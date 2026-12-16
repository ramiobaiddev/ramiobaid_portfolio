import 'package:jaspr/jaspr.dart';
import 'package:ramiobaid_portfolio/components/case_study/case_study_challenges.dart';
import 'package:ramiobaid_portfolio/components/case_study/case_study_cta.dart';
import 'package:ramiobaid_portfolio/components/case_study/case_study_engineering.dart';
import 'package:ramiobaid_portfolio/components/case_study/case_study_gallery.dart';
import 'package:ramiobaid_portfolio/components/case_study/case_study_hero.dart';
import 'package:ramiobaid_portfolio/components/case_study/case_study_layout.dart';
import 'package:ramiobaid_portfolio/components/case_study/case_study_metrics.dart';
import 'package:ramiobaid_portfolio/components/case_study/case_study_offline.dart';
import 'package:ramiobaid_portfolio/components/case_study/case_study_problem.dart';
import 'package:ramiobaid_portfolio/components/case_study/case_study_structure.dart';
import 'package:ramiobaid_portfolio/components/case_study/case_study_vision.dart';
import 'package:ramiobaid_portfolio/components/case_study/case_study_visual.dart';
import 'package:ramiobaid_portfolio/components/case_study/case_study_wireframes.dart';
import 'package:ramiobaid_portfolio/models/case_study.dart';
import 'package:ramiobaid_portfolio/projects/projects_registry.dart';

/// Router dispatcher component for Case Study pages.
/// Dynamically resolves the project entry based on [id] and renders either
/// a custom builder (if provided) or the standard data-driven layout.
class CaseStudyPage extends StatelessComponent {
  final String? id;

  const CaseStudyPage({this.id, super.key});

  @override
  Component build(BuildContext context) {
    final entry = findProjectEntry(id) ?? portfolioRegistry.first;
    final data = entry.caseStudy;

    if (data == null) {
      return Component.empty();
    }

    if (entry.caseStudyBuilder != null) {
      return entry.caseStudyBuilder!(data);
    }

    return _StandardCaseStudyView(
      data: data,
      technicalSections: entry.technicalSectionsBuilder?.call(),
    );
  }
}

class _StandardCaseStudyView extends StatelessComponent {
  final CaseStudyData data;
  final List<Component>? technicalSections;

  const _StandardCaseStudyView({
    required this.data,
    this.technicalSections,
  });

  @override
  Component build(BuildContext context) {
    final middleSections = technicalSections ??
        [
          if (data.engineering != null) CaseStudyEngineering(data: data.engineering!),
          if (data.challenges != null) CaseStudyChallenges(data: data.challenges!),
          if (data.offline != null) CaseStudyOffline(data: data.offline!),
        ];

    return CaseStudyLayout(
      id: data.id,
      appTitle: data.appTitle,
      theme: data.theme,
      children: [
        // Fixed Top Narrative
        CaseStudyHero(data: data.hero),
        if (data.metrics.isNotEmpty) CaseStudyMetrics(metrics: data.metrics),
        if (data.problem != null) CaseStudyProblem(data: data.problem!),
        if (data.vision != null) CaseStudyVision(data: data.vision!),
        if (data.structure != null) CaseStudyStructure(data: data.structure!),
        if (data.wireframes != null) CaseStudyWireframes(data: data.wireframes!),
        if (data.visual != null) CaseStudyVisual(data: data.visual!),

        // Project-Specific Technical Slot
        ...middleSections,

        // Fixed Bottom Showcase & CTA
        if (data.gallery != null) CaseStudyGallery(data: data.gallery!),
        if (data.cta != null) CaseStudyCta(data: data.cta!),
      ],
    );
  }
}
