import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:ramiobaid_portfolio/components/common/app_button.dart';
import 'package:ramiobaid_portfolio/constants/assets.dart';
import 'package:ramiobaid_portfolio/constants/personal_data.dart';

class Header extends StatelessComponent {
  const Header({super.key});

  @override
  Component build(BuildContext context) {
    return header(classes: 'site-header', [
      a(classes: 'logo', href: '/', attributes: {'aria-label': 'Rami Obaid Home'}, [
        img(src: AppAssets.rLogo, alt: 'Rami Obaid logo'),
      ]),
      nav(classes: 'main-nav', [
        a(href: '/', [Component.text('Home')]),
        a(href: '/#about', [Component.text('About me')]),
        a(href: '/#projects', [Component.text('Projects')]),
        a(href: '/#contact', [Component.text('Contact')]),
      ]),
      AppButton(
        label: "Let's Talk ",
        href: PersonalData.whatsappContact,
        variant: ButtonVariant.contact,
        icon: AppAssets.whatsapp,
      ),
      details(classes: 'mobile-menu', [
        summary(
          attributes: {'aria-label': 'Toggle navigation menu'},
          [
            img(classes: 'menu-icon menu-icon--burger', src: AppAssets.optionsIcon, alt: ''),
            img(classes: 'menu-icon menu-icon--close', src: AppAssets.xCircleIcon, alt: ''),
          ],
        ),
        div(
          classes: 'mobile-backdrop',
          attributes: {'onclick': "this.closest('details').removeAttribute('open')"},
          [],
        ),
        nav(
          classes: 'mobile-nav',
          attributes: {
            'onclick': "if (event.target.closest('a')) this.closest('details').removeAttribute('open')"
          },
          [
            a(href: '/', [Component.text('Home')]),
            a(href: '/#about', [Component.text('About me')]),
            a(href: '/#projects', [Component.text('Projects')]),
            a(href: '/#contact', [Component.text('Contact')]),
            AppButton(
              label: "Let's Talk ",
              href: PersonalData.whatsappContact,
              variant: ButtonVariant.contact,
              icon: AppAssets.whatsapp,
            ),
          ],
        ),
      ]),
    ]);
  }
}
