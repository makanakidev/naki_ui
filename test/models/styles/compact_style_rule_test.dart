import 'package:jaspr/dom.dart';
import 'package:naki_ui/src/components/basics/styles.dart' show BasicsStyles;
import 'package:naki_ui/src/models/styles/compact_style_rule.dart';
import 'package:naki_ui/src/models/styles/index.dart' show StyleRegistry;
import 'package:naki_ui/src/styles/rules.dart'
    show ContainerStyleRule, PropertyStyleRule, StartingStyleRule;
import 'package:test/test.dart';

class _CustomRule implements StyleRule {
  @override
  String toCss([String indent = '']) => '.custom { --value: { x: y }; }';
}

void main() {
  test('compacts container rules recursively without rewriting queries', () {
    final rule = ContainerStyleRule(
      type: 'scroll-state',
      query: 'scrollable: inline-start',
      styles: [
        css('.probe').styles(raw: {'opacity': '1'}),
        const StartingStyleRule('.probe', {'opacity': '0'}),
      ],
    );

    expect(
      compactStyleRule(rule),
      '@container scroll-state(scrollable: inline-start) {'
      '.probe{opacity:1;}@starting-style{.probe{opacity:0;}}}',
    );
  });

  test('separates a container name from its size query', () {
    final rule = ContainerStyleRule(
      name: 'naki-banner',
      query: 'width >= 560px',
      styles: [
        css('.probe').styles(raw: {'opacity': '1'}),
      ],
    );

    expect(
      compactStyleRule(rule),
      '@container naki-banner (width >= 560px) {.probe{opacity:1;}}',
    );
    expect(
      rule.toCss(),
      startsWith('@container naki-banner (width >= 560px) {'),
    );
  });

  test('compacts property descriptors and preserves their values', () {
    expect(
      compactStyleRule(const PropertyStyleRule(name: '--local')),
      "@property --local{syntax:'*';inherits:false;}",
    );
    expect(
      compactStyleRule(
        const PropertyStyleRule(
          name: '--size',
          syntax: '<length>',
          inherits: true,
          initialValue: 'calc(2px + 3px)',
        ),
      ),
      "@property --size{syntax:'<length>';inherits:true;"
      'initial-value:calc(2px + 3px);}',
    );
    expect(
      compactStyleRule(
        const PropertyStyleRule(name: '--empty', initialValue: ''),
      ),
      isNot(contains('initial-value')),
    );
  });

  test('compacts starting styles without changing selectors or strings', () {
    expect(
      compactStyleRule(
        const StartingStyleRule('.parent > .child', {
          'opacity': '0',
          'content': '"a  b; {}"',
        }),
      ),
      '@starting-style{.parent > .child{opacity:0;content:"a  b; {}";}}',
    );
  });

  test('compacts formatting while preserving selectors and raw values', () {
    final rule = css('.parent .child:hover').styles(
      raw: {
        'content': r'"a  b; {} \" c"',
        'width': 'calc(100% - 2px)',
        '--tokens': 'a  b',
        'background-image': 'url("data:image/svg+xml;utf8,<svg> </svg>")',
      },
    );

    expect(
      compactStyleRule(rule),
      r'.parent .child:hover{content:"a  b; {} \" c";'
      'width:calc(100% - 2px);--tokens:a  b;'
      'background-image:url("data:image/svg+xml;utf8,<svg> </svg>");}',
    );
  });

  test('compacts nested selectors and conditional rules', () {
    final rule = css('.parent', [
      css('& > .child').styles(raw: {'color': 'red'}),
      css.media(const MediaQuery.raw('(width >= 10px)'), [
        css('&:hover').styles(raw: {'color': 'blue'}),
      ]),
    ]);

    expect(
      compactStyleRule(rule),
      '.parent > .child{color:red;}'
      '@media (width >= 10px){.parent:hover{color:blue;}}',
    );
  });

  test('compacts keyframes and preserves unknown rule serialization', () {
    expect(
      compactStyleRule(
        css.keyframes('fade', {
          'from': const Styles(raw: {'opacity': '0'}),
          'to': const Styles(raw: {'opacity': '1'}),
        }),
      ),
      '@keyframes fade{from{opacity:0;}to{opacity:1;}}',
    );
    expect(compactStyleRule(_CustomRule()), _CustomRule().toCss());
  });

  test('pilot stylesheet is smaller and remains compact after updates', () {
    final rules = [
      ...BasicsStyles.button,
      ...BasicsStyles.column,
      ...BasicsStyles.icon,
      ...BasicsStyles.row,
      ...BasicsStyles.spinner,
    ];
    final registry = StyleRegistry();
    final lease = registry.register('pilot', rules)!;
    final original = rules.map((rule) => rule.toCss()).join('\n');

    expect(registry.css.length, lessThan(original.length));
    expect(registry.css, isNot(contains('\n')));
    expect(registry.css, contains('calc(50% - ('));

    lease.update([
      css('.probe').styles(raw: {'color': 'blue'}),
    ]);
    expect(registry.css, '.probe{color:blue;}');
    lease.release();
    expect(registry.css, isEmpty);
  });
}
