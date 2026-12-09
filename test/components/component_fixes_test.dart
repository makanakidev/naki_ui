// dart test -p chrome test/components/component_fixes_test.dart
@TestOn('browser')
library;

import 'package:jaspr/dom.dart' show StyleRule, Styles, div;
import 'package:jaspr_test/client_test.dart';
import 'package:naki_ui/framework.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/src/styles/rules.dart';
import 'package:naki_ui/theme.dart';
import 'package:universal_web/web.dart' as web;

Future<void> _settle([int ms = 400]) =>
    Future<void>.delayed(Duration(milliseconds: ms));

web.HTMLElement _q(String selector) =>
    web.document.querySelector(selector)! as web.HTMLElement;

web.DOMRect _rect(String selector) => _q(selector).getBoundingClientRect();

web.CSSStyleDeclaration _style(String selector) =>
    web.window.getComputedStyle(_q(selector));

void main() {
  setUpAll(() {
    final style = web.document.createElement('style')
      ..textContent = [
        Rules.nakiButtonRules,
        ...Rules.nakiExpansionPanelRules,
        Rules.nakiBottomNavBarRules,
        ...Rules.nakiPopoverRules,
        ...Rules.nakiTooltipRules,
        ...Rules.nakiTableRules,
      ].map((StyleRule r) => r.toCss()).join('\n');
    web.document.head!.append(style);
  });

  group('ExpansionPanelList', () {
    testClient('shows the body of the expanded panel only', (tester) async {
      tester.pumpComponent(
        const ExpansionPanelList(
          children: [
            ExpansionPanel(
              header: NakiText('Open'),
              body: NakiText('Open body'),
              isExpanded: true,
            ),
            ExpansionPanel(header: NakiText('Shut'), body: NakiText('Body')),
          ],
        ),
      );
      await _settle();

      final bodies = web.document.querySelectorAll(
        '.naki-expansion-panel__body-wrapper',
      );
      double height(int i) =>
          (bodies.item(i)! as web.HTMLElement).getBoundingClientRect().height;

      expect(height(0), greaterThan(0));
      expect(height(1), 0);
    });
  });

  group('BottomNavigationBar', () {
    testClient('anchors its background to itself outside a Scaffold', (
      tester,
    ) async {
      tester.pumpComponent(
        div(
          classes: 'host',
          styles: const Styles(raw: {'position': 'relative'}),
          [
            const NakiText('Above the bar'),
            BottomNavigationBar(
              items: const [
                BottomNavigationBarItem(
                  icon: MaterialIcons.icon_round_home,
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: MaterialIcons.icon_round_search,
                  label: 'Search',
                ),
              ],
              onTap: (_) {},
            ),
          ],
        ),
      );
      await _settle(80);

      expect(_style('.naki-bottombar').position, 'relative');
      // the text above the bar is not covered by its background layer
      final text = _rect('.host > .naki-text');
      final hit = web.document.elementFromPoint(text.left + 2, text.top + 2);
      expect(_q('.host > .naki-text').contains(hit), isTrue);
    });
  });

  group('Popover', () {
    testClient('opens centred on its child in a stretching Column', (
      tester,
    ) async {
      tester.pumpComponent(
        Container(
          width: const Dim.px(600),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Popover(
                visible: true,
                position: PopoverPosition.bottom,
                content: const NakiText('Profile'),
                child: Button.text('Show profile', onTap: () {}),
              ),
            ],
          ),
        ),
      );
      await _settle();

      final wrapper = _rect('.naki-popover');
      final trigger = _rect('.naki-popover-trigger');
      final content = _rect('.naki-popover-content');

      expect(wrapper.width, lessThan(600));
      expect(
        (content.left + content.width / 2) - (trigger.left + trigger.width / 2),
        closeTo(0, 1),
      );
    });

    testClient('Tooltip wraps its child just as tightly', (tester) async {
      tester.pumpComponent(
        Container(
          width: const Dim.px(600),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Tooltip(
                text: 'Tip',
                child: Button.text('Hover me', onTap: () {}),
              ),
            ],
          ),
        ),
      );
      await _settle(80);

      expect(_rect('.naki-tooltip').width, lessThan(600));
    });
  });

  group('Table', () {
    testClient('clips to its own corners inside a rounder parent', (
      tester,
    ) async {
      tester.pumpComponent(
        Card.outlined(
          borderRadius: BorderRadiusData.all(const Dim.px(24)),
          child: Table(
            border: TableBorder.all(
              borderRadius: BorderRadiusData.all(const Dim.px(8)),
            ),
            headers: const [NakiText('A')],
            rows: const [
              TableRow(children: [NakiText('1')]),
            ],
          ),
        ),
      );
      await _settle(80);

      expect(_style('naki-table').borderTopLeftRadius, '8px');
    });
  });

  group('Button', () {
    testClient('a labelled button gets Material 3 small-button room', (
      tester,
    ) async {
      tester.pumpComponent(Button.text('Save', onTap: () {}));
      await _settle(80);

      final style = _style('.naki-button');
      expect(style.paddingLeft, '16px');
      expect(_rect('.naki-button').height, 40);
    });

    testClient('keeps a padding and a height it is given', (tester) async {
      tester.pumpComponent(
        Button.text(
          'Save',
          height: const Dim.px(32),
          padding: const EdgeInsets.symmetric(horizontal: Dim.px(8)),
          onTap: () {},
        ),
      );
      await _settle(80);

      expect(_style('.naki-button').paddingLeft, '8px');
      expect(_rect('.naki-button').height, 32);
    });

    testClient('an icon button keeps the tight base padding', (tester) async {
      tester.pumpComponent(
        Button.icon(
          MaterialIcons.icon_round_add,
          semanticLabel: 'Add',
          onTap: () {},
        ),
      );
      await _settle(80);

      expect(_style('.naki-button').paddingLeft, '8px');
    });
  });
}
