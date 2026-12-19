part of 'index.dart';

/// {@template NakiBadge}
/// A "Built with Naki UI" badge for an application's footer. It renders
/// the same on the server and in the browser.
///
/// Choose a style with a constructor:
/// - `NakiBadge()`: follows the active theme, light or dark.
/// - `NakiBadge.light()`: light background with the full-colour logo and
///   dark text.
/// - `NakiBadge.dark()`: dark background with a light mark and text.
/// - `NakiBadge.lightTwoTone()`: light background with the full-colour logo.
/// - `NakiBadge.darkTwoTone()`: dark background with the full-colour logo.
///
/// ### Example
/// ```dart
/// footer([
///   const NakiText('© 2026 My App'),
///   const NakiBadge(),
/// ])
/// ```
/// {@endtemplate}
class NakiBadge extends StatelessComponent {
  /// {@macro NakiBadge}
  ///
  /// Follows the active theme: light colours in light mode and dark ones
  /// in dark mode, before hydration too. The logo is in full colour in
  /// light mode; set [twoTone] for the full-colour logo in dark mode too.
  const NakiBadge({
    super.key,
    this.twoTone = false,
  }) : _shade = 'auto';

  /// A badge with a light background, the full-colour logo and dark text.
  const NakiBadge.light({
    super.key,
  }) : twoTone = false,
       _shade = 'light';

  /// A badge with a dark background and a light mark and text.
  const NakiBadge.dark({
    super.key,
  }) : twoTone = false,
       _shade = 'dark';

  /// A two-tone badge with a light background, the full-colour logo and
  /// dark text.
  const NakiBadge.lightTwoTone({
    super.key,
  }) : twoTone = true,
       _shade = 'light';

  /// A two-tone badge with a dark background, the full-colour logo and
  /// light text.
  const NakiBadge.darkTwoTone({
    super.key,
  }) : twoTone = true,
       _shade = 'dark';

  /// Where the badge links to by default: the Naki UI website.
  static const link = 'https://nakiui.dev';

  /// The hosted Naki UI icon the badge shows by default.
  static const logoSrc = 'https://demo.nakiui.dev/assets/favicon.png';

  /// Whether the logo keeps its own colours instead of the text colour.
  final bool twoTone;

  final String _shade;

  @override
  Component build(BuildContext context) {
    final effectiveClasses = joinClasses([
      'naki-badge',
      if (_shade != 'light') 'naki-badge--$_shade',
      if (twoTone) 'naki-badge--two-tone',
    ]);

    final children = [
      const Image(
        logoSrc,
        alt: '',
        lazyLoad: true,
        classes: 'naki-badge__logo',
        cache: true,
        attributes: {'decoding': 'async'},
      ),
      const span(classes: 'naki-badge__text', [
        span(classes: 'naki-badge__label', [.text('Built with')]),
        span(classes: 'naki-badge__name', [.text('Naki UI')]),
      ]),
    ];

    return StyleScope(
      id: 'naki.badge',
      rules: BasicsStyles.badge,
      child: a(
        href: link,
        classes: effectiveClasses,
        target: Target.blank,
        attributes: const {
          'rel': 'noopener',
          'aria-label': 'Built with Naki UI',
        },
        children,
      ),
    );
  }
}
