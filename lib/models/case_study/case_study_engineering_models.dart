class EngineeringLayer {
  final String badge;
  final String title;
  final String description;

  const EngineeringLayer({
    required this.badge,
    required this.title,
    required this.description,
  });
}

class CaseStudyEngineeringData {
  final String eyebrow;
  final String title;
  final String subtitle;
  final String description;
  final List<EngineeringLayer> layers;

  const CaseStudyEngineeringData({
    this.eyebrow = 'ARCHITECTURE',
    required this.title,
    required this.subtitle,
    required this.description,
    required this.layers,
  });
}

class ChallengeCard {
  final String metric;
  final String label;
  final String description;

  const ChallengeCard({
    required this.metric,
    required this.label,
    required this.description,
  });
}

class CaseStudyChallengesData {
  final String eyebrow;
  final String title;
  final String description;
  final List<ChallengeCard> cards;

  const CaseStudyChallengesData({
    this.eyebrow = 'PERFORMANCE & ROADBLOCKS',
    required this.title,
    required this.description,
    required this.cards,
  });
}

class OfflineFlowStep {
  final String step;
  final String title;

  const OfflineFlowStep({required this.step, required this.title});
}

class CaseStudyOfflineData {
  final String eyebrow;
  final String title;
  final String description;
  final String? secondaryDescription;
  final String flowEyebrow;
  final List<OfflineFlowStep> flowSteps;
  final List<String> techBadges;
  final List<String> mockups;
  final String mockupLabel;

  const CaseStudyOfflineData({
    this.eyebrow = 'OFFLINE SUPPORT',
    required this.title,
    required this.description,
    this.secondaryDescription,
    this.flowEyebrow = 'OFFLINE-FIRST FLOW',
    this.flowSteps = const [],
    this.techBadges = const [],
    this.mockups = const [],
    this.mockupLabel = '',
  });
}
