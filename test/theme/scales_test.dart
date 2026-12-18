@TestOn('vm')
library;

import 'dart:io';

import 'package:jaspr/dom.dart';
import 'package:jaspr_test/jaspr_test.dart';
import 'package:naki_ui/src/theme/token_steps.dart';
import 'package:naki_ui/theme.dart';

import 'theme_tokens.dart';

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
      ('light', lightTokens()),
      ('dark', darkTokens()),
    ]) {
      test('$name emits used pace steps, round, lift and motion', () {
        final variables = tokens.variables;

        for (final px in TokenSteps.paceSteps) {
          final value = variables['--naki-pace-$px'];
          if (value != null) expect(value, '${px}px');
        }
        for (final scale in _scales) {
          expect(variables, contains(scale));
        }
      });
    }

    test('pace only takes its steps', () {
      final tokens = lightTokens();

      expect(tokens.pace(16).name, '--naki-pace-16');
      expect(() => tokens.pace(10), throwsArgumentError);
    });

    test('dark lifts are stronger than light ones', () {
      final light = lightTokens();
      final dark = darkTokens();

      expect(light.liftHighValue, contains('/ 0.1)'));
      expect(dark.liftHighValue, contains('/ 0.2)'));
      expect(light.liftRest.value, 'none');
    });
  });

  group('Type token emission', () {
    for (final (name, tokens) in [
      ('light', lightTokens()),
      ('dark', darkTokens()),
    ]) {
      test('$name emits faces, used size and line steps, and roles', () {
        final variables = tokens.variables;

        expect(variables, contains('--naki-face-text'));
        expect(variables, contains('--naki-face-code'));
        for (final px in TokenSteps.fontSteps) {
          final value = variables['--naki-font-$px'];
          if (value != null) expect(value, '${px}px');
        }
        for (final px in TokenSteps.lineSteps) {
          final value = variables['--naki-line-$px'];
          if (value != null) expect(value, '${px}px');
        }
        for (final role in tokens.typeRoles) {
          for (final part in ['size', 'line', 'weight', 'tracking']) {
            expect(variables, contains('--naki-type-${role.name}-$part'));
          }
        }
      });
    }

    test('roles draw on the size and line steps', () {
      final prose = lightTokens().typeProse;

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
      final tokens = lightTokens();

      expect(
        tokens.typeScript.styles['font-family'],
        startsWith('var(--naki-type-script-face, var(--naki-face-code,'),
      );
      expect(tokens.typeControl.styles, isNot(contains('font-family')));
    });

    test('font and line only take their steps', () {
      final tokens = lightTokens();

      expect(() => tokens.font(15), throwsArgumentError);
      expect(() => tokens.line(18), throwsArgumentError);
    });
  });

  group('Existing tokens alias the scales', () {
    test('spacing, radius and shadows point at pace, round and lift', () {
      final light = lightTokens();

      expect(light.paddingXs.name, '--naki-pace-8');
      expect(light.marginLg.name, '--naki-pace-40');
      expect(light.radiusSm.name, '--naki-round-soft');
      expect(light.radiusMd.name, '--naki-round-gentle');
      expect(light.radiusFull.name, '--naki-round-pill');
      expect(light.cardShadowValue, startsWith('var(--naki-lift-low,'));
      expect(light.mediumShadow.name, '--naki-lift-mid');
      expect(light.largeShadow.name, '--naki-lift-high');
    });

    test('a scheme shadow colour keeps the older glow', () {
      final light = lightTokens(
        const NakiThemeData(
          elevation: ElevationScheme(largeShadowColor: Color('#123456')),
        ),
      );
      final dark = darkTokens(
        const NakiThemeData(
          elevation: ElevationScheme(largeShadowColor: Color('#123456')),
        ),
      );

      for (final tokens in [light, dark]) {
        expect(
          tokens.liftHighValue,
          '0 0 36px var(--naki-large-shadow-color, #123456)',
        );
        expect(tokens.smallShadow.name, '--naki-lift-low');
      }
    });

    test('font tokens point at the type steps and roles', () {
      final light = lightTokens();

      expect(light.fontFamily.value, startsWith('var(--naki-face-text,'));
      expect(light.fontSizeMd.name, '--naki-font-14');
      expect(light.fontSize4xl.name, '--naki-font-30');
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
      final light = lightTokens(
        const NakiThemeData(
          typography: TypographyScheme(
            fontFamily: ['Inter'],
            fontSizeMd: Dim(15, unit: 'px'),
          ),
        ),
      );

      expect(light.fontFamily.value, contains('Inter'));
      expect(light.fontSizeMd.value, '15px');
    });

    test('spacing schemes still replace the alias', () {
      final light = lightTokens(
        const NakiThemeData(
          spacing: SpacingScheme(paddingXs: Dim(6, unit: 'px')),
        ),
      );

      expect(light.paddingXs.value, '6px');
    });
  });

  group('Step emission', () {
    test('drops steps that nothing reads', () {
      for (final tokens in [lightTokens(), darkTokens()]) {
        final vars = tokens.variables;

        expect(vars, isNot(contains('--naki-pace-96')));
        expect(vars, isNot(contains('--naki-pace-80')));
        expect(vars, contains(tokens.tide.name));
      }
    });

    test('keeps every step a component style reads directly', () {
      final direct = RegExp(r'\b(pace|font|line)\((\d+)\)');
      final names = <String>{
        for (final file in Directory('lib/src').listSync(recursive: true))
          if (file is File &&
              file.path.endsWith('.dart') &&
              !file.path.contains('${Platform.pathSeparator}theme'))
            for (final match in direct.allMatches(file.readAsStringSync()))
              '--naki-${match[1]}-${match[2]}',
      };

      final light = lightTokens();
      names.addAll([
        for (final token in [
          light.paddingXs,
          light.paddingSm,
          light.paddingMd,
          light.paddingLg,
          light.marginXs,
          light.marginSm,
          light.marginMd,
          light.marginLg,
          light.fontSizeSm,
          light.fontSizeMd,
          light.fontSizeLg,
          light.fontSizeXl,
          light.fontSize2xl,
          light.fontSize3xl,
          light.fontSize4xl,
          light.fontSize5xl,
        ])
          token.name,
      ]);

      expect(names, isNotEmpty);
      for (final tokens in [lightTokens(), darkTokens()]) {
        expect(tokens.variables.keys, containsAll(names));
      }
    });

    test('keeps a step set in custom variables', () {
      final light = lightTokens(
        const NakiThemeData(styles: {'--naki-pace-96': '100px'}),
      );

      expect(light.variables['--naki-pace-96'], '100px');
    });
  });
}
