// dart test -p chrome test/theme/nested_theme_browser_test.dart
@TestOn('browser')
library;

import 'package:jaspr/dom.dart' show Color, div;
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_test/client_test.dart';
import 'package:naki_ui/framework.dart' show ThemeMode;
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/src/theme/palette.dart' show NakiPalette;
import 'package:naki_ui/theme.dart';
import 'package:universal_web/web.dart' as web;

const _teal = ColorSeed(tide: Color('#0f766e'));
const _rose = ColorSeed(tide: Color('#be123c'));

Future<void> _settle() =>
    Future<void>.delayed(const Duration(milliseconds: 50));

web.HTMLElement get _root => web.document.documentElement! as web.HTMLElement;

String _variable(String name, String selector) => web.window
    .getComputedStyle(web.document.querySelector(selector)!)
    .getPropertyValue(name)
    .trim();

/// The hex colour `--naki-tide` resolves to on [selector]'s element.
String _tide(String selector) => _variable('--naki-tide', selector);

Component _probe(String id) => div(id: id, const []);

void main() {
  tearDown(() => _root.className = '');

  group('NakiThemeProvider.colorSeed', () {
    testClient('colours its subtree only', (tester) async {
      tester.pumpComponent(
        NakiThemeProvider.fromConfig(
          configuration: const ThemeConfig(initialMode: ThemeMode.light),
          builder: (_) => div([
            _probe('page'),
            NakiThemeProvider(
              mode: ThemeMode.light,
              colorSeed: _teal,
              builder: (_) => div(id: 'teal', [
                NakiThemeProvider(
                  mode: ThemeMode.dark,
                  builder: (_) => _probe('inner'),
                ),
              ]),
            ),
            NakiThemeProvider(
              mode: ThemeMode.dark,
              colorSeed: _rose,
              builder: (_) => _probe('rose'),
            ),
          ]),
        ),
      );
      await _settle();

      expect(_tide('#page'), NakiPalette.standard.tide[40].value);
      expect(_tide('#teal'), _teal.palette.tide[40].value);
      expect(_tide('#rose'), _rose.palette.tide[80].value);

      // a provider inside keeps the seed in its own mode
      expect(_tide('#inner'), _teal.palette.tide[80].value);
    });

    testClient('changes without remounting the subtree', (tester) async {
      late _SeedHarnessState harness;

      tester.pumpComponent(_SeedHarness(onReady: (state) => harness = state));
      await _settle();

      final box = web.document.querySelector('#box');
      expect(_tide('#box'), NakiPalette.standard.tide[40].value);

      for (final seed in [_teal, _rose]) {
        harness.seed = seed;
        await _settle();

        expect(_tide('#box'), seed.palette.tide[40].value);
        expect(web.document.querySelector('#box'), same(box));
      }

      harness.seed = null;
      await _settle();

      expect(_tide('#box'), NakiPalette.standard.tide[40].value);
      expect(web.document.querySelector('#box'), same(box));
    });
  });

  group('a nested NakiThemeProvider', () {
    testClient('leaves the page mode alone', (tester) async {
      late BuildContext nested;

      tester.pumpComponent(
        NakiThemeProvider.fromConfig(
          configuration: const ThemeConfig(initialMode: ThemeMode.light),
          builder: (_) => NakiThemeProvider(
            mode: ThemeMode.light,
            builder: (context) {
              nested = context;
              return _probe('nested');
            },
          ),
        ),
      );
      await _settle();

      NakiThemeProvider.setMode(nested, ThemeMode.dark);
      await _settle();

      expect(
        web.document.querySelector('#nested')!.className,
        contains('naki-dark-mode'),
      );
      expect(_root.className, isNot(contains('naki-dark-mode')));
    });
  });
}

/// Changes the seed of a nested provider in place.
class _SeedHarness extends StatefulComponent {
  final void Function(_SeedHarnessState) onReady;

  const _SeedHarness({required this.onReady});

  @override
  State<_SeedHarness> createState() => _SeedHarnessState();
}

class _SeedHarnessState extends State<_SeedHarness> {
  ColorSeed? _seed;

  set seed(ColorSeed? value) => setState(() => _seed = value);

  @override
  void initState() {
    super.initState();
    component.onReady(this);
  }

  @override
  Component build(BuildContext context) => NakiApp(
    themeMode: ThemeMode.light,
    home: NakiThemeProvider(
      mode: ThemeMode.light,
      colorSeed: _seed,
      builder: (_) => _probe('box'),
    ),
  );
}
