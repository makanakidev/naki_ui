@TestOn('vm')
library;

import 'package:jaspr/dom.dart';
import 'package:jaspr_test/jaspr_test.dart';
import 'package:naki_ui/src/theme/tokens.dart';
import 'package:naki_ui/theme.dart';

/// The round, lift and motion tokens every theme emits.
const _scales = [
  '--naki-round-square',
  '--naki-round-crisp',
  '--naki-round-soft',
  '--naki-round-gentle',
  '--naki-round-plush',
  '--naki-round-cushion',
  '--naki-round-pebble',
  '--naki-round-pill',
  '--naki-lift-rest',
  '--naki-lift-low',
  '--naki-lift-mid',
  '--naki-lift-high',
  '--naki-lift-peak',
  '--naki-glide',
  '--naki-arrive',
  '--naki-depart',
  '--naki-tempo-blink',
  '--naki-tempo-quick',
  '--naki-tempo-calm',
  '--naki-tempo-slow',
  '--naki-touch-hover',
  '--naki-touch-press',
];

void main() {
  group('Scale token emission', () {
    for (final (name, tokens) in [
      ('light', LightThemeData()),
      ('dark', DarkThemeData()),
    ]) {
      test('$name emits pace, round, lift and motion', () {
        final variables = tokens.variables;

        for (final px in Tokens.paceSteps) {
          expect(variables['--naki-pace-$px'], '${px}px');
        }
        for (final scale in _scales) {
          expect(variables, contains(scale));
        }
      });
    }

    test('pace only takes its steps', () {
      final tokens = LightThemeData();

      expect(tokens.pace(16).name, '--naki-pace-16');
      expect(() => tokens.pace(10), throwsArgumentError);
    });

    test('dark lifts are stronger than light ones', () {
      final light = LightThemeData();
      final dark = DarkThemeData();

      expect(light.liftHighValue, contains('/ 0.1)'));
      expect(dark.liftHighValue, contains('/ 0.2)'));
      expect(light.liftRest.value, 'none');
    });
  });

  group('Existing tokens alias the scales', () {
    test('spacing, radius and shadows point at pace, round and lift', () {
      final light = LightThemeData();

      expect(light.paddingXs.value, 'var(--naki-pace-8, 8px)');
      expect(light.marginLg.value, 'var(--naki-pace-40, 40px)');
      expect(light.radiusSm.value, 'var(--naki-round-soft, 8px)');
      expect(light.radiusMd.value, 'var(--naki-round-gentle, 12px)');
      expect(light.radiusFull.value, 'var(--naki-round-pill, 9999px)');
      expect(light.cardShadowValue, startsWith('var(--naki-lift-low,'));
      expect(light.mediumShadowValue, startsWith('var(--naki-lift-mid,'));
      expect(light.largeShadowValue, startsWith('var(--naki-lift-high,'));
    });

    test('a scheme shadow colour keeps the older glow', () {
      final light = LightThemeData(
        elevation: const ElevationScheme(largeShadowColor: Color('#123456')),
      );
      final dark = DarkThemeData(
        elevation: const ElevationScheme(largeShadowColor: Color('#123456')),
      );

      for (final tokens in [light, dark]) {
        expect(
          tokens.largeShadowValue,
          '0 0 36px var(--naki-large-shadow-color, #123456)',
        );
        expect(tokens.smallShadowValue, startsWith('var(--naki-lift-low,'));
      }
    });

    test('spacing schemes still replace the alias', () {
      final light = LightThemeData(
        spacing: const SpacingScheme(paddingXs: Dim(6, unit: 'px')),
      );

      expect(light.paddingXs.value, '6px');
    });
  });
}
