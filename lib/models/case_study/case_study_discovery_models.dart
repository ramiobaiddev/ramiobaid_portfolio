class CaseStudyProblemData {
  final String eyebrow;
  final String title;
  final String description;

  const CaseStudyProblemData({
    this.eyebrow = 'THE CHALLENGE',
    required this.title,
    required this.description,
  });
}

class VisionPillar {
  final String badge;
  final String title;
  final String description;

  const VisionPillar({
    required this.badge,
    required this.title,
    required this.description,
  });
}

class CaseStudyVisionData {
  final String eyebrow;
  final String title;
  final String description;
  final List<VisionPillar> pillars;

  const CaseStudyVisionData({
    this.eyebrow = 'VISION',
    required this.title,
    required this.description,
    this.pillars = const [],
  });
}

class CaseStudyStructureData {
  final String eyebrow;
  final String title;
  final String subtitle;
  final String description;
  final String diagramImage;

  const CaseStudyStructureData({
    this.eyebrow = 'INFORMATION ARCHITECTURE',
    required this.title,
    required this.subtitle,
    required this.description,
    required this.diagramImage,
  });
}
