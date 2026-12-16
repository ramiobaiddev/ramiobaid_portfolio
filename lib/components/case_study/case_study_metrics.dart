import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:ramiobaid_portfolio/models/case_study.dart';

class CaseStudyMetrics extends StatelessComponent {
  final List<CaseStudyMetric> metrics;

  const CaseStudyMetrics({required this.metrics, super.key});

  @override
  Component build(BuildContext context) {
    if (metrics.isEmpty) {
      return Component.empty();
    }

    return div(classes: 'cs-hero__stripe', [
      div(classes: 'cs-hero__stripe-inner', [
        for (final metric in metrics)
          div(classes: 'cs-stripe-item', [
            h3(classes: 'cs-stripe-num', [Component.text(metric.value)]),
            p(classes: 'cs-stripe-label', [Component.text(metric.label)]),
          ]),
      ]),
    ]);
  }
}
