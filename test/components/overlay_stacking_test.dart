// dart test -p chrome test/components/overlay_stacking_test.dart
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

web.HTMLElement _q(String selector) =>
    web.document.querySelector(selector)! as web.HTMLElement;

int _z(String selector) =>
    int.parse(web.window.getComputedStyle(_q(selector)).zIndex);

/// Whether the element at the centre of [selector] belongs to it.
bool _onTop(String selector) {
  final r = _q(selector).getBoundingClientRect();
  final hit = web.document.elementFromPoint(
    r.left + r.width / 2,
    r.top + r.height / 2,
  );
  return hit != null && _q(selector).contains(hit);
}

void _injectRules() {
  final style = web.document.createElement('style')
    ..textContent = [
      ...Rules.nakiDialogRules,
      ...Rules.nakiBottomSheetRules,
      ...Rules.nakiCalendarRules,
    ].map((StyleRule r) => r.toCss()).join('\n');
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

void main() {
  setUpAll(_injectRules);

  group('Overlay stacking', () {
    testClient('a sheet opened from a dialog shows above it', (tester) async {
      late BuildContext shell;
      late BuildContext dialog;
      tester.pumpComponent(_shell((context) => shell = context));
      await _settle(80);

      unawaited(
        showDialog<void>(
          context: shell,
          builder: (context) {
            dialog = context;
            return const NakiText('Dialog body');
          },
        ),
      );
      await _settle();
      unawaited(
        showModalBottomSheet<void>(
          context: dialog,
          builder: (_) => const NakiText('Sheet body'),
        ),
      );
      await _settle();

      expect(_z('naki-bottomsheet'), greaterThan(_z('naki-dialog')));
      expect(_onTop('.naki-bottomsheet-content'), isTrue);
    });

    testClient('a dialog opened from a sheet shows above it', (tester) async {
      late BuildContext shell;
      late BuildContext sheet;
      tester.pumpComponent(_shell((context) => shell = context));
      await _settle(80);

      unawaited(
        showModalBottomSheet<void>(
          context: shell,
          builder: (context) {
            sheet = context;
            return const NakiText('Sheet body');
          },
        ),
      );
      await _settle();
      unawaited(
        showDialog<void>(
          context: sheet,
          builder: (_) => const NakiText('Dialog body'),
        ),
      );
      await _settle();

      expect(_z('naki-dialog'), greaterThan(_z('naki-bottomsheet')));
      expect(_onTop('.naki-dialog-content'), isTrue);
    });

    testClient('a time picker opened from a dialog shows above it', (
      tester,
    ) async {
      late BuildContext shell;
      late BuildContext dialog;
      tester.pumpComponent(_shell((context) => shell = context));
      await _settle(80);

      unawaited(
        showDialog<void>(
          context: shell,
          builder: (context) {
            dialog = context;
            return const NakiText('Dialog body');
          },
        ),
      );
      await _settle();
      unawaited(showTimePicker(context: dialog));
      await _settle();

      expect(_z('.naki-calendar'), greaterThan(_z('naki-dialog')));
      expect(_onTop('.naki-time-picker'), isTrue);
    });

    testClient('the order restarts once every overlay closes', (tester) async {
      late BuildContext shell;
      late BuildContext dialog;
      tester.pumpComponent(_shell((context) => shell = context));
      await _settle(80);

      for (var i = 0; i < 2; i++) {
        unawaited(
          showDialog<void>(
            context: shell,
            builder: (context) {
              dialog = context;
              return const NakiText('Dialog body');
            },
          ),
        );
        await _settle();
        expect(_z('naki-dialog'), 2001);

        closeDialog<void>(dialog);
        await _settle();
        expect(web.document.querySelector('naki-dialog'), isNull);
      }
    });
  });
}
