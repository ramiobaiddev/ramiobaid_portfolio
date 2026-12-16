import 'package:ramiobaid_portfolio/models/case_study/case_study_design_models.dart';
import 'package:ramiobaid_portfolio/models/case_study/case_study_discovery_models.dart';
import 'package:ramiobaid_portfolio/models/case_study/case_study_engineering_models.dart';

/// Models for scalable and data-driven Case Study pages.
class CaseStudyTheme {
  final String primaryColor;
  final String accentColor;
  final String heroGradient;
  final String problemBgColor;

  const CaseStudyTheme({
    required this.primaryColor,
    required this.accentColor,
    required this.heroGradient,
    required this.problemBgColor,
  });
}

class CaseStudyMetric {
  final String value;
  final String label;

  const CaseStudyMetric({
    required this.value,
    required this.label,
  });
}

class CaseStudyHeroData {
  final String tagline;
  final String title;
  final String subtitle;
  final String description;
  final String mockupImage;
  final String? googlePlayUrl;
  final String? githubUrl;
  final List<String> techStack;

  const CaseStudyHeroData({
    this.tagline = '',
    required this.title,
    required this.subtitle,
    this.description = '',
    required this.mockupImage,
    this.googlePlayUrl,
    this.githubUrl,
    this.techStack = const [],
  });
}

class CaseStudyCtaData {
  final String? eyebrow;
  final String title;
  final String subtitle;
  final String? googlePlayUrl;
  final String? githubUrl;

  const CaseStudyCtaData({
    this.eyebrow,
    required this.title,
    required this.subtitle,
    this.googlePlayUrl,
    this.githubUrl,
  });
}

/// The master Case Study Data model.
class CaseStudyData {
  final String id;
  final String appTitle;
  final CaseStudyTheme theme;
  final CaseStudyHeroData hero;
  final List<CaseStudyMetric> metrics;
  final CaseStudyProblemData? problem;
  final CaseStudyVisionData? vision;
  final CaseStudyStructureData? structure;
  final CaseStudyWireframesData? wireframes;
  final CaseStudyVisualData? visual;
  final CaseStudyEngineeringData? engineering;
  final CaseStudyChallengesData? challenges;
  final CaseStudyOfflineData? offline;
  final CaseStudyGalleryData? gallery;
  final CaseStudyCtaData? cta;

  const CaseStudyData({
    required this.id,
    required this.appTitle,
    required this.theme,
    required this.hero,
    this.metrics = const [],
    this.problem,
    this.vision,
    this.structure,
    this.wireframes,
    this.visual,
    this.engineering,
    this.challenges,
    this.offline,
    this.gallery,
    this.cta,
  });
}
