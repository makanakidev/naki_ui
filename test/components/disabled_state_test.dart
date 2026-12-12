// Disabled components draw content at on-surface 38%, containers
// and field outlines at on-surface 12%, no element opacity. Computed colors
// need a browser: dart test -p chrome test/components/disabled_state_test.dart
@TestOn('browser')
library;

import 'package:jaspr/dom.dart';
import 'package:jaspr_test/client_test.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/src/styles/rules.dart';
import 'package:naki_ui/src/theme/tokens.dart';
import 'package:naki_ui/theme.dart';
import 'package:universal_web/web.dart' as web;

/// The computed color of on-surface ([Tokens.baseTextColorValue]) at
/// [percent], read from a probe so the format matches the browser's.
String _onSurfaceAt(String onSurface, int percent) {
  final probe = web.document.createElement('div') as web.HTMLElement;
  probe.style.color = 'color-mix(in srgb, $onSurface $percent%, transparent)';
  web.document.body!.append(probe);
  final color = web.window.getComputedStyle(probe).color;
  probe.remove();
  return color;
}

web.CSSStyleDeclaration _style(String selector) => web.window.getComputedStyle(
  web.document.querySelector(selector)!,
);

void main() {
  final styles = web.document.createElement('style');

  void loadTheme(Tokens theme) {
    final variables = theme.variables.entries
        .map((entry) => '${entry.key}: ${entry.value};')
        .join(' ');

    styles.textContent = [
      ':root { $variables }',
      ...[
        ...Rules.nakiFoundationRules,
        Rules.nakiButtonRules,
        Rules.nakiInputRules,
        Rules.nakiSwitchRules,
        Rules.nakiSliderRules,
      ].map((StyleRule rule) => rule.toCss()),
    ].join('\n');
  }

  setUpAll(() => web.document.head!.append(styles));

  tearDownAll(() => styles.remove());

  for (final theme in <Tokens>[const LightThemeData(), const DarkThemeData()]) {
    group('${theme.colorScheme} theme', () {
      setUp(() => loadTheme(theme));

      testClient('a disabled Button takes M3 disabled colors', (tester) async {
        tester.pumpComponent(
          Button(disabled: true, onTap: () {}, child: const NakiText('Save')),
        );

        final button = _style('.naki-button');

        expect(button.opacity, '1');
        expect(button.color, _onSurfaceAt(theme.baseTextColorValue, 38));
        expect(
          button.backgroundColor,
          _onSurfaceAt(theme.baseTextColorValue, 12),
        );
      });

      testClient('a disabled TextField dims its text and outline', (
        tester,
      ) async {
        tester.pumpComponent(
          TextField(id: 'name', type: InputType.text, disable: true),
        );

        final input = _style('input');

        expect(input.opacity, '1');
        expect(input.color, _onSurfaceAt(theme.baseTextColorValue, 38));
        expect(
          input.borderTopColor,
          _onSurfaceAt(theme.baseTextColorValue, 12),
        );
      });

      testClient('a disabled Switch keeps a solid thumb on a 12% track', (
        tester,
      ) async {
        tester.pumpComponent(Switch(disabled: true, onChange: (_) {}));

        final track = _style('.naki-switch');
        final thumb = web.window.getComputedStyle(
          web.document.querySelector('.naki-switch')!,
          '::before',
        );

        expect(track.opacity, '1');
        expect(
          track.backgroundColor,
          _onSurfaceAt(theme.baseTextColorValue, 12),
        );
        expect(
          thumb.backgroundColor,
          _onSurfaceAt(theme.baseTextColorValue, 38),
        );
      });

      testClient('a checked Switch outlines its track in the thumb color', (
        tester,
      ) async {
        tester.pumpComponent(Switch(isActive: true, onChange: (_) {}));

        final track = _style('.naki-switch');

        expect(track.borderTopColor, track.color);
        expect(
          track.borderTopColor,
          isNot(_onSurfaceAt(theme.borderColorValue, 100)),
        );
      });

      testClient('a checked, disabled Switch keeps a 38% outline', (
        tester,
      ) async {
        tester.pumpComponent(
          Switch(isActive: true, disabled: true, onChange: (_) {}),
        );

        expect(
          _style('.naki-switch').borderTopColor,
          _onSurfaceAt(theme.baseTextColorValue, 38),
        );
      });

      testClient('a disabled Slider dims its active track', (tester) async {
        tester.pumpComponent(
          Slider(id: 'level', value: 40, enable: false, onChange: (_) {}),
        );

        expect(
          _style('.naki-slider-active-track').backgroundColor,
          _onSurfaceAt(theme.baseTextColorValue, 38),
        );
      });
    });
  }
}
