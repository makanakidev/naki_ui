@TestOn('vm')
library;

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_test/jaspr_test.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/theme.dart';

import '../theme/theme_tokens.dart';

void main() {
  test('line ranges are bounded, comma-separated and validated', () {
    const tab = CodeTab(
      content: 'a\r\nb\r\nc\n',
      highlightLines: [
        '2-999999999',
        '1,3',
        '0',
        '-2',
        '3-1',
        'invalid',
      ],
    );

    expect(tab.lineCount, 3);
    expect(tab.parsedHighlightLines, {1, 2, 3});
    expect(const CodeTab(content: 'a\rb').lineCount, 2);
  });

  test('tabs compare highlight lists by value', () {
    final lines = ['1'];
    final first = CodeTab(content: 'a', highlightLines: lines);
    final second = CodeTab(content: 'a', highlightLines: List.of(lines));

    expect(first, second);
    expect(first.hashCode, second.hashCode);
  });

  test('selected foreground is customizable and radius retains units', () {
    final theme = lightTokens(
      const NakiThemeData(
        component: ComponentScheme(
          codeBlock: CodeBlockScheme(
            selectedTabForegroundColor: Color('#123456'),
            tabGroupTopRadius: Dim.px(12),
          ),
        ),
      ),
    );

    expect(theme.codeBlockSelectedTabForegroundColor.value, '#123456');
    expect(theme.codeBlockTabGroupTopRadius.value, '12px');
    expect(
      darkTokens().codeBlockSelectedTabForegroundColor.value,
      startsWith('var(--naki-tide-glyph,'),
    );
  });

  test('the tab group follows the block radius unless set', () {
    final block = BorderRadiusData.all(const Dim.px(16));

    expect(
      CodeBlockStyle(borderRadius: block).props,
      containsPair('--naki-codeblock-tab-group-top-radius', '16px'),
    );
    expect(
      CodeBlockStyle(
        borderRadius: block,
        tabGroupTopRadius: const Dim.px(4),
      ).props,
      containsPair('--naki-codeblock-tab-group-top-radius', '4px'),
    );
    expect(
      lightTokens(
        NakiThemeData(
          component: ComponentScheme(
            codeBlock: CodeBlockScheme(borderRadius: block),
          ),
        ),
      ).codeBlockTabGroupTopRadius.value,
      '16px',
    );
  });

  testComponents('server renders readable source and a labeled copy button', (
    tester,
  ) async {
    tester.pumpComponent(
      CodeBlock.single(
        content: '<script>alert("example")</script>',
        label: 'sample.html',
        allowCopy: true,
      ),
    );
    await tester.pump();

    expect(find.text('<script>alert("example")</script>'), findsOneComponent);
    expect(
      find.byComponentPredicate(
        (c) =>
            c is DomComponent &&
            c.tag == 'button' &&
            c.attributes?['aria-label'] == 'Copy code',
      ),
      findsOneComponent,
    );

    expect(
      find.byComponentPredicate(
        (c) => c is DomComponent && c.attributes?['role'] == 'tab',
      ),
      findsNothing,
    );
  });
}
