@TestOn('vm')
library;

import 'package:jaspr/dom.dart';
import 'package:jaspr_test/jaspr_test.dart';
import 'package:naki_ui/framework.dart';
import 'package:naki_ui/src/theme/palette.dart';
import 'package:naki_ui/src/theme/theme_data.dart';
import 'package:naki_ui/src/theme/token_steps.dart';
import 'package:naki_ui/src/theme/tokens.dart';
import 'package:naki_ui/theme.dart';

import 'theme_tokens.dart';

void main() {
  group('Theme data & schemes', () {
    test('LightThemeData and DarkThemeData expose expected color schemes', () {
      final light = lightTokens();
      final dark = darkTokens();

      expect(light.colorScheme, 'light');
      expect(dark.colorScheme, 'dark');
    });

    test(
      'ColorSeed overrides primary color and supports copyWith/equality',
      () {
        const base = ColorSeed(primary: Color('#0f766e'));
        final updated = base.copyWith(secondary: const Color('#14b8a6'));
        final light = lightTokens(const NakiThemeData(colorSeed: base));

        expect(light.tideValue, isNot(lightTokens().tideValue));
        expect(updated.primary, const Color('#0f766e'));
        expect(updated.secondary, const Color('#14b8a6'));
        expect(base == base.copyWith(), isTrue);
        expect(base == updated, isFalse);
      },
    );

    test('scheme copyWith and value equality behave consistently', () {
      const spacing = SpacingScheme(paddingSm: Dim.px(8));
      expect(spacing == spacing.copyWith(), isTrue);
      expect(spacing == spacing.copyWith(paddingMd: const Dim.px(16)), isFalse);

      const radius = RadiusScheme(radiusMd: Dim.px(10));
      expect(radius == radius.copyWith(), isTrue);
      expect(radius == radius.copyWith(radiusLg: const Dim.px(20)), isFalse);

      const borders = BorderScheme(borderWidth: Dim.px(1));
      expect(borders == borders.copyWith(), isTrue);
      expect(
        borders == borders.copyWith(focusBorderWidth: const Dim.px(2)),
        isFalse,
      );

      const elevation = ElevationScheme(shadowColor: Color('#000000'));
      expect(elevation == elevation.copyWith(), isTrue);
      expect(
        elevation == elevation.copyWith(smallShadowColor: const Color('#111')),
        isFalse,
      );

      const calendar = CalendarScheme(cellSize: Dim.px(36));
      expect(calendar == calendar.copyWith(), isTrue);
      expect(
        calendar == calendar.copyWith(dateFontSize: const Dim.px(13)),
        isFalse,
      );
    });

    test('custom styles map is merged into theme variables', () {
      final light = lightTokens(
        const NakiThemeData(styles: {'--custom-gap': '12px'}),
      );
      expect(light.variables['--custom-gap'], '12px');
    });

    test('ThemeConfig provides sensible defaults', () {
      const config = ThemeConfig();
      expect(config.initialMode, ThemeMode.system);
      expect(config.cacheThemeMode, isFalse);
      expect(config.styles, isEmpty);
      expect(ThemeConfig.defaultStyles, isNotEmpty);
    });
  });

  group('NakiThemeProvider', () {
    testComponents('propagates mode, brightness, and custom tokens', (
      tester,
    ) async {
      Brightness? activeBrightness;
      ThemeMode? activeMode;
      Tokens? activeTokens;

      tester.pumpComponent(
        NakiThemeProvider.fromConfig(
          configuration: const ThemeConfig(
            initialMode: ThemeMode.dark,
            darkTheme: NakiThemeData(
              colorSeed: ColorSeed(primary: Color('#22d3ee')),
            ),
          ),
          builder: (context) {
            activeBrightness = NakiThemeProvider.brightnessOf(context);
            activeMode = NakiThemeProvider.modeOf(context);
            activeTokens = NakiThemeProvider.tokensOf(context);
            return const div([]);
          },
        ),
      );
      await tester.pump();

      expect(activeBrightness, Brightness.dark);
      expect(activeMode, ThemeMode.dark);
      expect(activeTokens, isNotNull);
      expect(
        (activeTokens! as ThemedTokens).theme.colorSeed?.primary,
        const Color('#22d3ee'),
      );
    });

    test(
      'new spacing, radius, elevation, and component tokens customize cleanly',
      () {
        final light = lightTokens(
          const NakiThemeData(
            spacing: SpacingScheme(
              paddingXs: Dim.px(6),
              marginXs: Dim.px(6),
            ),
            radius: RadiusScheme(
              radiusXs: Dim.px(3),
              radiusFull: Dim.px(50),
            ),
            elevation: ElevationScheme(
              cardShadow: '0 2px 4px rgba(0,0,0,0.2)',
              appbarShadow: 'none',
            ),
            component: ComponentScheme(
              disabledOpacity: 0.45,
              barrierBlur: Dim.px(12),
              appbarGlassBlur: Dim.px(16),
              dialogGlassBlur: Dim.px(24),
              cardBorderRadius: Dim.px(20),
              checkboxSize: Dim.px(20),
              switchActiveColor: Color('#16a34a'),
              switchInactiveColor: Color('#94a3b8'),
              spinnerGlassBlur: Dim.px(10),
              bottomSheetHandleColor: Color('#334155'),
            ),
          ),
        );

        expect(light.variables['--naki-pace-8'], '6px');
        expect(light.variables, isNot(contains('--naki-padding-xs')));
        expect(light.variables['--naki-round-crisp'], '3px');
        expect(light.variables['--naki-round-pill'], '50px');
        expect(
          light.variables['--naki-card-shadow'],
          '0 2px 4px rgba(0,0,0,0.2)',
        );
        expect(light.variables['--naki-appbar-shadow'], 'none');
        expect(light.variables['--naki-disabled-opacity'], '0.45');
        expect(light.variables['--naki-barrier-blur'], '12px');
        expect(light.variables['--naki-appbar-glass-blur'], '16px');
        expect(light.variables['--naki-dialog-glass-blur'], '24px');
        expect(light.variables['--naki-card-border-radius'], '20px');
        expect(light.variables['--naki-checkbox-size'], '20px');
        expect(light.variables['--naki-switch-active-color'], '#16a34a');
        expect(light.variables['--naki-switch-inactive-color'], '#94a3b8');
        expect(light.variables['--naki-switch-thumb-color'], 'currentcolor');
        expect(light.variables['--naki-spinner-glass-blur'], '10px');
        expect(light.variables['--naki-bottom-sheet-handle-color'], '#334155');
      },
    );
  });

  group('NakiThemeData', () {
    test('compares by value and copies with changes', () {
      const theme = NakiThemeData(
        colorSeed: ColorSeed(primary: Color('#2563eb')),
        styles: {'--naki-x': '1px'},
      );

      expect(
        theme,
        const NakiThemeData(
          colorSeed: ColorSeed(primary: Color('#2563eb')),
          styles: {'--naki-x': '1px'},
        ),
      );
      expect(
        theme.hashCode,
        NakiThemeData(
          colorSeed: theme.colorSeed,
          styles: {...?theme.styles},
        ).hashCode,
      );
      expect(
        theme.copyWith(styles: {'--naki-x': '2px'}).styles,
        {'--naki-x': '2px'},
      );
      expect(theme.copyWith().colorSeed, theme.colorSeed);
    });

    test('dark mode reuses the theme, seeding the palette only', () {
      const theme = NakiThemeData(
        colorSeed: ColorSeed(primary: Color('#2563eb')),
      );
      final dark = const ThemeConfig(theme: theme).darkTokens;

      expect(
        dark.tideValue,
        NakiPalette.seeded(tide: const Color('#2563eb')).tide.reference(80),
      );
      expect(const ThemeConfig(theme: theme).lightTokens.tideValue, '#2563eb');
    });

    test('a dark theme sets dark mode exactly', () {
      final dark = const ThemeConfig(
        theme: NakiThemeData(colorSeed: ColorSeed(primary: Color('#2563eb'))),
        darkTheme: NakiThemeData(
          colorSeed: ColorSeed(primary: Color('#60a5fa')),
        ),
      ).darkTokens;

      expect(dark.tideValue, '#60a5fa');
      expect(dark.colorScheme, 'dark');
    });

    test('a dark theme takes the fields it leaves unset from theme', () {
      const theme = NakiThemeData(
        colorSeed: ColorSeed(primary: Color('#2563eb')),
        typography: TypographyScheme(fontFamily: ['Inter']),
        styles: {'--brand-a': '1', '--brand-b': '1'},
      );

      final dark = const ThemeConfig(
        theme: theme,
        darkTheme: NakiThemeData(
          radius: RadiusScheme(radiusSm: Dim.px(2)),
          styles: {'--brand-b': '2'},
        ),
      ).darkTokens;

      final reused = const ThemeConfig(theme: theme).darkTokens;

      expect(dark.fontFamily.value, contains('Inter'));
      expect(dark.fontFamily.value, reused.fontFamily.value);

      // The light seed only seeds the palette, as with no dark theme
      expect(dark.tideValue, reused.tideValue);
      expect(dark.tideValue, isNot('#2563eb'));

      expect(dark.variables['--brand-a'], '1');
      expect(dark.variables['--brand-b'], '2');
    });

    test('deprecated theme fields still theme the app', () {
      const config = ThemeConfig(
        // ignore: deprecated_member_use_from_same_package
        lightThemeData: LightThemeData(
          colorSeed: ColorSeed(primary: Color('#123456')),
        ),
      );

      expect(config.lightTokens.tideValue, '#123456');
    });

    test('values shared by both modes are declared once on :root', () {
      final rules = modeStyleRules(
        const ThemeConfig().lightTokens,
        const ThemeConfig().darkTokens,
      ).map((rule) => rule.toCss()).toList();

      final [root, light, ...] = rules;

      expect(root, startsWith(':root {'));
      expect(root, contains('--naki-pace-8:'));
      expect(root, isNot(contains('--naki-tide:')));
      expect(light, isNot(contains('--naki-pace-8:')));
      expect(light, contains('--naki-tide:'));

      // type roles read only shared steps, even through another role
      expect(root, contains('--naki-type-prose-size:'));
      expect(root, contains('--naki-font-size-input:'));
      expect(light, isNot(contains('--naki-type-prose-size:')));

      // a :root value never reads a variable that changes with the mode
      final declared = {
        for (final match in RegExp(r'(--[\w-]+):').allMatches(root)) match[1],
      };
      final reads = {
        for (final match in RegExp(r'var\((--[\w-]+)').allMatches(root))
          match[1],
      };
      expect(declared.containsAll(reads), isTrue);
    });
  });

  group('component sizes and fills', () {
    test('leave the fallback variables unwritten by default', () {
      final variables = lightTokens().variables;

      expect(variables, isNot(contains('--naki-slider-fill')));
      expect(variables, isNot(contains('--naki-card-glass-tint')));
      expect(variables, isNot(contains('--naki-codeblock-font-size')));
      expect(variables['--naki-switch-height'], '24px');
    });

    test('write each one a theme sets', () {
      final variables = lightTokens(
        const NakiThemeData(
          typography: TypographyScheme(
            codeFontFamily: ['JetBrains Mono', 'monospace'],
          ),
          components: ComponentSchemes(
            slider: SliderScheme(fillColor: Color('#ff0000')),
            switchBox: SwitchScheme(height: Dim.px(32)),
            codeBlock: CodeBlockScheme(fontSize: Dim.px(12)),
            card: CardScheme(glassTint: 60),
          ),
        ),
      ).variables;

      expect(variables['--naki-slider-fill'], '#ff0000');
      expect(variables['--naki-switch-height'], '32px');
      expect(variables['--naki-codeblock-font-size'], '12px');
      expect(variables['--naki-card-glass-tint'], '60%');
      expect(variables['--naki-face-code'], contains('"JetBrains Mono"'));
    });

    test('a slider gradient wins over its fill colour', () {
      final variables = lightTokens(
        const NakiThemeData(
          components: ComponentSchemes(
            slider: SliderScheme(
              fillColor: Color('#ff0000'),
              fillGradient: LinearGradient(
                colors: [Color('#ff0000'), Color('#0000ff')],
              ),
            ),
          ),
        ),
      ).variables;

      expect(variables['--naki-slider-fill'], startsWith('linear-gradient('));
    });
  });
}
