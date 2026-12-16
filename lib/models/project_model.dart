import 'package:jaspr/jaspr.dart';
import 'package:ramiobaid_portfolio/models/case_study.dart';

/// Represents a showcased project card in the portfolio.
class ProjectItem {
  final String id;
  final String title;
  final String appIcon;
  final String description;
  final String mobileMockup;
  final String desktopMockup;
  final String desktopGradient;
  final String mobileGradient;
  final List<String> techStack;
  final String? caseStudyUrl;
  final String? googlePlayUrl;

  const ProjectItem({
    required this.id,
    required this.title,
    required this.appIcon,
    required this.description,
    required this.mobileMockup,
    required this.desktopMockup,
    this.desktopGradient = 'linear-gradient(90deg, #CCDAFF 0%, #4776EB 40%, #294BA3 60%, #00103A 100%)',
    this.mobileGradient = 'linear-gradient(180deg, #0B132B 0%, #050B1A 100%)',
    required this.techStack,
    this.caseStudyUrl,
    this.googlePlayUrl,
  });
}

/// Bundles a portfolio project card with its optional case study data,
/// project-specific technical sections slot, and optional full-page override.
class ProjectEntry {
  final ProjectItem item;
  final CaseStudyData? caseStudy;
  final List<Component> Function()? technicalSectionsBuilder;
  final Component Function(CaseStudyData data)? caseStudyBuilder;

  const ProjectEntry({
    required this.item,
    this.caseStudy,
    this.technicalSectionsBuilder,
    this.caseStudyBuilder,
  });
}
