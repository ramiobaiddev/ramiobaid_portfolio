import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:ramiobaid_portfolio/components/case_study/case_study_eyebrow.dart';
import 'package:ramiobaid_portfolio/components/common/section_eyebrow.dart';
import 'package:ramiobaid_portfolio/models/case_study.dart';

class CaseStudyVision extends StatelessComponent {
  final CaseStudyVisionData data;

  const CaseStudyVision({required this.data, super.key});

  @override
  Component build(BuildContext context) {
    return section(classes: 'cs-vision', [
      div(classes: 'cs-vision__inner', [
        div(classes: 'cs-vision__header', [
          div(classes: 'cs-vision__title-col', [
            CaseStudyEyebrow(color: EyebrowColor.blue, text: data.eyebrow),
            h2(classes: 'text-h1 cs-vision__heading', [
              Component.text(data.title),
            ]),
          ]),
          p(classes: 'text-body-lg cs-vision__desc', [
            Component.text(data.description),
          ]),
        ]),
        if (data.pillars.isNotEmpty)
          div(
            classes: data.pillars.length >= 4
                ? 'cs-vision__bento cs-vision__bento--3col'
                : 'cs-vision__bento',
            [
            for (var i = 0; i < data.pillars.length; i++)
              article(
                classes: i == 0
                    ? 'cs-pillar-tile cs-pillar-tile--lead'
                    : 'cs-pillar-tile',
                [
                  if (i == 0) div(classes: 'cs-pillar-tile__accent', []),
                  div(classes: 'cs-pillar-tile__head', [
                    div(classes: 'cs-pillar-tile__meta', [
                      span(classes: 'cs-pillar-tile__index', [
                        Component.text('0${i + 1}'),
                      ]),
                      if (data.pillars[i].badge.isNotEmpty)
                        span(classes: 'cs-pillar-tile__badge', [
                          Component.text(data.pillars[i].badge),
                        ]),
                    ]),
                    h3(classes: 'cs-pillar-title', [
                      Component.text(data.pillars[i].title),
                    ]),
                  ]),
                  p(classes: 'cs-pillar-desc', [
                    Component.text(data.pillars[i].description),
                  ]),
                ],
              ),
          ]),
      ]),
    ]);
  }
}
