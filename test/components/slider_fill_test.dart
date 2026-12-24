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

  // NakiApp loads this script in the head; these tests render without one
  final script = web.document.createElement('script') as web.HTMLScriptElement
    // the test server serves packages beside test/, under its own prefix
    ..src =
        '${web.window.location.pathname.split('/test/').first}'
        '/packages/naki_ui/src/utilities/scripts/slider.min.js';

  setUpAll(() async {
    web.document.head!.append(styles);

    final loaded = web.EventStreamProviders.loadEvent.forTarget(script).first;
    web.document.head!.append(script);
    await loaded.timeout(const Duration(seconds: 5));
  });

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

  testClient('the fill follows the thumb without onChange', (tester) async {
    inject();
    tester.pumpComponent(
      const Slider(id: 'fill', value: 0, width: Dim.px(200)),
    );

    final track =
        web.document.querySelector('.naki-slider-active-track')!
            as web.HTMLElement;
    final before = track.getBoundingClientRect().width;

    (web.document.querySelector('input')! as web.HTMLInputElement).value = '80';
    web.document
        .querySelector('input')!
        .dispatchEvent(web.Event('input', web.EventInit(bubbles: true)));
    await pumpEventQueue();

    expect(track.getBoundingClientRect().width, greaterThan(before + 100));
  });

  testClient('the value indicator follows the thumb without onChange', (
    tester,
  ) async {
    inject();
    tester.pumpComponent(
      const Slider(
        id: 'fill',
        value: 0,
        width: Dim.px(200),
        showValueIndicator: true,
      ),
    );

    final tooltip = web.document.querySelector('.slider-tooltip')!;
    final input = web.document.querySelector('input')! as web.HTMLInputElement;
    final before = (tooltip as web.HTMLElement).style.left;

    input.value = '80';
    input.dispatchEvent(web.Event('input', web.EventInit(bubbles: true)));
    await pumpEventQueue();

    expect(tooltip.textContent, '80');
    expect(tooltip.style.left, isNot(before));
  });

  group('the value indicator', () {
    web.CSSStyleDeclaration tooltip() => web.window.getComputedStyle(
      web.document.querySelector('.slider-tooltip')!,
    );

    testClient('keeps its size at the default thumb', (tester) async {
      inject();
      tester.pumpComponent(
        const Slider(id: 'fill', value: 40, showValueIndicator: true),
      );

      expect(tooltip().minHeight, '29px');
      expect(tooltip().padding, '7px');
      expect(tooltip().fontSize, '12px');
    });

    testClient('grows with a larger thumb', (tester) async {
      inject();
      tester.pumpComponent(
        const Slider(
          id: 'fill',
          value: 40,
          showValueIndicator: true,
          height: Dim.px(40),
        ),
      );

      expect(tooltip().minHeight, '58px');
      expect(tooltip().padding, '14px');
      expect(tooltip().fontSize, '24px');
    });

    testClient('stays readable with a smaller thumb', (tester) async {
      inject();
      tester.pumpComponent(
        const Slider(
          id: 'fill',
          value: 40,
          showValueIndicator: true,
          height: Dim.px(10),
        ),
      );

      expect(tooltip().minHeight, '29px');
      expect(tooltip().fontSize, '12px');
    });
  });

  group('step dots', () {
    List<web.Element> dots() {
      final found = web.document.querySelectorAll('.naki-slider-step');
      return [
        for (var i = 0; i < found.length; i++) found.item(i)! as web.Element,
      ];
    }

    testClient('one at each division and at both ends', (tester) async {
      inject();
      tester.pumpComponent(
        const Slider(id: 'fill', value: 50, divisions: 4, showSteps: true),
      );

      expect(dots(), hasLength(5));
    });

    testClient('none by default, or without divisions', (
      tester,
    ) async {
      inject();
      tester.pumpComponent(
        const Column(
          children: [
            Slider(id: 'a', value: 50, showSteps: true),
            Slider(id: 'b', value: 50, divisions: 4),
          ],
        ),
      );

      expect(dots(), isEmpty);
    });

    testClient('the middle dot sits under the thumb at the middle value', (
      tester,
    ) async {
      inject();
      tester.pumpComponent(
        const Slider(
          id: 'fill',
          value: 50,
          divisions: 4,
          showSteps: true,
          width: Dim.px(200),
        ),
      );

      final slider = web.document
          .querySelector('naki-slider')!
          .getBoundingClientRect();
      final dot = dots()[2].getBoundingClientRect();

      // the thumb's centre travels from half a thumb (10px) in at each end
      final thumbCentre = slider.left + 10 + (200 - 20) * 0.5;
      expect(dot.left + dot.width / 2, closeTo(thumbCentre, 0.5));
    });
  });
}
