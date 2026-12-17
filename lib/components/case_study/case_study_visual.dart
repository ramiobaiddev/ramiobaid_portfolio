import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:ramiobaid_portfolio/components/case_study/case_study_eyebrow.dart';
import 'package:ramiobaid_portfolio/components/common/section_eyebrow.dart';
import 'package:ramiobaid_portfolio/models/case_study.dart';

class CaseStudyVisual extends StatelessComponent {
  final CaseStudyVisualData data;

  const CaseStudyVisual({required this.data, super.key});

  @override
  Component build(BuildContext context) {
    final featuredScreens = data.showcaseScreens.take(5).toList();
    final centerIndex = featuredScreens.length >= 3 ? featuredScreens.length ~/ 2 : -1;

    return section(classes: 'cs-visual', [
      div(classes: 'cs-visual__inner', [
        // Top 2-Column Header
        div(classes: 'cs-visual__header', [
          div(classes: 'cs-visual__title-col', [
            CaseStudyEyebrow(color: EyebrowColor.white, text: data.eyebrow),
            h2(classes: 'text-h2 cs-visual__heading', [
              Component.text(data.title),
            ]),
          ]),
          p(classes: 'text-body-lg cs-visual__desc', [
            Component.text(data.description),
          ]),
        ]),

        // Bottom 5-Screen Elevated Stage
        if (featuredScreens.isNotEmpty)
          div(classes: 'cs-visual__stage', [
            for (var i = 0; i < featuredScreens.length; i++)
              div(
                classes: i == centerIndex
                    ? 'cs-visual__stage-slot cs-visual__stage-slot--center'
                    : 'cs-visual__stage-slot',
                [
                  img(
                    classes: 'cs-visual-screen-img',
                    src: featuredScreens[i],
                    alt: 'UI Transformation Screen ${i + 1}',
                    attributes: {
                      'loading': 'lazy',
                      'decoding': 'async',
                    },
                  ),
                ],
              ),
          ]),
      ]),
    ]);
  }
}
