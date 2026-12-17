import 'package:ramiobaid_portfolio/constants/assets.dart';
import 'package:ramiobaid_portfolio/models/case_study.dart';
import 'package:ramiobaid_portfolio/projects/movify/movify_assets.dart';

const CaseStudyEngineeringData movifyEngineering = CaseStudyEngineeringData(
  eyebrow: '01 / Clean Architecture',
  title: 'Engineering.',
  subtitle: 'Designed to grow, not just to work',
  description:
      'I structured Movify using Clean Architecture, separating the presentation, business logic, and data layers. This keeps features independent and makes the codebase easier to maintain as the app grows.',
  layers: [
    EngineeringLayer(
      badge: 'L1 / ↓',
      title: 'Presentation',
      description: '',
    ),
    EngineeringLayer(
      badge: 'L2 / ↓',
      title: 'Business logic',
      description: '',
    ),
    EngineeringLayer(
      badge: 'L3 / ◆',
      title: 'Data',
      description: '',
    ),
  ],
);

const CaseStudyChallengesData movifyChallenges = CaseStudyChallengesData(
  eyebrow: '02 / PERFORMANCE',
  title: "The UI looked good. But it wasn't always smooth.",
  description: 'Image-heavy screens introduced noticeable frame drops during scrolling and transitions.',
  cards: [
    ChallengeCard(
      metric: '60 FPS',
      label: 'Zero Scroll Jank',
      description: 'Implemented custom ListView slivers and memory-efficient image decoders.',
    ),
    ChallengeCard(
      metric: '100 ms',
      label: 'Poster Caching',
      description: 'Two-tier caching strategy (Memory + Disk) to eliminate blank poster placeholders.',
    ),
    ChallengeCard(
      metric: '-45%',
      label: 'Network Payload',
      description: 'Optimized TMDB API query projection to only fetch necessary field schemas.',
    ),
    ChallengeCard(
      metric: '0 MB',
      label: 'Memory Leak Clean',
      description: 'Strict lifecycle disposal for animations, stream controllers, and video players.',
    ),
  ],
);

const CaseStudyOfflineData movifyOffline = CaseStudyOfflineData(
  eyebrow: '03 / OFFLINE FAVORITES',
  title: "Favorites shouldn't disappear when you're offline.",
  description: 'I wanted favorites to feel instant and reliable, even without a network connection.',
  secondaryDescription:
      'Movify stores favorites locally with Hive and synchronizes them with Firestore when the user is authenticated and connected.',
  flowEyebrow: 'OFFLINE-FIRST FLOW',
  flowSteps: [
    OfflineFlowStep(step: '01 →', title: 'Local storage'),
    OfflineFlowStep(step: '02 →', title: 'Offline access'),
    OfflineFlowStep(step: '03', title: 'Firebase sync'),
  ],
  techBadges: [
    AppAssets.figma,
    AppAssets.flutter,
    AppAssets.dart,
    AppAssets.firebase,
    AppAssets.tmdbIcon,
  ],
  mockups: [
    MovifyAssets.screenFavorites,
  ],
  mockupLabel: 'REMINDERS & WATCHLIST / MOVIFY',
);
