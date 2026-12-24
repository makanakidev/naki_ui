// Thumb icons sit on the Switch thumb and slide with it. Layout needs a
// browser: dart test -p chrome test/components/switch_icon_test.dart
@TestOn('browser')
library;

import 'package:jaspr/dom.dart';
import 'package:jaspr_test/client_test.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/src/styles/rules.dart';
import 'package:naki_ui/theme.dart' show Dim, SwitchStyle;
import 'package:universal_web/web.dart' as web;

import '../theme/theme_tokens.dart';

/// Waits past the thumb's 0.2s slide so layout reads its resting place.
Future<void> _settle() =>
    Future<void>.delayed(const Duration(milliseconds: 350));

web.HTMLElement _element(String selector) =>
    web.document.querySelector(selector)! as web.HTMLElement;

/// The input's `::before` thumb box, from the track's content box and the
/// thumb's computed size.
({double left, double top, double size}) _thumb(bool active) {
  final input = _element('input.naki-switch');
  final rect = input.getBoundingClientRect();
  final style = web.window.getComputedStyle(input);
  final thumb = web.window.getComputedStyle(input, '::before');

  double px(String value) => double.parse(value.replaceAll('px', ''));

  final inset = px(style.borderLeftWidth) + px(style.paddingLeft);
  final size = px(thumb.width);
  final contentWidth = rect.width - 2 * inset;

  return (
    left: rect.left + inset + (active ? contentWidth - size : 0),
    top: rect.top + (rect.height - px(thumb.height)) / 2,
    size: size,
  );
}

void main() {
  final styles = web.document.createElement('style');

  setUpAll(() {
    final variables = lightTokens().variables.entries
        .map((entry) => '${entry.key}: ${entry.value};')
        .join(' ');

    styles.textContent = [
      ':root { $variables }',
      ...[
        ...Rules.nakiFoundationRules,
        Rules.nakiSwitchRules,
      ].map((StyleRule rule) => rule.toCss()),
    ].join('\n');

    web.document.head!.append(styles);
  });

  tearDownAll(() => styles.remove());

  for (final active in [false, true]) {
    testClient('the icon sits on the thumb while ${active ? '' : 'in'}active', (
      tester,
    ) async {
      tester.pumpComponent(
        Switch(
          isActive: active,
          activeIcon: MaterialSymbols.icon_dark_mode,
          inactiveIcon: MaterialSymbols.icon_light_mode,
          onChange: (_) {},
        ),
      );
      await _settle();

      final slot = _element('.naki-switch__icon-slot').getBoundingClientRect();
      final thumb = _thumb(active);

      expect(slot.left, closeTo(thumb.left, 0.5));
      expect(slot.top, closeTo(thumb.top, 0.5));
      expect(slot.width, closeTo(thumb.size, 0.5));

      // Icon switches use the M3 track, thumb and icon sizes.
      final input = _element('input.naki-switch').getBoundingClientRect();
      expect([input.width, input.height], [52, 32]);
      expect(thumb.size, 24);

      // The thumb sits 4px inside the track, at the start or the end.
      expect(thumb.top - input.top, closeTo(4, 0.5));
      expect(thumb.left - input.left, closeTo(active ? 24 : 4, 0.5));
      expect(
        _element('.naki-switch__icon svg').getBoundingClientRect().width,
        18,
      );

      String opacity(String state) =>
          web.window.getComputedStyle(_element('[data-state=$state]')).opacity;

      expect(opacity('active'), active ? '1' : '0');
      expect(opacity('inactive'), active ? '0' : '1');
    });
  }

  testClient('the icon follows the thumb when toggled', (tester) async {
    tester.pumpComponent(
      Switch(
        activeIcon: MaterialSymbols.icon_dark_mode,
        onChange: (_) {},
      ),
    );
    await _settle();

    final input = _element('input.naki-switch') as web.HTMLInputElement;
    final before = _element('.naki-switch__icon-slot').getBoundingClientRect();

    input.click();
    await _settle();

    final after = _element('.naki-switch__icon-slot').getBoundingClientRect();
    expect(after.left, closeTo(_thumb(true).left, 0.5));
    expect(after.left, greaterThan(before.left));

    // The layer ignores pointers, so the input still takes the click.
    expect(input.checked, isTrue);
  });

  testClient('a switch without icons renders the bare input', (tester) async {
    tester.pumpComponent(Switch(onChange: (_) {}));
    await _settle();

    expect(web.document.querySelector('.naki-switch__control'), isNull);
    expect(_thumb(false).size, 14);
    expect(
      web.document.querySelector('naki-switch > input.naki-switch'),
      isNotNull,
    );
  });

  testClient('the border takes the inactive colour', (tester) async {
    tester.pumpComponent(
      Switch(
        style: const SwitchStyle(inactiveColor: Color('#ff0000')),
        onChange: (_) {},
      ),
    );
    await _settle();

    final style = web.window.getComputedStyle(_element('input.naki-switch'));

    expect(style.borderTopColor, 'rgb(255, 0, 0)');
  });

  testClient('focus keeps the border in the switch colour', (tester) async {
    tester.pumpComponent(
      Switch(
        style: const SwitchStyle(inactiveColor: Color('#ff0000')),
        onChange: (_) {},
      ),
    );
    await _settle();

    final input = _element('input.naki-switch')..focus();
    final style = web.window.getComputedStyle(input);

    expect(web.document.activeElement, input);
    expect(style.borderTopColor, 'rgb(255, 0, 0)');
  });

  testClient('a height scales the track from its 24px default', (
    tester,
  ) async {
    tester.pumpComponent(
      Switch(
        style: const SwitchStyle(height: Dim.px(48)),
        onChange: (_) {},
      ),
    );
    await _settle();

    final track = web.window.getComputedStyle(_element('input.naki-switch'));

    expect(track.height, '48px');
    expect(track.width, '80px');
    expect(track.paddingTop, '10px');
  });

  testClient('a height scales the icon track and its glyphs', (tester) async {
    tester.pumpComponent(
      Switch(
        activeIcon: MaterialSymbols.icon_dark_mode,
        inactiveIcon: MaterialSymbols.icon_light_mode,
        style: const SwitchStyle(height: Dim.px(48)),
        onChange: (_) {},
      ),
    );
    await _settle();

    final track = web.window.getComputedStyle(_element('input.naki-switch'));
    final glyph = _element('.naki-switch__icon .naki-icon');

    expect(track.height, '64px');
    expect(track.width, '104px');
    expect(glyph.getBoundingClientRect().width, 36);
  });
}
