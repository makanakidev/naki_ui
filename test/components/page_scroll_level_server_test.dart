@TestOn('vm')
library;

import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';
import 'package:jaspr_test/server_test.dart';
import 'package:naki_ui/framework.dart' hide Document;
import 'package:naki_ui/naki_ui.dart';

void main() {
  /// The page [home] renders into, inside an app.
  Future<DocumentResponse> render(ServerTester tester, Component home) {
    tester.pumpComponent(Document(body: NakiApp(home: home)));
    return tester.request('/');
  }

  /// The server's style sheet in [response].
  String stylesOf(DocumentResponse response) =>
      response.document!.querySelector('#naki-styles')!.text;

  group('NakiApp head', () {
    testServer('writes the scroll lock inline and defers the page wheel', (
      tester,
    ) async {
      final response = await render(tester, const div([]));
      final scripts = response.document!.querySelectorAll('head script');

      expect(
        scripts.any((script) => script.text.contains('__nakiScrollLock')),
        isTrue,
      );
      expect(
        scripts.any(
          (script) =>
              (script.attributes['src'] ?? '').endsWith('page_wheel.min.js') &&
              script.attributes.containsKey('defer'),
        ),
        isTrue,
      );
    });

    testServer('keys its head before the client starts', (tester) async {
      final response = await render(tester, const div([]));
      final keys = response.document!
          .querySelectorAll('head script')
          .where((script) => script.text.contains('readystatechange'));

      expect(keys, hasLength(1));
      expect(keys.single.text, contains('n.id='));
    });
  });

  group('PageScrollPhysics.level', () {
    testServer('global leaves scrolling and snapping to the document', (
      tester,
    ) async {
      final response = await render(
        tester,
        const PageView(
          direction: ScrollDirection.vertical,
          physics: PageScrollPhysics(level: PageScrollLevel.global),
          children: [div([]), div([])],
        ),
      );
      final view = response.document!.querySelector('.naki-pageview')!;
      final style = view.attributes['style'] ?? '';

      expect(view.attributes['data-level'], 'global');
      expect(style, isNot(contains('scroll-snap')));
      expect(style, isNot(contains('overflow')));
      expect(
        stylesOf(response),
        contains(':root:has(.naki-pageview[data-level="global"][snap])'),
      );
    });

    testServer('a horizontal page view keeps its own scrolling', (
      tester,
    ) async {
      final response = await render(
        tester,
        const PageView(
          physics: PageScrollPhysics(level: PageScrollLevel.global),
          children: [div([]), div([])],
        ),
      );
      final view = response.document!.querySelector('.naki-pageview')!;

      expect(view.attributes.containsKey('data-level'), isFalse);
      expect(view.attributes['style'], contains('scroll-snap-type'));
    });
  });

  group('BreakPointWrapper.any', () {
    testServer('one range renders as the default constructor', (tester) async {
      final response = await render(
        tester,
        const div([
          BreakPointWrapper(
            minWidth: 600,
            maxWidth: 899,
            child: span(classes: 'single', []),
          ),
          BreakPointWrapper.any(
            ranges: [BreakPointRange(minWidth: 600, maxWidth: 899)],
            child: span(classes: 'any', []),
          ),
        ]),
      );
      final document = response.document!;
      final single = document.querySelector('.single')!.parent!;
      final any = document.querySelector('.any')!.parent!;

      expect(single.className, contains('naki-br-mn600mx899'));
      expect(any.className, single.className);
      expect(stylesOf(response), isNot(contains('naki-br-mn600mx899o')));
    });

    testServer('holds while any of its ranges does', (tester) async {
      final response = await render(
        tester,
        const BreakPointWrapper.any(
          ranges: [
            BreakPointRange(maxHeight: 760),
            BreakPointRange(minWidth: 600, maxWidth: 899),
          ],
          child: span(classes: 'probe', []),
        ),
      );
      final wrapper = response.document!.querySelector('.probe')!.parent!;
      final media = RegExp(
        r'@media[^{]*',
      ).allMatches(stylesOf(response)).map((match) => match[0]!);

      expect(wrapper.className, contains('naki-br-hmx760omn600mx899'));
      expect(
        media.where(
          (query) =>
              query.contains('760px') &&
              query.contains('600px') &&
              query.contains(','),
        ),
        isNotEmpty,
        reason: media.join('\n'),
      );
    });

    testServer('joins container ranges with or', (tester) async {
      final response = await render(
        tester,
        const BreakPointWrapper.any(
          source: BreakPointSource.parent,
          ranges: [
            BreakPointRange(maxHeight: 760),
            BreakPointRange(minWidth: 600, maxWidth: 899),
          ],
          child: span([]),
        ),
      );

      expect(
        stylesOf(response),
        contains(
          '((height <= 760px)) or ((width >= 600px) and (width <= 899px))',
        ),
      );
    });
  });

  group('BreakPointWrapper.hideChild', () {
    testServer('keeps the child shown and scopes its styles', (tester) async {
      final response = await render(
        tester,
        BreakPointWrapper(
          maxWidth: 559,
          hideChild: false,
          styles: [
            css('.probe').styles(raw: {'order': '2'}),
          ],
          child: const span(classes: 'probe', []),
        ),
      );
      final probe = response.document!.querySelector('.probe')!;
      final scope = probe.classes.firstWhere(
        (name) => name.startsWith('naki-br-mx559-'),
      );
      final styles = stylesOf(response);

      // the class sits on the child, with no element of its own
      expect(probe.parent!.localName, isNot('span'));
      expect(styles, isNot(contains('.naki-br-mx559{')));
      expect(styles, contains('.$scope .probe, .$scope:is(.probe){order:2'));
    });

    testServer('writes higher priority styles later', (tester) async {
      final response = await render(
        tester,
        BreakPointWrapper(
          maxWidth: 899,
          hideChild: false,
          priority: 2,
          styles: [
            css('.probe').styles(raw: {'order': '2'}),
          ],
          child: BreakPointWrapper(
            maxWidth: 559,
            hideChild: false,
            priority: 1,
            styles: [
              css('.probe').styles(raw: {'order': '1'}),
            ],
            child: const span(classes: 'probe', []),
          ),
        ),
      );
      final styles = stylesOf(response);

      expect(styles.indexOf('order:1'), isNonNegative);
      expect(styles.indexOf('order:2'), greaterThan(styles.indexOf('order:1')));
    });

    testServer('leaves a child without styles unwrapped', (tester) async {
      final response = await render(
        tester,
        const div(classes: 'host', [
          BreakPointWrapper(
            maxWidth: 559,
            hideChild: false,
            child: span(classes: 'probe', []),
          ),
        ]),
      );
      final probe = response.document!.querySelector('.probe')!;

      expect(probe.parent!.classes, contains('host'));
    });
  });
}
