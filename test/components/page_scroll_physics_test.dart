@TestOn('browser')
library;

import 'package:jaspr/dom.dart' show Styles, div;
import 'package:jaspr/jaspr.dart' show Component;
import 'package:jaspr_test/client_test.dart';
import 'package:naki_ui/framework.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:universal_web/web.dart' as web;

Future<void> wait(int ms) => Future<void>.delayed(Duration(milliseconds: ms));

Component page(String label, {Component? child}) => div(
  styles: const Styles(raw: {'height': '300px'}),
  [NakiText(label), ?child],
);

/// A vertical page view, 300px tall, that records its page changes.
Component pages(List<int> changes, {List<Component>? children}) => div(
  styles: const Styles(raw: {'height': '300px', 'display': 'flex'}),
  [
    PageView(
      direction: ScrollDirection.vertical,
      physics: const PageScrollPhysics(),
      onPageChanged: changes.add,
      children: children ?? [page('one'), page('two'), page('three')],
    ),
  ],
);

web.HTMLElement get view =>
    web.document.querySelector('.naki-pageview')! as web.HTMLElement;

/// Sends one wheel event to [target], and says whether it went through
/// (`true`) or was taken (`false`).
bool wheel(web.EventTarget target, num deltaY) => target.dispatchEvent(
  web.WheelEvent(
    'wheel',
    web.WheelEventInit(
      deltaY: deltaY.toDouble(),
      bubbles: true,
      cancelable: true,
    ),
  ),
);

/// A trackpad flick: a burst that fades out over about a second.
Future<void> flick(web.EventTarget target, {int direction = 1}) async {
  for (var size = 90.0; size > 1; size *= .86) {
    wheel(target, size * direction);
    await wait(16);
  }
}

void main() {
  group('PageScrollPhysics', () {
    testClient('a flick turns one page, however long its momentum', (
      tester,
    ) async {
      final changes = <int>[];
      tester.pumpComponent(pages(changes));
      await wait(100);

      await flick(view);
      await wait(400);

      expect(changes.last, 1);
      expect(view.scrollTop, closeTo(300, 1));
    });

    testClient('a flick after a pause turns the next page', (tester) async {
      final changes = <int>[];
      tester.pumpComponent(pages(changes));
      await wait(100);

      await flick(view);
      await wait(400);
      await flick(view);
      await wait(400);

      expect(changes.last, 2);

      await flick(view, direction: -1);
      await wait(400);

      expect(changes.last, 1);
    });

    testClient('past the last page, the page around scrolls', (tester) async {
      final changes = <int>[];
      tester.pumpComponent(pages(changes, children: [page('only')]));
      await wait(100);

      // the event goes through to the browser's own scrolling
      expect(wheel(view, 100), isTrue);
      expect(changes, isEmpty);
    });

    testClient('a list inside a page scrolls first', (tester) async {
      final changes = <int>[];
      tester.pumpComponent(
        pages(
          changes,
          children: [
            page(
              'one',
              child: const div(
                classes: 'inner',
                styles: Styles(raw: {'height': '100px', 'overflow-y': 'auto'}),
                [
                  div(styles: Styles(raw: {'height': '400px'}), []),
                ],
              ),
            ),
            page('two'),
          ],
        ),
      );
      await wait(100);

      final inner = web.document.querySelector('.inner')!;

      // the list still has room, so the browser scrolls it
      expect(wheel(inner, 100), isTrue);

      // at its end, the next gesture turns the page
      inner.scrollTop = 300;
      await wait(200);
      await flick(inner);
      await wait(400);

      expect(changes.last, 1);
    });

    testClient('a PageView without it leaves the wheel alone', (tester) async {
      tester.pumpComponent(
        div(
          styles: const Styles(raw: {'height': '300px', 'display': 'flex'}),
          [
            PageView(
              direction: ScrollDirection.vertical,
              children: [page('one'), page('two')],
            ),
          ],
        ),
      );
      await wait(100);

      expect(wheel(view, 100), isTrue);
    });
  });
}
