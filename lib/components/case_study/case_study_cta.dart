import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:ramiobaid_portfolio/components/common/app_button.dart';
import 'package:ramiobaid_portfolio/components/case_study/case_study_eyebrow.dart';
import 'package:ramiobaid_portfolio/components/common/section_eyebrow.dart';
import 'package:ramiobaid_portfolio/constants/assets.dart';
import 'package:ramiobaid_portfolio/models/case_study.dart';

class CaseStudyCta extends StatelessComponent {
  final CaseStudyCtaData data;

  const CaseStudyCta({required this.data, super.key});

  @override
  Component build(BuildContext context) {
    return section(classes: 'cs-cta', [
      div(classes: 'cs-cta__inner', [
        if (data.eyebrow != null) CaseStudyEyebrow(color: EyebrowColor.white, text: data.eyebrow!),
        h2(classes: 'text-x-large-title cs-cta__heading', [
          Component.text(data.title),
        ]),
        div(classes: 'cs-cta__bottom', [
          p(classes: 'cs-cta__subtitle', [
            Component.text(data.subtitle),
          ]),
          div(classes: 'cs-cta__actions', [
            AppButton(
              label: 'Back to projects',
              href: '/#projects',
              variant: ButtonVariant.secondary,
              icon: AppAssets.arrowBack,
              iconLeading: true,
            ),
            if (data.googlePlayUrl != null)
              AppButton(
                label: 'Google Play',
                href: data.googlePlayUrl!,
                variant: ButtonVariant.contact,
                icon: AppAssets.googlePlay,
                iconLeading: true,
              ),
          ]),
        ]),
      ]),
    ]);
  }
}
