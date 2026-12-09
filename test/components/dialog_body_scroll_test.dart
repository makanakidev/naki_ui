// dart test -p chrome test/components/dialog_body_scroll_test.dart
@TestOn('browser')
library;

import 'dart:async';
import 'package:jaspr/dom.dart' show StyleRule;
import 'package:jaspr/jaspr.dart' hide Element;
import 'package:jaspr_test/client_test.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/src/styles/rules.dart';
import 'package:universal_web/web.dart' as web;

Future<void> _settle([int ms = 120]) =>
    Future<void>.delayed(Duration(milliseconds: ms));

web.HTMLElement _q(String selector) =>
    web.document.querySelector(selector)! as web.HTMLElement;

/// Loads the dialog rules so layout can be measured.
void _injectDialogRules() {
  final style = web.document.createElement('style')
    ..textContent = Rules.nakiDialogRules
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

void main() {
  setUpAll(_injectDialogRules);

  group('Dialog body', () {
    testClient('scrolls tall content and keeps actions inside', (
      tester,
    ) async {
      late BuildContext shell;
      tester.pumpComponent(_shell((context) => shell = context));
      await _settle();

      unawaited(
        showDialog<void>(
          context: shell,
          builder: (_) => Column(
            children: [
              for (var i = 0; i < 60; i++) NakiText('Line $i'),
            ],
          ),
          actions: (_) => [Button.text('Close', onTap: () {})],
        ),
      );
      await _settle(700);

      final panel = _q('.naki-dialog-content').getBoundingClientRect();
      final body = _q('.naki-dialog-body');
      final actions = _q('.naki-dialog-actions').getBoundingClientRect();

      expect(body.scrollHeight, greaterThan(body.clientHeight));
      expect(actions.bottom, lessThanOrEqualTo(panel.bottom + 0.5));
      expect(actions.height, greaterThan(0));
      expect(panel.height, lessThanOrEqualTo(web.window.innerHeight * 0.7 + 1));
    });

    testClient('keeps the title outside the scrolling body', (tester) async {
      late BuildContext shell;
      tester.pumpComponent(_shell((context) => shell = context));
      await _settle();

      unawaited(
        showDialog<void>(
          context: shell,
          title: 'Discard draft?',
          subtitle: 'Your changes will be lost.',
        ),
      );
      await _settle(700);

      final body = _q('.naki-dialog-body');
      expect(body.textContent, 'Your changes will be lost.');
      expect(
        _q('.naki-dialog-content').firstElementChild!.textContent,
        'Discard draft?',
      );
      expect(body.scrollHeight, lessThanOrEqualTo(body.clientHeight));
    });
  });
}
