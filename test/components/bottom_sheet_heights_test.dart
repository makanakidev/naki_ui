// dart test -p chrome test/components/bottom_sheet_heights_test.dart
@TestOn('browser')
library;

import 'dart:async';

import 'package:jaspr/dom.dart' show StyleRule;
import 'package:jaspr/jaspr.dart' hide Element;
import 'package:jaspr_test/client_test.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/src/styles/rules.dart';
import 'package:universal_web/web.dart' as web;

Future<void> _settle([int ms = 400]) =>
    Future<void>.delayed(Duration(milliseconds: ms));

web.HTMLElement? _q(String selector) =>
    web.document.querySelector(selector) as web.HTMLElement?;

web.HTMLElement get _sheet => _q('.naki-bottomsheet-content')!;
web.HTMLElement get _handle => _q('.naki-bottomsheet-handle')!;

double get _vh => web.window.innerHeight.toDouble();

/// Loads the sheet rules so heights can be measured.
void _injectRules() {
  final style = web.document.createElement('style')
    ..textContent = Rules.nakiBottomSheetRules
        .map((StyleRule r) => r.toCss())
        .join('\n');
  web.document.head!.append(style);
}

Component _shell(void Function(BuildContext) onContext) => Scaffold(
  body: Builder(
    builder: (context) {
      onContext(context);
      return const NakiText('body');
    },
  ),
);

Future<void> _open(ClientTester tester, {required int lines}) async {
  late BuildContext shell;
  tester.pumpComponent(_shell((context) => shell = context));
  await _settle(80);
  unawaited(
    showModalBottomSheet<void>(
      context: shell,
      builder: (_) => Column(
        children: [for (var i = 0; i < lines; i++) NakiText('Line $i')],
      ),
    ),
  );
  await _settle();
}

void _pointer(String type, double y) => _handle.dispatchEvent(
  web.PointerEvent(
    type,
    web.PointerEventInit(
      bubbles: true,
      pointerId: 1,
      button: 0,
      clientY: y.round(),
      isPrimary: true,
    ),
  ),
);

Future<void> _drag(double dy) async {
  final y = _handle.getBoundingClientRect().top;
  _pointer('pointerdown', y);
  for (var i = 1; i <= 4; i++) {
    await _settle(30);
    _pointer('pointermove', y + dy * i / 4);
  }
  _pointer('pointerup', y + dy);
  _handle.click(); // the browser's click after the drag
  await _settle();
}

void main() {
  setUpAll(_injectRules);

  group('BottomSheet heights', () {
    testClient('opens tall content at half the screen', (tester) async {
      await _open(tester, lines: 200);

      expect(_sheet.getBoundingClientRect().height, closeTo(_vh / 2, 2));
      expect(_handle.getAttribute('aria-label'), 'Expand bottom sheet');
      expect(_handle.getAttribute('aria-expanded'), 'false');
    });

    testClient('the handle toggles between the two heights', (tester) async {
      await _open(tester, lines: 200);

      _handle.click();
      await _settle();
      expect(_sheet.getAttribute('data-expanded'), 'true');
      expect(_sheet.getBoundingClientRect().height, closeTo(_vh - 72, 2));
      expect(_handle.getAttribute('aria-label'), 'Collapse bottom sheet');

      _handle.click();
      await _settle();
      expect(_sheet.getAttribute('data-expanded'), isNull);
      expect(_sheet.getBoundingClientRect().height, closeTo(_vh / 2, 2));
    });

    testClient('scrolling the content expands the sheet', (tester) async {
      await _open(tester, lines: 200);

      _sheet.scrollTop = 40;
      _sheet.dispatchEvent(web.Event('scroll'));
      await _settle();

      expect(_sheet.getAttribute('data-expanded'), 'true');
    });

    testClient('dragging the handle up expands, down collapses', (
      tester,
    ) async {
      await _open(tester, lines: 200);

      await _drag(-80);
      expect(_sheet.getAttribute('data-expanded'), 'true');

      await _drag(100);
      expect(_sheet.getAttribute('data-expanded'), isNull);
      expect(_q('naki-bottomsheet'), isNotNull);
    });

    testClient('dragging a collapsed sheet down closes it', (tester) async {
      await _open(tester, lines: 200);

      await _drag(_vh * 0.3);

      expect(_q('naki-bottomsheet'), isNull);
    });

    testClient('a short sheet has one height; the handle closes it', (
      tester,
    ) async {
      await _open(tester, lines: 3);

      expect(_sheet.getBoundingClientRect().height, lessThan(_vh / 2));
      expect(_handle.getAttribute('aria-label'), 'Close bottom sheet');
      expect(_handle.hasAttribute('aria-expanded'), isFalse);

      _handle.click();
      await _settle();
      expect(_q('naki-bottomsheet'), isNull);
    });
  });
}
