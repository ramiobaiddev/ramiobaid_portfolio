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
    desktopGradient: 'linear-gradient(270deg, #CCDAFF 0%, #4776EB 40%, #294BA3 60%,#00103A 100%)',
    mobileGradient: 'linear-gradient(180deg, #CCDAFF 0%, #4776EB 40%, #294BA3 60%,#00103A 100%)',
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
    primaryColor: '#0052FF',
    accentColor: '#FFAA01',
    heroGradient: 'linear-gradient(90deg, #012266 0%, #0156ff 50%, #679aff 100%)',
    problemBgColor: '#FFAA01',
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
