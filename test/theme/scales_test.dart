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

  group('Type token emission', () {
    for (final (name, tokens) in [
      ('light', LightThemeData()),
      ('dark', DarkThemeData()),
    ]) {
      test('$name emits faces, sizes, line heights and roles', () {
        final variables = tokens.variables;

        expect(variables, contains('--naki-face-text'));
        expect(variables, contains('--naki-face-code'));
        for (final px in Tokens.fontSteps) {
          expect(variables['--naki-font-$px'], '${px}px');
        }
        for (final px in Tokens.lineSteps) {
          expect(variables['--naki-line-$px'], '${px}px');
        }
        for (final role in tokens.typeRoles) {
          for (final part in ['size', 'line', 'weight', 'tracking']) {
            expect(variables, contains('--naki-type-${role.name}-$part'));
          }
        }
      });
    }

    test('roles draw on the size and line steps', () {
      final prose = LightThemeData().typeProse;

      expect(prose.size.value, 'var(--naki-font-14, 14px)');
      expect(prose.line.value, 'var(--naki-line-20, 20px)');
      expect(prose.weight.value, '400');
      expect(prose.styles, {
        'font-size': 'var(--naki-type-prose-size, var(--naki-font-14, 14px))',
        'line-height': 'var(--naki-type-prose-line, var(--naki-line-20, 20px))',
        'font-weight': 'var(--naki-type-prose-weight, 400)',
        'letter-spacing': 'var(--naki-type-prose-tracking, 0)',
      });
    });

    test('only the script role sets its own face', () {
      final tokens = LightThemeData();

      expect(
        tokens.typeScript.styles['font-family'],
        startsWith('var(--naki-type-script-face, var(--naki-face-code,'),
      );
      expect(tokens.typeControl.styles, isNot(contains('font-family')));
    });

    test('font and line only take their steps', () {
      final tokens = LightThemeData();

      expect(() => tokens.font(15), throwsArgumentError);
      expect(() => tokens.line(18), throwsArgumentError);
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

    test('font tokens point at the type steps and roles', () {
      final light = LightThemeData();

      expect(light.fontFamily.value, startsWith('var(--naki-face-text,'));
      expect(light.fontSizeMd.value, 'var(--naki-font-14, 14px)');
      expect(light.fontSize4xl.value, 'var(--naki-font-30, 30px)');
      expect(
        light.fontSizeInput.value,
        startsWith('var(--naki-type-prose-roomy-size,'),
      );
      expect(
        light.fontSizeError.value,
        startsWith('var(--naki-type-fine-size,'),
      );
    });

    test('typography schemes still replace the alias', () {
      final light = LightThemeData(
        typography: const TypographyScheme(
          fontFamily: ['Inter'],
          fontSizeMd: Dim(15, unit: 'px'),
        ),
      );

      expect(light.fontFamily.value, contains('Inter'));
      expect(light.fontSizeMd.value, '15px');
    });

    test('spacing schemes still replace the alias', () {
      final light = LightThemeData(
        spacing: const SpacingScheme(paddingXs: Dim(6, unit: 'px')),
      );

      expect(light.paddingXs.value, '6px');
    });
  });
}
