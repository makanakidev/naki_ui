@TestOn('vm')
library;

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_test/jaspr_test.dart';
import 'package:naki_ui/framework.dart';
import 'package:naki_ui/src/styles/rules.dart' show StyleRules;
import 'package:naki_ui/src/theme/theme_data.dart'
    show ThemeConfigTokens, modeStyleRules, seedStyleRules;
import 'package:naki_ui/src/theme/tokens.dart';
import 'package:naki_ui/theme.dart';

const _teal = ColorSeed(tide: Color('#0f766e'));

const _config = ThemeConfig(
  initialMode: ThemeMode.light,
  theme: NakiThemeData(
    colorSeed: ColorSeed(primary: Color('#2563eb')),
    radius: RadiusScheme(radiusSm: Dim.px(2)),
  ),
);

String _css(ColorSeed seed, [ThemeConfig? config]) => seedStyleRules(
  seed,
  config,
).rules.map((rule) => rule.toCss()).join('\n');

void main() {
  group('nested NakiThemeProvider', () {
    /// Pumps [nested] in an app theme and returns the tokens it provides.
    Future<Tokens> tokensIn(
      ComponentTester tester,
      Component Function(ComponentBuilder builder) nested,
    ) async {
      late Tokens tokens;

      tester.pumpComponent(
        NakiThemeProvider.fromConfig(
          configuration: _config,
          builder: (_) => nested((context) {
            tokens = NakiThemeProvider.tokensOf(context);
            return const div([]);
          }),
        ),
      );
      await tester.pump();

      return tokens;
    }

    testComponents('keeps the theme around it', (tester) async {
      final tokens = await tokensIn(
        tester,
        (builder) => NakiThemeProvider(mode: ThemeMode.dark, builder: builder),
      );

      expect(tokens.colorScheme, 'dark');
      expect(tokens.tideValue, _config.darkTokens.tideValue);
      expect(tokens.radiusSm.value, _config.darkTokens.radiusSm.value);
    });

    testComponents('replaces only the colours with colorSeed', (tester) async {
      final tokens = await tokensIn(
        tester,
        (builder) => NakiThemeProvider(
          mode: ThemeMode.light,
          colorSeed: _teal,
          builder: builder,
        ),
      );

      expect(tokens.tideValue, _teal.palette.tide.reference(40));
      expect(tokens.radiusSm.value, _config.lightTokens.radiusSm.value);
    });

    testComponents('hands its seed down to the providers inside it', (
      tester,
    ) async {
      final tokens = await tokensIn(
        tester,
        (builder) => NakiThemeProvider(
          mode: ThemeMode.light,
          colorSeed: _teal,
          builder: (_) => NakiThemeProvider(
            mode: ThemeMode.dark,
            builder: builder,
          ),
        ),
      );

      expect(tokens.tideValue, _teal.palette.tide.reference(80));
    });
  });

  testComponents('a nested provider leaves the page theme in place', (
    tester,
  ) async {
    tester.pumpComponent(
      NakiThemeProvider.fromConfig(
        configuration: _config,
        builder: (_) => NakiThemeProvider(
          mode: ThemeMode.dark,
          builder: (_) => const div([]),
        ),
      ),
    );
    await tester.pump();

    final themes = find.byComponentPredicate(
      (component) => component is StyleRules && component.id == 'naki-tokens',
    );

    expect(themes, findsOneComponent);
  });

  group('seedStyleRules', () {
    test('declares the family steps and the roles drawn from them', () {
      final css = _css(_teal);
      final tide = _teal.palette.tide;

      expect(css, contains('${tide.variable(40)}: ${tide[40].value}'));
      expect(css, contains('--naki-tide: ${tide.reference(40)}'));
      expect(css, contains('--naki-tide: ${tide.reference(80)}'));
    });

    test('a mode class does not redeclare the family steps', () {
      final [root, light, _, dark, _] = modeStyleRules(
        const ThemeConfig().lightTokens,
        const ThemeConfig().darkTokens,
      ).map((rule) => rule.toCss()).toList();

      final step = RegExp(r'--naki-(tide|mist|ember|moss|honey)-\d+: ');

      // tide-80 is read in dark mode only
      expect(root, contains('--naki-tide-80: '));
      expect(light, isNot(contains(step)));
      expect(dark, isNot(contains(step)));
    });

    test('leaves out what a seed does not change', () {
      final css = _css(_teal, _config);

      expect(css, isNot(contains('--naki-pace-')));
      expect(css, isNot(contains('--naki-radius-sm:')));
      expect(css, isNot(contains('\n  color-scheme:')));
    });

    test('unsets the exact colours of the theme around it', () {
      const config = ThemeConfig(
        theme: NakiThemeData(
          colorSeed: ColorSeed(disabledColor: Color('#123456')),
        ),
      );

      final css = _css(_teal, config);

      expect(css, contains('--naki-dormant:'));
      expect(css, isNot(contains('#123456')));
    });

    test('redeclares the :root values that read a seeded colour', () {
      // The same exact colour in both modes puts tide, and all that
      // reads only tide, on :root, where var() resolves to that colour.
      const exact = NakiThemeData(
        colorSeed: ColorSeed(primary: Color('#2563eb')),
      );
      const config = ThemeConfig(theme: exact, darkTheme: exact);

      final root = modeStyleRules(
        config.lightTokens,
        config.darkTokens,
      ).first.toCss();

      final reader = RegExp(
        r'(--[\w-]+): var\(--naki-tide\b[^-]',
      ).firstMatch(root)![1]!;

      expect(root, contains('--naki-tide: #2563eb'));
      expect(_css(_teal, config), contains('$reader:'));
    });

    test('shares a class between equal seeds only', () {
      expect(
        seedStyleRules(_teal, null).className,
        seedStyleRules(const ColorSeed(tide: Color('#0f766e')), null).className,
      );
      expect(
        seedStyleRules(_teal, null).className,
        isNot(
          seedStyleRules(
            const ColorSeed(tide: Color('#be123c')),
            null,
          ).className,
        ),
      );
    });
  });
}
