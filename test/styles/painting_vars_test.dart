import 'package:jaspr/dom.dart';
import 'package:naki_ui/src/styles/rules.dart';
import 'package:test/test.dart';

void main() {
  group('painting wrapper variables', () {
    test('PropertyStyleRule registers a non-inherited property', () {
      final css = const PropertyStyleRule(name: '--naki-x').toCss();

      expect(css, startsWith('@property --naki-x {'));
      expect(css, contains("syntax: '*';"));
      expect(css, contains('inherits: false;'));
      expect(css, isNot(contains('initial-value')));
    });

    // Every variable a wrapper rule reads must be registered as
    // non-inherited, or a nested wrapper that leaves it unset
    // picks up an ancestor's value (e.g. an outer gradient).
    final cases = <String, (List<StyleRule>, StyleRule)>{
      'BackdropFilter': (
        Rules.nakiBackdropFilterVars,
        Rules.nakiBackdropFilterRule,
      ),
      'Transform': (Rules.nakiTransformVars, Rules.nakiTransformRule),
      'Opacity': (Rules.nakiOpacityVars, Rules.nakiOpacityRule),
      'ColoredBox': (Rules.nakiColoredBoxVars, Rules.nakiColoredBoxRule),
      'RotatedBox': (Rules.nakiRotatedBoxVars, Rules.nakiRotatedBoxRule),
      'ClipOval': (Rules.nakiClipOvalVars, Rules.nakiClipOvalRule),
      'ClipRect': (Rules.nakiClipRectVars, Rules.nakiClipRectRule),
    };

    for (final MapEntry(key: name, value: (vars, rule)) in cases.entries) {
      test('$name registers every variable its rule reads', () {
        final used = RegExp(r'var\((--naki-[\w-]+)\)')
            .allMatches(rule.toCss())
            .map((m) => m.group(1)!)
            .toSet();
        final registered = vars
            .whereType<PropertyStyleRule>()
            .where((p) => !p.inherits)
            .map((p) => p.name)
            .toSet();

        expect(used, isNotEmpty);
        expect(registered, containsAll(used));
      });
    }
  });
}
