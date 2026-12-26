@TestOn('vm')
library;

import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';
import 'package:jaspr_test/server_test.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/src/models/styles/index.dart'
    show StyleHost, StyleRegion;

import 'fixtures/custom_style_rules.dart';

void main() {
  testServer('SSR compacts all Naki-specific rule types', (tester) async {
    tester.pumpComponent(
      Document(
        body: StyleHost(
          child: StyleScope(
            id: 'custom-rules',
            rules: customStyleRules(),
            child: const div([]),
          ),
        ),
      ),
    );
    final response = await tester.request('/');
    final css = response.document!.querySelector('#naki-styles')!.text.trim();

    expect(css, isNot(contains('\n')));
    expect(
      css,
      contains(
        "@property --naki-test-size{syntax:'<length>';inherits:false;initial-value:7px;}",
      ),
    );
    expect(css, contains('@container (width >= 100px) {.custom-rule-probe{'));
    expect(css, contains('@starting-style{.custom-rule-probe{opacity:0;}}'));
  });

  group('key list for client components', () {
    testServer('an app lists each key with the hash of its rules', (
      tester,
    ) async {
      tester.pumpComponent(
        Document(body: NakiApp(home: Button.text('Only a button'))),
      );

      final response = await tester.request('/');
      final css = response.document!.querySelector('#naki-styles')!.text;
      final list = RegExp(r'/\*naki-keys ([^*]+)\*/$').firstMatch(css.trim());

      expect(list, isNotNull);
      expect(
        list!.group(1)!.split(' '),
        contains(matches(RegExp(r'^naki\.button:[0-9a-f]+$'))),
      );

      // client components add their own sheet, so the server leaves no empty one
      expect(response.document!.querySelector('#naki-client-styles'), isNull);
    });

    testServer('a host outside an app lists nothing', (tester) async {
      tester.pumpComponent(
        Document(
          body: StyleHost(
            child: StyleScope(
              id: 'custom-rules',
              rules: customStyleRules(),
              child: const div([]),
            ),
          ),
        ),
      );

      final response = await tester.request('/');
      final css = response.document!.querySelector('#naki-styles')!.text;

      expect(css, isNot(contains('naki-keys')));
    });
  });

  testServer('SSR head includes only mounted pilot components', (tester) async {
    tester.pumpComponent(
      Document(
        body: NakiApp(home: Button.text('Only a button')),
      ),
    );

    final response = await tester.request('/');
    final styles = response.document!.head!.querySelectorAll(
      '#naki-styles',
    );

    expect(response.statusCode, 200);
    expect(styles, hasLength(1));
    expect(styles.single.text, contains('.naki-button'));
    expect(styles.single.text, contains('.naki-button{'));
    expect(styles.single.text.trim(), isNot(contains('\n')));
    expect(styles.single.text, isNot(contains('.naki-spinner')));
    expect(styles.single.text, isNot(contains('.naki-icon')));
    expect(
      RegExp(r'(^|\n)\.naki-row\s*\{').hasMatch(styles.single.text),
      isFalse,
    );
  });

  testServer('async descendants register before final head serialization', (
    tester,
  ) async {
    tester.pumpComponent(
      Document(
        body: StyleHost(
          child: .fragment([
            const Document.head(
              children: [StyleRegion(id: 'early-styles')],
            ),
            AsyncBuilder(
              builder: (_) async {
                await Future<void>.delayed(const Duration(milliseconds: 10));
                return const Spinner();
              },
            ),
          ]),
        ),
      ),
    );

    final response = await tester.request('/');

    expect(response.statusCode, 200);
    expect(
      response.document!.head!.querySelector('#naki-styles')!.text,
      contains('.naki-spinner'),
    );
    expect(
      response.document!.head!.querySelector('#early-styles')!.text,
      contains('.naki-spinner'),
    );
  });

  testServer('separate requests never reuse another request registry', (
    tester,
  ) async {
    tester.pumpComponent(
      Document(body: NakiApp(home: Button.text('First request'))),
    );
    final first = await tester.request('/first');

    tester.pumpComponent(
      Document(body: NakiApp(home: const Spinner())),
    );
    final second = await tester.request('/second');

    final firstCss = first.document!.querySelector('#naki-styles')!.text;
    final secondCss = second.document!.querySelector('#naki-styles')!.text;

    expect(firstCss, contains('.naki-button'));
    expect(firstCss, isNot(contains('.naki-spinner')));
    expect(secondCss, contains('.naki-spinner'));
    expect(secondCss, isNot(contains('.naki-button')));
  });

  testServer('standalone and nested scaffolds share one region', (
    tester,
  ) async {
    tester.pumpComponent(
      const Document(
        body: Scaffold(body: Scaffold(body: Spinner())),
      ),
    );

    final response = await tester.request('/');

    expect(response.statusCode, 200);
    expect(
      response.document!.head!.querySelectorAll('#naki-styles'),
      hasLength(1),
    );
    expect(
      response.document!.head!.querySelector('#naki-styles')!.text,
      contains('.naki-spinner'),
    );
  });
  testServer('SSR CSS cannot terminate its enclosing style element', (
    tester,
  ) async {
    tester.pumpComponent(
      Document(
        body: StyleHost(
          child: StyleScope(
            id: 'escaped',
            rules: [
              css('.probe').styles(
                raw: {'content': '"</style><script id=style-injection>"'},
              ),
            ],
            child: const div([]),
          ),
        ),
      ),
    );

    final response = await tester.request('/');

    expect(response.statusCode, 200);
    expect(response.document!.querySelector('#style-injection'), isNull);
    expect(
      response.document!.querySelector('#naki-styles')!.text,
      contains(r'<\/style'),
    );
  });
}
