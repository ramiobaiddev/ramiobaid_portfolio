class CaseStudyWireframesData {
  final String eyebrow;
  final String title;
  final String description;
  final List<String> wireframes;

  const CaseStudyWireframesData({
    this.eyebrow = 'WIREFRAMES',
    required this.title,
    required this.description,
    required this.wireframes,
  });
}

class CaseStudyVisualData {
  final String eyebrow;
  final String title;
  final String description;
  final String spotlightMockup;
  final List<String> showcaseScreens;

  const CaseStudyVisualData({
    this.eyebrow = 'VISUAL DESIGN',
    required this.title,
    required this.description,
    required this.spotlightMockup,
    required this.showcaseScreens,
  });
}

class GalleryCategory {
  final String title;
  final List<String> screenshots;

  const GalleryCategory({
    required this.title,
    required this.screenshots,
  });
}

class CaseStudyGalleryData {
  final String eyebrow;
  final String title;
  final String accentTitle;
  final List<GalleryCategory> categories;

  const CaseStudyGalleryData({
    this.eyebrow = 'THE COMPLETE EXPERIENCE',
    required this.title,
    required this.accentTitle,
    required this.categories,
  });
}
