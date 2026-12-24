// The Slider fill reads its colour on each slider, so these tests compute
// styles in a browser: dart test -p chrome test/components/slider_fill_test.dart
@TestOn('browser')
library;

import 'package:jaspr/dom.dart';
import 'package:jaspr_test/client_test.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/src/styles/rules.dart';
import 'package:naki_ui/theme.dart';
import 'package:universal_web/web.dart' as web;

import '../theme/theme_tokens.dart';

web.CSSStyleDeclaration get _fill => web.window.getComputedStyle(
  web.document.querySelector('.naki-slider-active-track')!,
);

void main() {
  final styles = web.document.createElement('style');

  /// Puts [tokens]' variables on the root, with the slider rules.
  void inject([NakiThemeData theme = const NakiThemeData()]) {
    final variables = lightTokens(theme).variables.entries
        .map((entry) => '${entry.key}: ${entry.value};')
        .join(' ');

    styles.textContent = [
      ':root { $variables }',
      Rules.nakiSliderRules.toCss(),
    ].join('\n');
  }

  setUpAll(() => web.document.head!.append(styles));

  tearDownAll(() => styles.remove());

  testClient('the fill follows the thumb colour of its own slider', (
    tester,
  ) async {
    inject();
    tester.pumpComponent(
      Slider(
        id: 'fill',
        value: 40,
        onChange: (_) {},
        style: const SliderStyle(thumbColor: Color('#ff0000')),
      ),
    );

    expect(_fill.backgroundColor, 'rgb(255, 0, 0)');
  });

  testClient('fillColor colours the fill apart from the thumb', (
    tester,
  ) async {
    inject();
    tester.pumpComponent(
      Slider(
        id: 'fill',
        value: 40,
        onChange: (_) {},
        style: const SliderStyle(
          thumbColor: Color('#ff0000'),
          fillColor: Color('#00ff00'),
        ),
      ),
    );

    expect(_fill.backgroundColor, 'rgb(0, 255, 0)');
  });

  testClient('fillGradient paints the fill', (tester) async {
    inject();
    tester.pumpComponent(
      Slider(
        id: 'fill',
        value: 40,
        onChange: (_) {},
        style: const SliderStyle(
          fillGradient: LinearGradient(
            colors: [Color('#ff0000'), Color('#0000ff')],
          ),
        ),
      ),
    );

    expect(_fill.backgroundImage, startsWith('linear-gradient('));
  });

  testClient('a theme fill colours every slider', (tester) async {
    inject(
      const NakiThemeData(
        components: ComponentSchemes(
          slider: SliderScheme(fillColor: Color('#0000ff')),
        ),
      ),
    );
    tester.pumpComponent(Slider(id: 'fill', value: 40, onChange: (_) {}));

    expect(_fill.backgroundColor, 'rgb(0, 0, 255)');
  });

  testClient('Slider.thumbColor colours the fill as well as the thumb', (
    tester,
  ) async {
    inject();
    tester.pumpComponent(
      Slider(
        id: 'fill',
        value: 40,
        onChange: (_) {},
        thumbColor: const Color('#ff0000'),
      ),
    );

    expect(_fill.backgroundColor, 'rgb(255, 0, 0)');
  });
}
