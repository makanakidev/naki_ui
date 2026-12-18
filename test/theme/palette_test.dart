@TestOn('vm')
library;

import 'package:jaspr/dom.dart';
import 'package:jaspr_test/jaspr_test.dart';
import 'package:naki_ui/src/theme/palette.dart';
import 'package:naki_ui/theme.dart';

import 'theme_tokens.dart';

/// The role tokens every theme emits.
const _roles = [
  '--naki-ground',
  '--naki-pane',
  '--naki-float',
  '--naki-hollow',
  '--naki-shoal',
  '--naki-flip',
  '--naki-glyph',
  '--naki-glyph-quiet',
  '--naki-glyph-faint',
  '--naki-glyph-flip',
  '--naki-edge',
  '--naki-seam',
  '--naki-tide',
  '--naki-tide-glyph',
  '--naki-tide-wash',
  '--naki-tide-wash-glyph',
  '--naki-ember',
  '--naki-ember-glyph',
  '--naki-ember-wash',
  '--naki-ember-wash-glyph',
  '--naki-moss',
  '--naki-moss-glyph',
  '--naki-moss-wash',
  '--naki-moss-wash-glyph',
  '--naki-honey',
  '--naki-honey-glyph',
  '--naki-honey-wash',
  '--naki-honey-wash-glyph',
  '--naki-beacon',
  '--naki-veil',
  '--naki-dormant',
  '--naki-dormant-plane',
];

/// Every `var(--naki-…)` name referenced in [value].
Iterable<String> _references(String value) =>
    RegExp(r'var\((--naki-[a-z0-9-]+)').allMatches(value).map((m) => m[1]!);

void main() {
  group('NakiPalette', () {
    test('standard families match their seeds', () {
      final seeded = NakiPalette.seeded(
        tide: NakiPalette.tideSeed,
        ember: NakiPalette.emberSeed,
        moss: NakiPalette.mossSeed,
        honey: NakiPalette.honeySeed,
      );

      expect(seeded, NakiPalette.standard);
    });

    test('no seeds returns the standard palette', () {
      expect(identical(NakiPalette.seeded(), NakiPalette.standard), isTrue);
    });

    test('a tide seed moves tide and mist, and nothing else', () {
      final palette = NakiPalette.seeded(tide: const Color('#0f766e'));

      expect(palette.tide, isNot(NakiPalette.standard.tide));
      expect(palette.mist, isNot(NakiPalette.standard.mist));
      expect(palette.ember, NakiPalette.standard.ember);
      expect(palette.moss, NakiPalette.standard.moss);
      expect(palette.honey, NakiPalette.standard.honey);
      expect(palette.mist[100].value, '#FFFFFF');
      expect(palette.mist[0].value, '#000000');
    });

    test('seeded palettes are cached', () {
      final a = NakiPalette.seeded(ember: const Color('#BE123C'));
      final b = NakiPalette.seeded(ember: const Color('#be123c'));

      expect(identical(a, b), isTrue);
    });

    test('three-digit seeds expand and bad seeds throw', () {
      expect(
        NakiPalette.seeded(moss: const Color('#0a0')).moss,
        NakiPalette.seeded(moss: const Color('#00aa00')).moss,
      );
      expect(
        () => NakiPalette.seeded(honey: const Color('orange')),
        throwsArgumentError,
      );
    });

    test('families have every step', () {
      const palette = NakiPalette.standard;

      expect(palette.mist.steps.keys, NakiPalette.neutralSteps);
      for (final family in [
        palette.tide,
        palette.ember,
        palette.moss,
        palette.honey,
      ]) {
        expect(family.steps.keys, NakiPalette.chromaticSteps);
      }
      expect(() => palette.tide[17], throwsArgumentError);
    });
  });

  group('Colour token emission', () {
    for (final (name, tokens) in [
      ('light', lightTokens()),
      ('dark', darkTokens()),
    ]) {
      test(
        '$name emits used family tones and roles, and every reference resolves',
        () {
          final variables = tokens.variables;

          for (final family in NakiPalette.standard.families) {
            expect(
              variables.keys.where(
                (key) => key.startsWith('--naki-${family.name}-'),
              ),
              isNotEmpty,
              reason: family.name,
            );
          }
          for (final role in _roles) {
            expect(variables, contains(role));
          }
          for (final MapEntry(:key, :value) in variables.entries) {
            for (final reference in _references(value)) {
              expect(
                variables,
                contains(reference),
                reason: '$key refers to $reference',
              );
            }
          }
        },
      );
    }

    test('light and dark draw roles from different steps', () {
      final light = lightTokens();
      final dark = darkTokens();

      expect(light.groundValue, contains('--naki-mist-98'));
      expect(dark.groundValue, contains('--naki-mist-6'));
      expect(light.tideValue, contains('--naki-tide-40'));
      expect(dark.tideValue, contains('--naki-tide-80'));
      expect(light.veilValue, 'rgba(0, 0, 0, 0.5)');
      expect(dark.veilValue, 'rgba(0, 0, 0, 0.7)');
    });

    test('existing colour tokens resolve to their roles', () {
      final light = lightTokens();

      expect(light.primaryColor.name, '--naki-tide');
      expect(light.backgroundColor.name, '--naki-ground');
      expect(light.errorColor.name, '--naki-ember');
      expect(light.focusBorderColor.name, '--naki-beacon');
      expect(light.dialogBarrierBgValue, startsWith('var(--naki-veil,'));
      expect(light.surfaceVariantColor.name, '--naki-shoal');
      expect(light.surfaceMutedColor.name, '--naki-hollow');
      expect(light.primaryColor.color, light.tide.color);
      expect(light.variables, isNot(contains('--naki-primary-color')));
      expect(light.variables, isNot(contains('--naki-border-color')));
    });

    test('theme fields set their role; component fields keep their own', () {
      final light = lightTokens(
        const NakiThemeData(
          colorSeed: ColorSeed(
            borderColor: Color('#111111'),
            mutedColor: Color('#222222'),
          ),
          component: ComponentScheme(
            dialogBackgroundColor: Color('#333333'),
          ),
        ),
      );

      expect(light.variables['--naki-edge'], '#111111');
      expect(light.variables['--naki-glyph-quiet'], '#222222');
      expect(light.variables['--naki-dialog-bg'], '#333333');
      expect(light.variables['--naki-float'], lightTokens().floatValue);
    });

    test('ColorSeed.tide re-seeds the palette; older seeds still win', () {
      const seed = ColorSeed(tide: Color('#0f766e'));
      final light = lightTokens(const NakiThemeData(colorSeed: seed));
      final dark = darkTokens(const NakiThemeData(colorSeed: seed));
      final palette = NakiPalette.seeded(tide: const Color('#0f766e'));

      expect(light.palette, palette);
      expect(dark.palette, palette);
      expect(
        light.variables['--naki-tide-40'],
        palette.tide[40].value,
      );

      final both = lightTokens(
        const NakiThemeData(
          colorSeed: ColorSeed(
            tide: Color('#0f766e'),
            primary: Color('#123456'),
          ),
        ),
      );
      expect(both.tideValue, '#123456');
      expect(both.palette, palette);
    });

    test('primary sets tide and, without tide, seeds the palette', () {
      final light = lightTokens(
        const NakiThemeData(
          colorSeed: ColorSeed(primary: Color('#2563eb')),
        ),
      );
      final named = lightTokens(
        const NakiThemeData(
          colorSeed: ColorSeed(primary: Color('rebeccapurple')),
        ),
      );

      expect(
        light.palette,
        NakiPalette.seeded(tide: const Color('#2563eb')),
      );
      expect(light.tideValue, '#2563eb');
      expect(named.palette, NakiPalette.standard);
    });
  });
}
