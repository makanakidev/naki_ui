// dart test -p chrome test/components/naki_badge_test.dart
@TestOn('browser')
library;

import 'package:jaspr/dom.dart' show StyleRule;
import 'package:jaspr/jaspr.dart' show Component;
import 'package:jaspr_test/client_test.dart';
import 'package:naki_ui/framework.dart' show ThemeMode;
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/src/styles/rules.dart';
import 'package:naki_ui/theme.dart';
import 'package:universal_web/web.dart' as web;

web.HTMLElement get _badge =>
    web.document.querySelector('.naki-badge')! as web.HTMLElement;

String get _bg => web.window.getComputedStyle(_badge).backgroundColor;

const _light = 'rgb(245, 245, 245)';
const _dark = 'rgb(14, 17, 23)';

void _injectRules() {
  final style = web.document.createElement('style')
    ..textContent = Rules.nakiBadgeRules
        .map((StyleRule r) => r.toCss())
        .join('\n');
  web.document.head!.append(style);
}

/// Puts the page in [mode], as a root `NakiThemeProvider` does.
void _setMode(String mode) => web.document.documentElement!.classList
  ..remove('naki-light-mode')
  ..remove('naki-dark-mode')
  ..add('naki-$mode-mode');

void main() {
  setUpAll(_injectRules);
  tearDown(
    () => web.document.documentElement!.classList
      ..remove('naki-light-mode')
      ..remove('naki-dark-mode'),
  );

  void pump(ClientTester tester, Component badge) =>
      tester.pumpComponent(badge);

  group('NakiBadge', () {
    testClient('links to nakiui.dev with real text', (tester) async {
      pump(tester, const NakiBadge.light());

      expect(_badge.tagName, 'A');
      expect(_badge.getAttribute('href'), NakiBadge.link);
      expect(_badge.textContent, 'Built withNaki UI');
      expect(_bg, _light);
    });

    testClient('the dark style has a dark background', (tester) async {
      pump(tester, const NakiBadge.dark());

      expect(_bg, _dark);
    });

    testClient('shows the inlined logo, toned unless two-tone', (
      tester,
    ) async {
      pump(tester, const NakiBadge.dark());
      final logo = _badge.querySelector('img')! as web.HTMLImageElement;
      expect(logo.getAttribute('src'), NakiBadge.logoSrc);
      expect(NakiBadge.logoSrc, startsWith('data:image/png;base64,'));
      expect(logo.getAttribute('alt'), '');
      expect(web.window.getComputedStyle(logo).filter, contains('grayscale'));
    });

    testClient('two-tone keeps the logo colours in dark mode', (
      tester,
    ) async {
      _setMode('dark');
      pump(tester, const NakiBadge(twoTone: true));

      final logo = _badge.querySelector('img')!;
      expect(_bg, _dark);
      expect(web.window.getComputedStyle(logo).filter, 'none');
    });

    testClient('the default badge follows the theme', (tester) async {
      _setMode('dark');
      pump(tester, const NakiBadge());
      expect(_bg, _dark);

      _setMode('light');
      expect(_bg, _light);
    });

    testClient('a nested light provider keeps it light', (tester) async {
      _setMode('dark');
      pump(
        tester,
        NakiThemeProvider(
          mode: ThemeMode.light,
          builder: (_) => const NakiBadge(),
        ),
      );

      expect(_bg, _light);
    });
  });
}
