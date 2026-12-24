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

  /// The Naki UI icon the badge shows: a 40px PNG inlined as a data
  /// URI, so it needs no request and passes a strict content security
  /// policy that allows `data:` images.
  static const logoSrc =
      'data:image/png;base64,'
      'iVBORw0KGgoAAAANSUhEUgAAACgAAAAoCAMAAAC7IEhfAAABgFBMVEUbo5oVoJ5Nra'
      'EV6NuP3t4mZFlp4d5f0rEL5OsTsroASf8To2wAu8BWoKIXzI1Q1d8SPEsD1/MDuunC'
      '//+CvMg7vcBmwL8yfYxu3NwHZD1jub9qv8FFf4gAwrsAAP8AtrdQt7EA/f4AGf9NyL'
      'EvuK4NZ1EsmZANlpAtpo0xxrRu58wMSE8LV1FP1ssGNzAzt5EqhosG+/8SdnEpeG0U'
      'Z2sId1MShnEvqaYOiIZw99Vs18xM1bBIqqiQ++5w+O8RpJYzxpcDqfMUqKNR/PkTtq'
      'oJRTUUlHFQ5blW58dMysRptbAAa/oAifQAK/8Gq6gpaWkAePAByMpIhogUWGUZpnYB'
      'lO0sinQy6egLxLUulXgYeoYAO/8Gtfow49ZP5+k39vMI2cxnxrcArKsuyco11dFpqK'
      'uN59olpXat+vRT988hWVmM+No41asAxMMIUzoG2/8HKSgCsa9zxsZKlosq57IJ5/8A'
      '6PpOqZMQhVsAWvsA1dcneIQLyP8JmJQnm6KR1tQc/BBKAAAAgHRSTlPhqez/+v/3/0'
      'VeDP9cov9Y/ywj/P/8sKKG/33//3IJbv0pCf79//3+//7+///+///+Hf/+/f///P3+'
      '/f77/v78/xn+/f////7+//0PEwuU/xJS/f//Fv/+////DBr//v///nf+/v/+//3+//'
      '3/af8b/4j//v8ZMP//Dkz/Gsr/+53KadEAAAUUSURBVHjaTdVlc+M4AAZgB0rb5WOM'
      'FZmZ7cRhpiYNQ5s2pZQZt/jXT0l27k7fPHr8auSRX2F/oxEst9fVu8VPQE1W1v7+3w'
      'i+qyTPQf1X/4dbDD2uVZLq3bY3/PbzEniufAtOxNStfKusq4+ekr/0QcVQXOUcBLAr'
      'f8z/tlW9U5Plle9xK6vJWxDA3w5i+Pwdhp7Aowefj6VjB/PjN6wO1ivvZnmr66DuuT'
      'r4ISru4nWsnARVOxxLp9Mb0Wj4YBy5BF/ak9BgeR3FjQ8OYjE4xJewNvDYG+mJE6NR'
      'Lhwd455FNbm6trLWVj9tRQ+ihcN5dtOuY+efGhtd38bGhlgcR4/DC8fHW9gpeG6XK8'
      '9fvNFjLn9zKPY2qQAGPI2GuDncFYt4+HjMQZc7DlNVcJ5MqgEqlGfz+RDR6yoB7A7D'
      'G7qY9g2HrHvMLUBvAnLhyMuj+hUEiFA+cXIoxtkhgnXK61dokTu8ubnJL2zhXlmWw2'
      'GcCgBQhSFXTuSZ3M4ugoGI8uOVEh+GQzcfPya27u/7DEPhEI9UQVUMufsJ16IhETnF'
      'Ariz94akT+RuPraW76/7HYayqEgkUn0RDxOWzJgM2y/9hRKxJ6//6hrz7cKT5eVcv6'
      'PrlKXpBKQdsSCbzJwp50pb2wjaBt9s7N1jowwBW6ap10jd0gyGTdGiy5j9M6ulj6eQ'
      '0ASB5xv9eDxuI0mSAqkZzQGRoVm2r82d9c37KJxCZzJXEzRHc1JQNgVBODIEgyIyhG'
      '3pWcEkuRA+gTs0SZI6z/M6Tms0Cy0k53heIXoEpR1J5BkVmkJcpEjTmpNIicL9BG1l'
      'RMbgyeZnIzOyHS0rZQU3H8IDE8iYD31Jys7Zvb1SMePQLK4JNb6Z8tmD2kVW6iQWZr'
      'DAmK25C+lCT40Gjb0/WBRaVJpHPO3DnngUIOe8M8gxOUaSJH5Aj+hmo1QqEijUrvED'
      'X6o2eZ95kLkZlBO6lL0wBnEf3eSvS3tXxbiTIfTaiPiMAijLZAoz6MJsVpLQt+mlDP'
      '7oem+vFGZputegqAtSqlmmSYkzGOpkzyRBo1KZ1IDnj2peJMUUTVO1LM930Lf7DkML'
      'Z+RZ1tCYTCrlNAW0jUYJ3xIJ2tEEXjcEUnDYGbz+rZMlNYsg6NSrJhjGkaSXcOji8R'
      'TdUXhe4DUCf49t4xy5b551yBzLOnGbNgxNFyTSC2EeEqNeRzGavGGjxG383pJJs0Uy'
      'J6zlEBNo6UKWZJDk8FFPeVWenl5xdHCvOyxD7rdM2WU9lwzlaJaV09Ep2Yf5wxDspR'
      'RbeVImkCLYnJVo5eQCvARViok7uTj1YKJFEoeh6Bg6+utAiaDNKLusxZxgrYVCsQpA'
      'gLaJOCMzuYeH5RxNFGLRsFFDEiU63UzOPUnIkCsG1K/q4wsDWSYh7+/vy+gkE2IsRu'
      'mKsYiWHmbkwgkruxx8f1tp36LloZuAckJOZAh2B435n/78BWABu5sRC6zLcZwXJNcm'
      'FXYah3kXQtc92R12u7s76LdeukPQR8TyhVgsbNfPy9P2VRc9kCvAAjfsbm5udtNFxQ'
      'PaWIAYFWPpqL+IPaqVadG+W30GVYILhUMFBNMbtnMJ1stYnWA5tDXiEtxOCjSIbPBb'
      'Uq1jMMzFuul0kUY12C4HMeCFiGF19Xl10p7BiUStrqLajMynReblFKyvohsAUz/gkZ'
      'cAuG2vBWduKqd164lQ2CU4X53WP3b++9ISuja+x639K9HyoP7+v5l/ANllZACC6jBI'
      'AAAAAElFTkSuQmCC';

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
        classes: 'naki-badge__logo',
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
