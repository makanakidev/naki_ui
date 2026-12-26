@TestOn('browser')
library;

import 'package:jaspr/dom.dart' show StyleRule, Styles, css, div;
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

  group('breakpoint styles', () {
    String padding(String selector) => web.window
        .getComputedStyle(web.document.querySelector(selector)!)
        .paddingTop;

    testClient("ResponsiveLayout scopes each breakpoint's rules to its child", (
      tester,
    ) async {
      tester.pumpComponent(
        box(
          300,
          ResponsiveLayout(
            source: BreakPointSource.parent,
            mobile: const NakiText('narrow'),
            mobileStyles: [
              css('.naki-text').styles(raw: {'padding-top': '8px'}),
            ],
            desktop: const NakiText('wide'),
            desktopStyles: [
              css('.naki-text').styles(raw: {'padding-top': '32px'}),
            ],
          ),
        ),
      );
      await settle();

      // only the breakpoint that matches applies its rules
      expect(padding('.naki-br-xs-area > .naki-text'), '8px');
      expect(padding('.naki-br-xl-area > .naki-text'), '0px');
      expect(padding('.naki-br-xs-area'), '0px');
    });

    testClient('BreakPointWrapper scopes its rules to its child', (
      tester,
    ) async {
      tester.pumpComponent(
        box(
          600,
          BreakPointWrapper(
            minWidth: 400,
            source: BreakPointSource.parent,
            styles: [
              css('.naki-text').styles(raw: {'padding-top': '12px'}),
            ],
            child: const NakiText('wide'),
          ),
        ),
      );
      await settle();

      expect(display('.naki-br-amn400'), 'contents');
      expect(padding('.naki-br-amn400 > .naki-text'), '12px');
    });

    testClient('wrappers with the same bounds keep their own rules', (
      tester,
    ) async {
      tester.pumpComponent(
        div([
          BreakPointWrapper(
            minWidth: 1,
            styles: [
              css('.naki-text').styles(raw: {'padding-top': '4px'}),
            ],
            child: const NakiText('one', classes: 'one'),
          ),
          BreakPointWrapper(
            minWidth: 1,
            styles: [
              css('.naki-text').styles(raw: {'padding-top': '6px'}),
            ],
            child: const NakiText('two', classes: 'two'),
          ),
          const BreakPointWrapper(
            minWidth: 1,
            child: NakiText('three', classes: 'three'),
          ),
        ]),
      );
      await settle();

      expect(padding('.one'), '4px');
      expect(padding('.two'), '6px');
      expect(padding('.three'), '0px');
    });

    testClient('an important rule beats the child\'s inline style', (
      tester,
    ) async {
      tester.pumpComponent(
        BreakPointWrapper(
          minWidth: 1,
          styles: [
            css('.box').styles(raw: {'padding-top': '9px !important'}),
          ],
          child: const div(
            classes: 'box',
            styles: Styles(raw: {'padding-top': '2px'}),
            [],
          ),
        ),
      );
      await settle();

      expect(padding('.box'), '9px');
    });
  });

  group('BreakPointWrapper heights', () {
    testClient('the viewport height shows or hides the child', (
      tester,
    ) async {
      final height = web.window.innerHeight;

      tester.pumpComponent(
        div([
          BreakPointWrapper(
            maxHeight: height + 100.0,
            child: const NakiText('short', classes: 'short'),
          ),
          BreakPointWrapper(
            minHeight: height + 100.0,
            child: const NakiText('tall', classes: 'tall'),
          ),
        ]),
      );
      await settle();

      expect(web.document.querySelector('.short')!.getClientRects().length, 1);
      expect(web.document.querySelector('.tall')!.getClientRects().length, 0);
    });

    testClient("a parent's height shows or hides the child", (tester) async {
      tester.pumpComponent(
        const div(
          styles: Styles(raw: {'height': '300px'}),
          [
            BreakPointWrapper(
              source: BreakPointSource.parent,
              maxHeight: 400,
              child: NakiText('short', classes: 'short'),
            ),
          ],
        ),
      );
      await settle();

      expect(web.document.querySelector('.short')!.getClientRects().length, 1);
    });

    testClient("a parent's height can hide the child", (tester) async {
      tester.pumpComponent(
        const div(
          styles: Styles(raw: {'height': '300px'}),
          [
            BreakPointWrapper(
              source: BreakPointSource.parent,
              minHeight: 400,
              child: NakiText('tall', classes: 'tall'),
            ),
          ],
        ),
      );
      await settle();

      expect(web.document.querySelector('.tall')!.getClientRects().length, 0);
    });
  });
}
