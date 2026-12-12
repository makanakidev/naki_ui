import 'package:jaspr/dom.dart';
import 'package:naki_ui/src/styles/rules.dart'
    show ContainerStyleRule, PropertyStyleRule, StartingStyleRule;

/// Exercises all Naki-specific rule types through the real style region.
List<StyleRule> customStyleRules({int height = 11}) => [
  const PropertyStyleRule(
    name: '--naki-test-size',
    syntax: '<length>',
    initialValue: '7px',
  ),
  ContainerStyleRule(
    type: '',
    query: 'width >= 100px',
    styles: [
      css('.custom-rule-probe').styles(
        raw: {
          'width': 'var(--naki-test-size)',
          'height': '${height}px',
          'opacity': '1',
        },
      ),
    ],
  ),
  const StartingStyleRule('.custom-rule-probe', {'opacity': '0'}),
];
