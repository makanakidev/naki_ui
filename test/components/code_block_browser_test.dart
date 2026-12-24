@TestOn('browser')
library;

import 'package:jaspr/dom.dart' show Color, StyleRule, Styles, div;
import 'package:jaspr/jaspr.dart' show BuildContext, Builder;
import 'package:jaspr_test/client_test.dart';
import 'package:naki_ui/framework.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/src/styles/rules.dart';
import 'package:naki_ui/theme.dart';
import 'package:universal_web/web.dart' as web;

/// Waits for rendering and the asynchronous script load in browser tests.
Future<void> settle() =>
    Future<void>.delayed(const Duration(milliseconds: 150));

/// Finds a rendered element for interaction and computed-style assertions.
web.HTMLElement element(String selector) =>
    web.document.querySelector(selector)! as web.HTMLElement;

/// Captures both control text and code colors, including inherited gutter text.
Map<String, String> _colors(web.HTMLElement block) {
  String read(String selector, String property) => web.window
      .getComputedStyle(block.querySelector(selector)!)
      .getPropertyValue(property);

  return {
    'root': web.window.getComputedStyle(block).color,
    'gutter': read('.naki-codeblock__line-num', 'color'),
    'inactive tab': read('[role=tab][aria-selected=false]', 'color'),
    'inactive label': read(
      '[role=tab][aria-selected=false] .naki-text',
      'color',
    ),
    'selected tab': read('[role=tab][aria-selected=true]', 'color'),
    'selected label': read(
      '[role=tab][aria-selected=true] .naki-text',
      'color',
    ),
    // The sliding indicator draws the selected tab's background.
    'selected background': read(
      '.naki-codeblock__indicator',
      'background-color',
    ),
    'header': read('.naki-codeblock__tab-group', 'background-color'),
    'copy icon': read('[aria-label="Copy code"] .naki-icon', 'color'),
    'code': read('code', 'color'),
    'keyword': read('.hljs-keyword', 'color'),
  };
}

/// A stable multi-tab fixture exposing every text surface shown in the example.
CodeBlock _themedBlock() => CodeBlock(
  tabs: const [
    CodeTab(
      content: 'first\nsecond',
      label: 'main.dart',
      highlightLines: ['2'],
    ),
    CodeTab(content: 'other', label: 'settings.js'),
  ],
  showLineNumbers: true,
  allowCopy: true,
);

/// Waits for the real package CSS resources rather than embedding test colors.
Future<void> _waitForPalettes() async {
  for (var attempt = 0; attempt < 60; attempt++) {
    final light =
        web.document.getElementById('cb-light') as web.HTMLLinkElement?;
    final dark = web.document.getElementById('cb-dark') as web.HTMLLinkElement?;

    final lightRules = light?.sheet?.cssRules.length ?? 0;
    final darkRules = dark?.sheet?.cssRules.length ?? 0;

    if (lightRules > 0 && darkRules > 0) return;

    await Future<void>.delayed(const Duration(milliseconds: 50));
  }

  fail('The light and dark package CSS assets did not load.');
}

/// Minimal browser highlighter fixture for script readiness and DOM ownership.
final scriptUrl =
    'data:text/javascript,${Uri.encodeComponent('''
window.hljs = {highlightElement(el) {
  el.dataset.highlighted = 'yes';
  const token = document.createElement('span');
  token.className = 'hljs-keyword';
  token.textContent = el.textContent;
  el.replaceChildren(token);
  el.classList.add('hljs');
}};
''')}';

void main() {
  // The test server uses a per-run URL prefix; resolve its asset root.
  // This mirrors NakiApp's base URL while keeping package links same-origin.
  final base = web.HTMLBaseElement()
    ..href = Uri.parse(web.window.location.href).resolve('../../').toString();

  tearDownAll(() => base.remove());

  setUpAll(() async {
    web.document.head!.insertBefore(base, web.document.head!.firstChild);

    final style = web.document.createElement('style')
      ..textContent = Rules.nakiCodeBlockRules.toCss();
    web.document.head!.appendChild(style);

    final script = web.HTMLScriptElement()..src = scriptUrl;
    final loaded = web.EventStreamProviders.loadEvent.forTarget(script).first;

    web.document.head!.appendChild(script);
    await loaded.timeout(const Duration(seconds: 3));
  });

  for (final outerMode in [ThemeMode.light, ThemeMode.dark]) {
    testClient('local code control colors stay isolated inside $outerMode', (
      tester,
    ) async {
      late BuildContext outerContext;
      tester.pumpComponent(
        NakiApp(
          basePath: Uri.parse(base.href).path,
          themeMode: outerMode,
          theme: const NakiThemeData(
            component: ComponentScheme(
              codeBlock: CodeBlockScheme(
                selectedTabForegroundColor: Color('#123456'),
              ),
            ),
          ),
          darkTheme: const NakiThemeData(
            component: ComponentScheme(
              codeBlock: CodeBlockScheme(
                selectedTabForegroundColor: Color('#fedcba'),
              ),
            ),
          ),
          home: Builder(
            builder: (context) {
              outerContext = context;
              return DefaultTextStyle(
                style: const TextStyle(color: Color('#ff00ff')),
                child: div(
                  styles: Styles(
                    raw: {
                      'color': context.brightness == Brightness.dark
                          ? '#f8fafc'
                          : '#0f172a',
                    },
                  ),
                  [
                    div(id: 'fixed-light', [
                      NakiThemeProvider(
                        mode: ThemeMode.light,
                        builder: (_) => _themedBlock(),
                      ),
                    ]),
                    div(id: 'fixed-dark', [
                      NakiThemeProvider(
                        mode: ThemeMode.dark,
                        builder: (_) => _themedBlock(),
                      ),
                    ]),
                    div(id: 'following', [_themedBlock()]),
                  ],
                ),
              );
            },
          ),
        ),
      );
      await settle();
      await _waitForPalettes();

      Map<String, String> colors(String id) =>
          _colors(element('#$id naki-codeblock'));
      final light = colors('fixed-light');
      final dark = colors('fixed-dark');

      void expectLocal(Map<String, String> actual, bool dark) {
        // The glyph role: mist-90 in dark, mist-12 in light.
        final foreground = dark ? 'rgb(225, 226, 232)' : 'rgb(29, 32, 36)';
        // The quiet glyph role: mist-80 in dark, mist-30 in light.
        final quiet = dark ? 'rgb(197, 198, 204)' : 'rgb(68, 71, 76)';
        final selected = dark ? 'rgb(254, 220, 186)' : 'rgb(18, 52, 86)';
        expect(actual['root'], foreground);
        expect(actual['gutter'], quiet);
        expect(actual['inactive tab'], foreground);
        expect(actual['inactive label'], foreground);
        expect(actual['selected tab'], selected);
        expect(actual['selected label'], selected);
        expect(actual['code'], dark ? 'rgb(201, 209, 217)' : 'rgb(36, 41, 46)');
      }

      expectLocal(light, false);
      expectLocal(dark, true);
      final following = colors('following');
      expectLocal(following, outerMode == ThemeMode.dark);

      NakiThemeProvider.setMode(
        outerContext,
        outerMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark,
      );
      await settle();

      expect(colors('fixed-light'), light);
      expect(colors('fixed-dark'), dark);
      expectLocal(colors('following'), outerMode != ThemeMode.dark);
    });
  }

  testClient(
    'loads both CSS palettes once and preserves keyboard tabs',
    (tester) async {
      tester.pumpComponent(
        div([
          CodeBlock(
            tabs: const [
              CodeTab(content: 'first', label: 'one.dart'),
              CodeTab(content: 'second', label: 'two.dart'),
            ],
          ),
          CodeBlock.single(content: 'third'),
        ]),
      );
      await settle();

      await _waitForPalettes();

      expect(
        web.document.querySelectorAll('#cb-light').length,
        1,
      );
      expect(
        web.document.querySelectorAll('#cb-dark').length,
        1,
      );
      expect(web.document.querySelectorAll('code[data-highlighted]').length, 2);
      final first = element('[role=tab]');
      first.focus();
      first.dispatchEvent(
        web.KeyboardEvent(
          'keydown',
          web.KeyboardEventInit(key: 'ArrowRight', bubbles: true),
        ),
      );
      await settle();

      expect(element('[role=tab][aria-selected=true]').textContent, 'two.dart');
      expect(
        web.document.activeElement,
        element('[role=tab][aria-selected=true]'),
      );
      expect(element('code').textContent, 'second');
      expect(element('code').querySelectorAll('.hljs-keyword').length, 1);
      final selected = element('[role=tab][aria-selected=true]');
      expect(
        web.document.getElementById(selected.getAttribute('aria-controls')!),
        isNotNull,
      );
    },
  );

  testClient('line boxes align and palettes stay local in nested themes', (
    tester,
  ) async {
    final vars = web.document.createElement('style')
      ..textContent = ThemeConfig.defaultStyles
          .map((StyleRule r) => r.toCss())
          .join('\n');
    web.document.head!.appendChild(vars);
    tester.pumpComponent(
      NakiThemeProvider(
        mode: ThemeMode.dark,
        builder: (_) => div([
          CodeBlock.single(
            content: 'one\ntwo',
            showLineNumbers: true,
            highlightLines: const ['2'],
          ),
          NakiThemeProvider(
            mode: ThemeMode.light,
            builder: (_) => CodeBlock.single(
              content: 'light',
            ),
          ),
        ]),
      ),
    );
    await settle();
    await _waitForPalettes();

    final dark = element('naki-codeblock[data-code-theme=dark]');
    final light = element('naki-codeblock[data-code-theme=light]');
    final line = element('.naki-codeblock__line');
    expect(web.window.getComputedStyle(line).display, 'block');
    expect(line.getBoundingClientRect().height, 21);
    expect(
      web.window.getComputedStyle(dark.querySelector('code')!).color,
      'rgb(201, 209, 217)',
    );

    expect(
      web.window.getComputedStyle(light.querySelector('code')!).color,
      'rgb(36, 41, 46)',
    );

    expect(
      web.window.getComputedStyle(dark.querySelector('code')!).paddingTop,
      '0px',
    );
    expect(
      web.window.getComputedStyle(dark.querySelector('.hljs-keyword')!).color,
      'rgb(255, 123, 114)',
    );

    expect(
      web.window.getComputedStyle(light.querySelector('.hljs-keyword')!).color,
      'rgb(164, 14, 38)',
    );

    expect(
      web.document.querySelectorAll('#cb-light').length,
      1,
    );
    expect(web.document.querySelectorAll('#cb-dark').length, 1);

    vars.remove();
  });

  testClient('switching one block leaves its dark neighbor unchanged', (
    tester,
  ) async {
    late BuildContext localTheme;

    tester.pumpComponent(
      div([
        NakiThemeProvider(
          mode: ThemeMode.light,
          builder: (context) {
            localTheme = context;
            return CodeBlock.single(content: 'switchable');
          },
        ),
        NakiThemeProvider(
          mode: ThemeMode.dark,
          builder: (_) => CodeBlock.single(content: 'fixed dark'),
        ),
      ]),
    );
    await settle();
    await _waitForPalettes();

    expect(
      web.document
          .querySelectorAll('naki-codeblock[data-code-theme=light]')
          .length,
      1,
    );
    expect(
      web.document
          .querySelectorAll('naki-codeblock[data-code-theme=dark]')
          .length,
      1,
    );

    NakiThemeProvider.setMode(localTheme, ThemeMode.dark);
    await settle();

    expect(
      web.document
          .querySelectorAll('naki-codeblock[data-code-theme=dark]')
          .length,
      2,
    );
    expect(
      web.window.getComputedStyle(element('code')).color,
      'rgb(201, 209, 217)',
    );

    NakiThemeProvider.setMode(localTheme, ThemeMode.light);
    await settle();

    expect(
      web.window.getComputedStyle(element('code')).color,
      'rgb(36, 41, 46)',
    );
    expect(
      web.window
          .getComputedStyle(
            element('naki-codeblock[data-code-theme=dark] code'),
          )
          .color,
      'rgb(201, 209, 217)',
    );
    expect(
      web.document.querySelectorAll('#cb-light').length,
      1,
    );
    expect(web.document.querySelectorAll('#cb-dark').length, 1);
  });

  testClient('long source scrolls within a narrow block', (tester) async {
    tester.pumpComponent(
      div(
        attributes: const {'style': 'width:240px'},
        [
          CodeBlock.single(
            content: 'x' * 200,
            showLineNumbers: true,
            highlightLines: const ['1'],
          ),
        ],
      ),
    );
    await settle();
    final scroll = element('.naki-codeblock__scroll');
    expect(scroll.clientWidth, lessThanOrEqualTo(240));
    expect(scroll.scrollWidth, greaterThan(scroll.clientWidth));
    final gutter = element('.naki-codeblock__line-num');
    final code = element('pre');
    final line = element('.naki-codeblock__line');
    expect(
      gutter.getBoundingClientRect().top,
      code.getBoundingClientRect().top,
    );

    expect(line.getBoundingClientRect().top, code.getBoundingClientRect().top);
  });

  testClient('the selected tab background slides to the chosen tab', (
    tester,
  ) async {
    tester.pumpComponent(
      CodeBlock(
        tabs: const [
          CodeTab(content: 'a', label: 'main.dart'),
          CodeTab(content: 'b', label: 'a_longer_name.json'),
        ],
      ),
    );
    await settle();

    final tabs = element('.naki-codeblock__tabs');
    final indicator = element('.naki-codeblock__indicator');

    // Placed under the first tab without sliding in from the edge.
    expect(tabs.hasAttribute('data-indicator'), isTrue);
    expect(tabs.hasAttribute('data-slides'), isFalse);
    expect(indicator.offsetWidth, element('[role=tab]').offsetWidth);

    final second =
        web.document.querySelectorAll('[role=tab]').item(1)! as web.HTMLElement;
    second.click();
    await settle();
    await Future<void>.delayed(const Duration(milliseconds: 300));

    expect(tabs.hasAttribute('data-slides'), isTrue);
    expect(
      web.window.getComputedStyle(indicator).transitionProperty,
      contains('transform'),
    );
    expect(
      indicator.getBoundingClientRect().left,
      closeTo(second.getBoundingClientRect().left, 0.5),
    );
    expect(indicator.offsetWidth, second.offsetWidth);
    expect(
      web.window.getComputedStyle(second).backgroundColor,
      'rgba(0, 0, 0, 0)',
    );
  });

  testClient('code and gutter share one font at a fixed size', (
    tester,
  ) async {
    tester.pumpComponent(
      CodeBlock.single(content: 'final a = 1;', showLineNumbers: true),
    );
    await settle();

    final scroll = web.window.getComputedStyle(
      element('.naki-codeblock__scroll'),
    );
    final code = web.window.getComputedStyle(element('code'));
    final gutter = web.window.getComputedStyle(
      element('.naki-codeblock__line-num'),
    );

    expect(gutter.fontFamily, code.fontFamily);
    expect(gutter.fontSize, code.fontSize);

    // Stops iOS Safari from enlarging the wide code column on its own.
    expect(scroll.getPropertyValue('-webkit-text-size-adjust'), '100%');
  });

  testClient(
    'single snippets preserve source text and expose the copy control',
    (tester) async {
      tester.pumpComponent(
        CodeBlock.single(
          content: '<b>source</b>',
          allowCopy: true,
        ),
      );
      await settle();

      expect(element('code').textContent, '<b>source</b>');
      expect(web.document.querySelector('code b'), isNull);
      expect(web.document.querySelector('[role=tab]'), isNull);
      expect(
        web.document.querySelector('button[aria-label="Copy code"]'),
        isNotNull,
      );
    },
  );

  testClient('a font size scales the code, gutter and highlight rows', (
    tester,
  ) async {
    tester.pumpComponent(
      CodeBlock.single(
        content: 'first\nsecond',
        showLineNumbers: true,
        highlightLines: const ['2'],
        style: const CodeBlockStyle(fontSize: Dim.px(12)),
      ),
    );
    await settle();

    final code = web.window.getComputedStyle(element('code'));
    final gutter = web.window.getComputedStyle(
      element('.naki-codeblock__line-num'),
    );
    final row = element('.naki-codeblock__line[data-highlighted]');

    expect(code.fontSize, '12px');
    expect(code.lineHeight, '18px');
    expect(gutter.fontSize, '12px');
    expect(row.getBoundingClientRect().height, 18);
  });

  testClient('a font size set in CSS keeps the highlight rows in step', (
    tester,
  ) async {
    tester.pumpComponent(
      div(styles: const Styles(raw: {'--naki-codeblock-font-size': '12px'}), [
        CodeBlock.single(
          content: 'first\nsecond',
          highlightLines: const ['2'],
        ),
      ]),
    );
    await settle();

    final code = web.window.getComputedStyle(element('code'));
    final row = element('.naki-codeblock__line[data-highlighted]');

    expect(code.fontSize, '12px');
    expect(code.lineHeight, '18px');
    expect(row.getBoundingClientRect().height, 18);
  });

  testClient('maxHeight caps the whole block, header included', (
    tester,
  ) async {
    tester.pumpComponent(
      div(styles: const Styles(raw: {'width': '320px'}), [
        CodeBlock(
          tabs: [
            CodeTab(
              content: List.generate(40, (i) => 'line $i').join('\n'),
              label: 'long.dart',
            ),
          ],
          maxHeight: const Dim.px(160),
        ),
      ]),
    );
    await settle();

    final block = element('naki-codeblock').getBoundingClientRect();
    final header = element('.naki-codeblock__tab-group');
    final scroll = element('.naki-codeblock__scroll');

    expect(block.height, 160);
    expect(header.getBoundingClientRect().height, greaterThan(0));
    expect(
      scroll.getBoundingClientRect().bottom,
      lessThanOrEqualTo(block.bottom),
    );
    expect(scroll.scrollHeight, greaterThan(scroll.clientHeight));
  });

  testClient('scrolling code shows a scrollbar over the page-wide reset', (
    tester,
  ) async {
    // the foundation rules hide every scrollbar on the page
    final foundation = web.document.createElement('style')
      ..textContent = Rules.nakiFoundationRules
          .map((StyleRule rule) => rule.toCss())
          .join('\n');
    web.document.head!.appendChild(foundation);
    addTearDown(() => foundation.remove());

    tester.pumpComponent(
      div(styles: const Styles(raw: {'width': '320px'}), [
        CodeBlock.single(
          content: List.generate(40, (i) => 'line $i').join('\n'),
          maxHeight: const Dim.px(160),
        ),
      ]),
    );
    await settle();

    final scroll = element('.naki-codeblock__scroll');
    final style = web.window.getComputedStyle(scroll);

    // overlay scrollbars take no room, so the computed style is the check
    expect(scroll.scrollHeight, greaterThan(scroll.clientHeight));
    expect(style.getPropertyValue('scrollbar-width'), 'thin');
    expect(
      style.getPropertyValue('scrollbar-color'),
      endsWith('rgba(0, 0, 0, 0)'),
    );
  });
}
