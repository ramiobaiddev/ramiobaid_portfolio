import 'package:ramiobaid_portfolio/models/case_study.dart';
import 'package:ramiobaid_portfolio/projects/movify/movify_assets.dart';

const CaseStudyStructureData movifyStructure = CaseStudyStructureData(
  eyebrow: '03 / INFORMATION ARCHITECTURE',
  title: 'STRUCTURE.',
  subtitle: 'Before designing screens, I had to understand the structure.',
  description: '',
  diagramImage: MovifyAssets.iaDiagram,
);

const CaseStudyWireframesData movifyWireframes = CaseStudyWireframesData(
  eyebrow: '04 / WIREFRAMES',
  title: 'The first version was about getting the structure right.',
  description:
      'Before thinking about colors, imagery, or animations, I focused on hierarchy and navigation. The wireframes helped me test how the main pieces of the experience should fit together.',
  wireframes: [
    MovifyAssets.wfCollection,
    MovifyAssets.wfSearchFilter,
    MovifyAssets.wfHome,
    MovifyAssets.wfDetails,
    MovifyAssets.wfFavorites,
  ],
);

const CaseStudyVisualData movifyVisual = CaseStudyVisualData(
  eyebrow: '05 / TRANSFORMATION',
  title: 'Then the interface started to feel like Movify.',
  description:
      'I wanted the interface to feel cinematic without sacrificing clarity. Strong imagery creates visual interest, while consistent spacing, typography, cards, and navigation keep the experience easy to understand.',
  spotlightMockup: MovifyAssets.screenHome,
  showcaseScreens: [
    MovifyAssets.screenCollection,
    MovifyAssets.screenSearch,
    MovifyAssets.screenHome,
    MovifyAssets.screenDetails,
    MovifyAssets.screenFavorites,
  ],
);

const CaseStudyGalleryData movifyGallery = CaseStudyGalleryData(
  eyebrow: '06 / MOVIFY FINAL UI',
  title: 'From an idea to a product people can actually use.',
  accentTitle: 'THE APP.',
  categories: [
    GalleryCategory(
      title: 'DISCOVERY & REMINDERS',
      screenshots: [
        MovifyAssets.screenHome,
        MovifyAssets.screenComingUp,
        MovifyAssets.screenForYou,
        MovifyAssets.screenDiscoverTop,
      ],
    ),
    GalleryCategory(
      title: 'SEARCH & FILTERING',
      screenshots: [
        MovifyAssets.screenSearch,
        MovifyAssets.screenSearchPerson,
        MovifyAssets.screenSearchKeyword,
        MovifyAssets.screenAdvancedFilter,
      ],
    ),
    GalleryCategory(
      title: 'DETAILS, SEASONS & EPISODES',
      screenshots: [
        MovifyAssets.screenDetails,
        MovifyAssets.screenSeriesDetailsTop,
        MovifyAssets.screenSeasons,
        MovifyAssets.screenSeasonView,
        MovifyAssets.screenSeasonBottom,
        MovifyAssets.screenSeriesDetailsBottom,
        MovifyAssets.screenSeasonBottomSheet,
        MovifyAssets.screenEpisodeBottomSheet,
      ],
    ),
    GalleryCategory(
      title: 'COLLECTIONS, HISTORY & PROFILE',
      screenshots: [
        MovifyAssets.screenDiscover,
        MovifyAssets.screenCollection,
        MovifyAssets.screenHistory,
        MovifyAssets.screenProfile,
      ],
    ),
  ],
);
