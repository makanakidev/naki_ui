// A Scaffold keeps its body and floating action button clear of the bottom
// bar from the first paint: CSS estimates the bar's offsets before hydration
// and the measured values take over after render. Layout needs a browser:
// dart test -p chrome test/components/scaffold_bottom_offsets_test.dart
@TestOn('browser')
library;

import 'dart:js_interop';

import 'package:jaspr/dom.dart' show StyleRule;
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_test/client_test.dart';
import 'package:naki_ui/framework.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/src/styles/rules.dart';
import 'package:naki_ui/theme.dart';
import 'package:universal_web/web.dart' as web;

import '../theme/theme_tokens.dart';

const _items = [
  BottomNavigationBarItem(icon: MaterialIcons.icon_round_home, label: 'Home'),
  BottomNavigationBarItem(
    icon: MaterialIcons.icon_round_settings,
    label: 'Settings',
  ),
];

Future<void> _settle() =>
    Future<void>.delayed(const Duration(milliseconds: 100));

web.HTMLElement _element(String selector) =>
    web.document.querySelector(selector)! as web.HTMLElement;

String _fabBottom() =>
    web.window.getComputedStyle(_element('.naki-scaffold-fab')).bottom;

String _bodyPadding() =>
    web.window.getComputedStyle(_element('.naki-scaffold-body')).paddingBottom;

/// Server-rendered Scaffold markup, before any client code has run.
web.HTMLElement _serverMarkup({
  required String type,
  bool extendBody = false,
  String? height,
}) {
  final host = web.document.createElement('div') as web.HTMLElement;
  final style = height == null
      ? ''
      : ' style="--naki-bottom-navbar-height: $height"';
  final body = extendBody
      ? 'naki-scaffold-body extended-body'
      : 'naki-scaffold-body';

  host.innerHTML =
      '<naki-scaffold class="naki-scaffold"$style>'
              '<main class="$body"></main>'
              '<span class="naki-scaffold-fab"><button>+</button></span>'
              '<span class="naki-navbar-wrapper">'
              '<naki-bottombar class="naki-bottombar $type"></naki-bottombar>'
              '</span>'
              '</naki-scaffold>'
          .toJS;

  web.document.body!.append(host);
  return host;
}

void main() {
  final styles = web.document.createElement('style');

  setUpAll(() {
    final variables = lightTokens().variables.entries
        .map((entry) => '${entry.key}: ${entry.value};')
        .join(' ');

    styles.textContent = [
      ':root { $variables }',
      ...[
        ...Rules.nakiFoundationRules,
        Rules.nakiScaffoldRules,
        Rules.nakiBottomNavBarRules,
      ].map((StyleRule rule) => rule.toCss()),
    ].join('\n');

    web.document.head!.append(styles);
  });

  tearDownAll(() => styles.remove());

  // The Scaffold writes the measured offsets on the document body.
  tearDown(() {
    web.document.body!.style
      ..removeProperty('--naki-bottom-navbar-offset')
      ..removeProperty('--naki-appbar-offset');
  });

  group('before hydration', () {
    test('a floating bar over an extended body lifts both', () {
      final host = _serverMarkup(type: 'navbar__floating', extendBody: true);

      // 20px gap + 64px bar, plus the FAB's own 20px
      expect(_fabBottom(), '104px');
      expect(_bodyPadding(), '84px');

      host.remove();
    });

    test('a floating bar leaves a body that does not extend alone', () {
      final host = _serverMarkup(type: 'navbar__frosted-glass');

      expect(_fabBottom(), '104px');
      expect(_bodyPadding(), '0px');

      host.remove();
    });

    test('a fixed bar lifts only the floating action button', () {
      final host = _serverMarkup(type: 'navbar__fixed', extendBody: true);

      expect(_fabBottom(), '84px');
      expect(_bodyPadding(), '0px');

      host.remove();
    });

    test('a custom bar height on the scaffold is used', () {
      final host = _serverMarkup(
        type: 'navbar__floating',
        extendBody: true,
        height: '80px',
      );

      expect(_fabBottom(), '120px');
      expect(_bodyPadding(), '100px');

      host.remove();
    });
  });

  group('after render', () {
    Component scaffold({
      required BottomNavigationBarType type,
      bool extendBody = true,
      Dim? height,
    }) => NakiThemeProvider(
      builder: (_) => Scaffold(
        extendBody: extendBody,
        body: const NakiText('Body'),
        floatingActionButton: const NakiText('+'),
        bottomNavigationBar: BottomNavigationBar(
          type: type,
          height: height,
          items: _items,
        ),
      ),
    );

    testClient('measured offsets match the estimates', (tester) async {
      tester.pumpComponent(scaffold(type: BottomNavigationBarType.floating));
      await _settle();

      final body = _element('.naki-scaffold-body');

      expect(
        web.document.body!.style.getPropertyValue(
          '--naki-bottom-navbar-offset',
        ),
        '84px',
      );
      expect(body.style.getPropertyValue('--naki-bottom-navbar-inset'), '84px');
      expect(_fabBottom(), '104px');
      expect(_bodyPadding(), '84px');
    });

    testClient('a fixed bar writes a zero inset over the estimate', (
      tester,
    ) async {
      tester.pumpComponent(scaffold(type: BottomNavigationBarType.fixed));
      await _settle();

      final body = _element('.naki-scaffold-body');

      expect(body.style.getPropertyValue('--naki-bottom-navbar-inset'), '0px');
      expect(_bodyPadding(), '0px');
    });

    testClient('a custom bar height is lifted onto the scaffold', (
      tester,
    ) async {
      tester.pumpComponent(
        scaffold(
          type: BottomNavigationBarType.floating,
          height: const Dim.px(80),
        ),
      );
      await _settle();

      expect(
        _element('naki-scaffold').style.getPropertyValue(
          '--naki-bottom-navbar-height',
        ),
        '80px',
      );
      expect(_fabBottom(), '120px');
    });
  });
}
