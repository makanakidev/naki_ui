@TestOn('browser')
library;

import 'package:jaspr/dom.dart' show StyleRule, Styles, div;
import 'package:jaspr/jaspr.dart' show Component;
import 'package:jaspr_test/client_test.dart';
import 'package:naki_ui/framework.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/src/styles/rules.dart';
import 'package:naki_ui/theme.dart';
import 'package:universal_web/web.dart' as web;

Future<void> settle() =>
    Future<void>.delayed(const Duration(milliseconds: 150));

/// Adds [rules] to the page for one test.
void inject(List<StyleRule> rules) {
  final style = web.document.createElement('style')
    ..textContent = rules.map((rule) => rule.toCss()).join('\n');
  web.document.head!.appendChild(style);
  addTearDown(() => style.remove());
}

String display(String selector) =>
    web.window.getComputedStyle(web.document.querySelector(selector)!).display;

Component box(double width, Component child) =>
    div(styles: Styles(raw: {'width': '${width}px'}), [child]);

void main() {
  group('BreakPointSource.parent', () {
    testClient('a layout answers to its parent, not the viewport', (
      tester,
    ) async {
      // no rules injected: the layout scopes its own

      tester.pumpComponent(
        box(
          300,
          const ResponsiveLayout(
            source: BreakPointSource.parent,
            mobile: NakiText('narrow'),
            desktop: NakiText('wide'),
          ),
        ),
      );
      await settle();

      expect(display('.naki-br-xs-area'), 'contents');
      expect(display('.naki-br-xl-area'), 'none');
    });

    testClient('a wrapper answers to its parent', (tester) async {
      const narrowOnly = BreakPointWrapper(
        minWidth: 400,
        source: BreakPointSource.parent,
        child: NakiText('shown when wide'),
      );

      tester.pumpComponent(div([box(300, narrowOnly), box(600, narrowOnly)]));
      await settle();

      final wrappers = web.document.querySelectorAll('.naki-br-amn400');
      expect(wrappers.length, 2);
      expect(
        web.window.getComputedStyle(wrappers.item(0)! as web.Element).display,
        'none',
      );
      expect(
        web.window.getComputedStyle(wrappers.item(1)! as web.Element).display,
        'contents',
      );
    });
  });

  group('ResponsiveLayout', () {
    testClient('scopes its viewport rules', (tester) async {
      tester.pumpComponent(
        const ResponsiveLayout(
          mobile: NakiText('phone'),
          desktop: NakiText('desktop'),
        ),
      );
      await settle();

      // the test browser is wider than a phone
      expect(display('.naki-br-xs'), 'none');
    });
  });

  group('Scaffold', () {
    testClient('height fills the box it is given', (tester) async {
      inject([Rules.nakiScaffoldRules]);

      tester.pumpComponent(
        const div(styles: Styles(raw: {'height': '240px'}), [
          Scaffold(
            height: Dim.percent(100),
            body: NakiText('body'),
          ),
        ]),
      );
      await settle();

      final scaffold =
          web.document.querySelector('.naki-scaffold')! as web.HTMLElement;
      expect(scaffold.offsetHeight, 240);
    });
  });

  group('page rules', () {
    testClient('the page scrolls unless a Scaffold is on it', (tester) async {
      inject(Rules.nakiFoundationRules);

      tester.pumpComponent(const NakiText('no scaffold'));
      await settle();
      expect(
        web.window.getComputedStyle(web.document.body!).overflow,
        isNot('hidden'),
      );
    });

    testClient('a Scaffold keeps the page still', (tester) async {
      inject([...Rules.nakiFoundationRules, Rules.nakiScaffoldRules]);

      tester.pumpComponent(const Scaffold(body: NakiText('body')));
      await settle();
      expect(
        web.window.getComputedStyle(web.document.body!).overflow,
        'hidden',
      );
    });

    testClient('a Scaffold in a box leaves the page free', (tester) async {
      inject([...Rules.nakiFoundationRules, Rules.nakiScaffoldRules]);

      tester.pumpComponent(
        const Scaffold(height: Dim.percent(100), body: NakiText('body')),
      );
      await settle();
      expect(
        web.window.getComputedStyle(web.document.body!).overflow,
        isNot('hidden'),
      );
    });
  });
}
