@TestOn('browser')
library;

import 'package:jaspr/dom.dart' show Styles, div;
import 'package:jaspr_test/client_test.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:universal_web/js_interop.dart';
import 'package:universal_web/web.dart' as web;

Future<void> wait([int ms = 150]) =>
    Future<void>.delayed(Duration(milliseconds: ms));

web.Element card(String name) =>
    web.document.querySelector('.$name:not(style)')!;

void main() {
  // the test runner hides its frame, and nothing in a hidden frame is
  // ever reported as intersecting the viewport
  setUpAll(() {
    (web.window.frameElement as web.HTMLElement?)?.style.visibility = 'visible';
  });

  tearDown(() => web.window.scrollTo(0.toJS, 0));

  testClient('a child in view at hydration shows without an entrance', (
    tester,
  ) async {
    tester.pumpComponent(
      const Reveal(child: NakiText('near', classes: 'near')),
    );
    await wait();

    expect(card('near').hasAttribute('data-reveal'), isFalse);
    expect(web.window.getComputedStyle(card('near')).opacity, '1');
  });

  testClient('a child below the fold waits, then plays and settles', (
    tester,
  ) async {
    var revealed = 0;

    tester.pumpComponent(
      div([
        const div(styles: Styles(raw: {'height': '3000px'}), []),
        Reveal(
          duration: const Duration(milliseconds: 100),
          onReveal: () => revealed++,
          child: const NakiText('far', classes: 'far'),
        ),
      ]),
    );
    await wait();

    expect(card('far').getAttribute('data-reveal'), 'waiting');
    expect(web.window.getComputedStyle(card('far')).opacity, '0');

    card('far').scrollIntoView();
    await wait(50);

    expect(card('far').getAttribute('data-reveal'), 'playing');
    expect(revealed, 1);

    await wait(200);

    expect(card('far').hasAttribute('data-reveal'), isFalse);
    expect(web.window.getComputedStyle(card('far')).opacity, '1');
  });

  testClient('once: false waits again after leaving the viewport', (
    tester,
  ) async {
    tester.pumpComponent(
      const div([
        div(styles: Styles(raw: {'height': '3000px'}), []),
        Reveal(
          once: false,
          duration: Duration(milliseconds: 50),
          child: NakiText('far', classes: 'far'),
        ),
        div(styles: Styles(raw: {'height': '3000px'}), []),
      ]),
    );
    await wait();

    expect(card('far').getAttribute('data-reveal'), 'waiting');

    card('far').scrollIntoView();
    await wait(200);
    expect(card('far').hasAttribute('data-reveal'), isFalse);

    // just past the edge, where waiting would move it back into view,
    // it stays in place rather than flickering
    await wait(300);
    expect(card('far').hasAttribute('data-reveal'), isFalse);

    web.window.scrollTo(0.toJS, 0);
    await wait();
    expect(card('far').getAttribute('data-reveal'), 'waiting');
  });

  group('threshold', () {
    testClient('a tall child waits until it fills enough of the screen', (
      tester,
    ) async {
      tester.pumpComponent(
        const div([
          div(styles: Styles(raw: {'height': '3000px'}), []),
          Reveal(
            threshold: 0.5,
            duration: Duration(milliseconds: 50),
            child: div(
              classes: 'tall',
              styles: Styles(raw: {'height': '5000px'}),
              [],
            ),
          ),
        ]),
      );
      await wait();
      expect(card('tall').getAttribute('data-reveal'), 'waiting');

      // its top edge only, well short of half the screen
      web.window.scrollTo(0.toJS, 3000 - web.window.innerHeight + 20);
      await wait();
      expect(card('tall').getAttribute('data-reveal'), 'waiting');

      // larger than the screen, so filling it counts as all of it
      card('tall').scrollIntoView();
      await wait(200);
      expect(card('tall').hasAttribute('data-reveal'), isFalse);
    });

    testClient('a child partly in view at hydration shows at once', (
      tester,
    ) async {
      tester.pumpComponent(
        const div([
          div(styles: Styles(raw: {'height': '300px'}), []),
          Reveal(
            threshold: 0.9,
            child: div(
              classes: 'part',
              styles: Styles(raw: {'height': '2000px'}),
              [],
            ),
          ),
        ]),
      );
      await wait();

      expect(card('part').hasAttribute('data-reveal'), isFalse);
      expect(web.window.getComputedStyle(card('part')).opacity, '1');
    });
  });

  testClient("the child's own classes and styles stay", (tester) async {
    tester.pumpComponent(
      const Reveal(
        classes: 'extra',
        child: div(
          classes: 'own',
          styles: Styles(raw: {'padding-top': '3px'}),
          [],
        ),
      ),
    );
    await wait();

    final element = card('own');
    expect(element.classList.contains('extra'), isTrue);
    expect(element.classList.contains('naki-reveal'), isTrue);
    expect((element as web.HTMLElement).style.paddingTop, '3px');
  });

  group('semanticLabel', () {
    String? name(String selector) =>
        web.document.querySelector(selector)!.getAttribute('aria-label');

    testClient('names a selection control without a visible label', (
      tester,
    ) async {
      tester.pumpComponent(
        div([
          Switch(
            isActive: false,
            semanticLabel: 'Dark mode',
            onChange: (_) {},
            classes: 'switch',
          ),
          Checkbox(
            semanticLabel: 'Accept',
            onChange: (_) {},
            classes: 'checkbox',
          ),
        ]),
      );
      await wait(50);

      expect(name('.switch [aria-label], .switch[aria-label]'), 'Dark mode');
      expect(name('.checkbox [aria-label], .checkbox[aria-label]'), 'Accept');
    });

    testClient('wins over a visible label', (tester) async {
      tester.pumpComponent(
        Switch(
          isActive: false,
          label: 'Mode',
          semanticLabel: 'Dark mode',
          onChange: (_) {},
          classes: 'switch',
        ),
      );
      await wait(50);

      expect(name('.switch [aria-label], .switch[aria-label]'), 'Dark mode');
    });
  });
}
