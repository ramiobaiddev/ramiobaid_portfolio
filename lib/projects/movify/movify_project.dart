import 'package:jaspr/jaspr.dart';
import 'package:ramiobaid_portfolio/components/case_study/case_study_challenges.dart';
import 'package:ramiobaid_portfolio/components/case_study/case_study_engineering.dart';
import 'package:ramiobaid_portfolio/components/case_study/case_study_offline.dart';
import 'package:ramiobaid_portfolio/constants/assets.dart';
import 'package:ramiobaid_portfolio/models/case_study.dart';
import 'package:ramiobaid_portfolio/models/project_model.dart';
import 'package:ramiobaid_portfolio/projects/movify/movify_assets.dart';
import 'package:ramiobaid_portfolio/projects/movify/sections/movify_design.dart';
import 'package:ramiobaid_portfolio/projects/movify/sections/movify_engineering.dart';
import 'package:ramiobaid_portfolio/projects/movify/sections/movify_overview.dart';

/// Portfolio entry for MOVIFY (card + full case study).
const ProjectEntry movifyProject = ProjectEntry(
  item: ProjectItem(
    id: 'movify',
    title: 'MOVIFY',
    appIcon: MovifyAssets.icon,
    description: 'A movie & TV discovery app, designed in Figma and built with Flutter.',
    mobileMockup: MovifyAssets.cardMobileMockup,
    desktopMockup: MovifyAssets.cardDesktopMockup,
    desktopGradient: 'linear-gradient(270deg, #00E5FF 0%, #1664EB 38%, #183D8E 65%, #121418 100%)',
    mobileGradient: 'linear-gradient(180deg, #00E5FF 0%, #1664EB 38%, #183D8E 65%, #121418 100%)',
    techStack: [
      AppAssets.figma,
      AppAssets.flutter,
      AppAssets.dart,
      AppAssets.firebase,
    ],
    caseStudyUrl: '/case-study/movify',
    googlePlayUrl: 'https://play.google.com/store/apps/details?id=com.rami.movify',
  ),
  caseStudy: movifyCaseStudy,
  technicalSectionsBuilder: _buildMovifyTechnicalSections,
);

List<Component> _buildMovifyTechnicalSections() => const [
  CaseStudyEngineering(data: movifyEngineering),
  CaseStudyChallenges(data: movifyChallenges),
  CaseStudyOffline(data: movifyOffline),
];

/// Complete case study data for MOVIFY, assembled from section files.
const CaseStudyData movifyCaseStudy = CaseStudyData(
  id: 'movify',
  appTitle: 'MOVIFY',
  theme: CaseStudyTheme(
    primaryColor: '#1664EB',
    accentColor: '#00E5FF',
    heroGradient: 'linear-gradient(115deg, #121418 0%, #183D8E 42%, #1664EB 78%, #00C8FF 100%)',
    problemBgColor: '#00E5FF',
  ),
  hero: movifyHero,
  metrics: movifyMetrics,
  problem: movifyProblem,
  vision: movifyVision,
  structure: movifyStructure,
  wireframes: movifyWireframes,
  visual: movifyVisual,
  engineering: movifyEngineering,
  challenges: movifyChallenges,
  offline: movifyOffline,
  gallery: movifyGallery,
  cta: movifyCta,
);
