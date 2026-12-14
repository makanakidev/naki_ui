@TestOn('browser')
library;

import 'dart:js_interop';

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart' hide Element;
import 'package:jaspr_test/client_test.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/src/styles/css.dart';
import 'package:naki_ui/src/styles/rules.dart';
import 'package:naki_ui/src/utilities/enums/index.dart';
import 'package:universal_web/web.dart' as web;

Future<void> _settle() =>
    Future<void>.delayed(const Duration(milliseconds: 80));

// focusable, since a dispatched mouseenter never makes :hover match
const _targetBox = button(
  styles: Styles(raw: {'width': '60px', 'height': '30px', 'padding': '0'}),
  [],
);

const _tipBox = div(
  styles: Styles(raw: {'width': '150px', 'height': '40px'}),
  [],
);

/// A viewport-pinned box holding a tooltip.
Component _pinned({
  required Map<String, String> offset,
  TooltipPosition position = TooltipPosition.top,
}) => div(
  styles: Styles(raw: {'position': 'fixed', ...offset}),
  [
    Tooltip(position: position, content: _tipBox, child: _targetBox),
  ],
);

web.HTMLElement get _tip =>
    web.document.querySelector('.naki-tooltip-content')! as web.HTMLElement;

web.DOMRect get _target =>
    web.document.querySelector('.naki-tooltip')!.getBoundingClientRect();

/// Focuses the target, which shows the tooltip as a hover would.
Future<void> _show() async {
  (web.document.querySelector('.naki-tooltip-target button')!
          as web.HTMLElement)
      .focus();
  await _settle();
}

/// Sends a touch pointer event of [type] to the target button.
void _touch(String type) {
  web.document
      .querySelector('.naki-tooltip-target button')!
      .dispatchEvent(
        web.PointerEvent(
          type,
          web.PointerEventInit(bubbles: true, pointerType: 'touch'),
        ),
      );
}

bool get _shown => web.window.getComputedStyle(_tip).display != 'none';

String _var(String name) => _tip.style.getPropertyValue(name);

double _px(String name) => double.parse(_var(name).replaceAll('px', ''));

/// Whether [element] has an opacity transition running: one that starts from
/// `@starting-style`, since an element shown from `display: none` has no
/// earlier style to transition from. Unlike sampling the opacity, this doesn't
/// depend on how fast the frames come.
bool _fadingIn(web.Element element) {
  web.window.getComputedStyle(element).opacity; // flush the style change
  return element.getAnimations().toDart.any(
    (animation) =>
        animation.isA<web.CSSTransition>() &&
        (animation as web.CSSTransition).transitionProperty == 'opacity',
  );
}

void main() {
  final styles = web.document.createElement('style');

  setUpAll(() {
    // tests don't get the rules a server render would inline; the foundation
    // rules reset the browser's popover border on the lifted tip
    styles.textContent = [
      ...Rules.nakiFoundationRules,
      ...Rules.nakiTooltipRules,
    ].map((StyleRule rule) => rule.toCss()).join('\n');
    web.document.head!.append(styles);
  });

  tearDownAll(() => styles.remove());

  testClient('stays at its position when it fits', (tester) async {
    tester.pumpComponent(
      _pinned(offset: const {'top': '200px', 'left': '200px'}),
    );
    await _settle();
    await _show();

    expect(_tip.getBoundingClientRect().bottom, closeTo(_target.top - 8, 1));
    // centred on the target, with the arrow left where it is drawn
    final tip = _tip.getBoundingClientRect();
    expect(
      (tip.left + tip.right) / 2,
      closeTo((_target.left + _target.right) / 2, 1),
    );
    expect(_var(kTooltipArrowXVar), isEmpty);
  });

  testClient('flips below a target at the top edge and turns its arrow', (
    tester,
  ) async {
    tester.pumpComponent(
      _pinned(offset: const {'top': '10px', 'left': '200px'}),
    );
    await _settle();
    await _show();

    expect(_tip.getBoundingClientRect().top, closeTo(_target.bottom + 8, 1));
    expect(_var(kTooltipArrowRotateVar), '180deg');

    // up past the whole tip plus arrowLength (8) minus 2 * arrowOverlap (1)
    final height = _tip.getBoundingClientRect().height;
    expect(_px(kTooltipArrowYVar), closeTo(-(height + 6), 0.5));
  });

  testClient('flips a left tooltip at the left edge', (tester) async {
    tester.pumpComponent(
      _pinned(
        position: TooltipPosition.left,
        offset: const {'top': '200px', 'left': '10px'},
      ),
    );
    await _settle();
    await _show();

    expect(_tip.getBoundingClientRect().left, closeTo(_target.right + 8, 1));

    final width = _tip.getBoundingClientRect().width;
    expect(_px(kTooltipArrowXVar), closeTo(-(width + 6), 0.5));
  });

  testClient('slides off the left edge with its arrow on the target', (
    tester,
  ) async {
    tester.pumpComponent(
      _pinned(offset: const {'top': '200px', 'left': '10px'}),
    );
    await _settle();
    await _show();

    final tip = _tip.getBoundingClientRect();

    expect(tip.left, closeTo(8, 1));
    expect(tip.bottom, closeTo(_target.top - 8, 1));

    final tipCenter = (tip.left + tip.right) / 2;
    final targetCenter = (_target.left + _target.right) / 2;

    expect(tipCenter + _px(kTooltipArrowXVar), closeTo(targetCenter, 1));
  });

  testClient('fades in as it shows', (tester) async {
    tester.pumpComponent(
      _pinned(offset: const {'top': '200px', 'left': '200px'}),
    );
    await _settle();

    (web.document.querySelector('.naki-tooltip-target button')!
            as web.HTMLElement)
        .focus();

    expect(_fadingIn(_tip), isTrue);
  });

  testClient('shows on a touch long press and hides after release', (
    tester,
  ) async {
    tester.pumpComponent(
      _pinned(offset: const {'top': '200px', 'left': '200px'}),
    );
    await _settle();

    // a tap doesn't show it
    _touch('pointerdown');
    _touch('pointerup');
    await Future<void>.delayed(const Duration(milliseconds: 600));
    expect(_shown, isFalse);

    _touch('pointerdown');
    await Future<void>.delayed(const Duration(milliseconds: 600));
    expect(_shown, isTrue);

    _touch('pointercancel');
    await Future<void>.delayed(const Duration(milliseconds: 1000));
    expect(_shown, isTrue);

    // hidden 1.5s after release, once its 150ms fade-out ends
    await Future<void>.delayed(const Duration(milliseconds: 800));
    expect(_shown, isFalse);
  });
}
