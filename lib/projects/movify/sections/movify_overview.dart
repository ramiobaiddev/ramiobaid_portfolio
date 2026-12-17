import 'package:ramiobaid_portfolio/constants/assets.dart';
import 'package:ramiobaid_portfolio/models/case_study.dart';
import 'package:ramiobaid_portfolio/projects/movify/movify_assets.dart';

const CaseStudyHeroData movifyHero = CaseStudyHeroData(
  title: 'MOVIFY',
  subtitle: 'A place to discover movies & TV.',
  description: 'A movie and TV discovery app designed in Figma and built in Flutter, shipped to Google Play.',
  mockupImage: MovifyAssets.caseStudyMockup,
  googlePlayUrl: 'https://play.google.com/store/apps/details?id=com.rami.movify',
  githubUrl: 'https://github.com/ramiobaiddev/Movify',
  techStack: [
    AppAssets.figma,
    AppAssets.flutter,
    AppAssets.tmdbIcon,
    AppAssets.firebase,
  ],
);

const List<CaseStudyMetric> movifyMetrics = [
  CaseStudyMetric(value: '500+', label: 'Downloaded'),
  CaseStudyMetric(value: '5.0 ★', label: 'Average Rating'),
];

const CaseStudyProblemData movifyProblem = CaseStudyProblemData(
  eyebrow: '01 / THE CHALLENGE',
  title: "There's too much to watch.",
  description:
      "Modern movie discovery is broken by decision fatigue. Viewers spend up to 20 minutes scrolling through overwhelming catalogs across multiple streaming services before deciding what to watch. Movify was created to bring back serendipity, clean curation, and effortless decision-making.",
);

const CaseStudyVisionData movifyVision = CaseStudyVisionData(
  eyebrow: '02 / THE IDEA',
  title: 'What if discovering movies felt effortless?',
  description:
      'Movify was designed around a simple idea: give people a place where they can discover, explore, and save what they want to watch — without getting lost in the process..',
  pillars: [
    VisionPillar(
      badge: 'EFFORTLESS',
      title: 'Frictionless Browsing',
      description: 'Gesture-driven UI that gets out of the way of the content.',
    ),
    VisionPillar(
      badge: 'INTUITIVE',
      title: 'Deep Movie Insights',
      description: 'Trailers, cast filmographies, and reviews in one cohesive tab.',
    ),
    VisionPillar(
      badge: 'FAST',
      title: 'Instant Offline Access',
      description: 'Your watchlist and bookmarked favorites always available offline.',
    ),
    VisionPillar(
      badge: 'UPDATES',
      title: 'Reminders & Notifications',
      description: 'Smart release alerts and episode reminders so you always get the latest updates.',
    ),
  ],
);

const CaseStudyCtaData movifyCta = CaseStudyCtaData(
  eyebrow: 'MOVIFY / AVAILABLE ON ANDROID',
  title: 'Explore MOVIFY for\nyourself.',
  subtitle: 'The movie & TV discovery app, available on Android.',
  googlePlayUrl: 'https://play.google.com/store/apps/details?id=com.rami.movify',
  githubUrl: 'https://github.com/ramiobaiddev/Movify',
);
