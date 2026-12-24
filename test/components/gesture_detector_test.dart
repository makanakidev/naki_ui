// GestureDetector's keyboard handling dispatches real DOM events, so these
// tests run in a browser: dart test -p chrome test/components/gesture_detector_test.dart
@TestOn('browser')
library;

import 'package:jaspr_test/client_test.dart';
import 'package:naki_ui/framework.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:universal_web/web.dart' as web;

Future<void> _settle() =>
    Future<void>.delayed(const Duration(milliseconds: 50));

void _press(String key) => web.document
    .querySelector('[role="button"]')!
    .dispatchEvent(
      web.KeyboardEvent(
        'keydown',
        web.KeyboardEventInit(key: key, bubbles: true, cancelable: true),
      ),
    );

void main() {
  group('GestureDetector', () {
    testClient('Enter calls onKeyDown once, then onClick', (tester) async {
      final calls = <String>[];

      tester.pumpComponent(
        GestureDetector(
          gestures: GestureRecognizer(
            onClick: (_) => calls.add('click'),
            onKeyDown: (e) => calls.add('key:${e.key}'),
          ),
          child: const NakiText('Tap'),
        ),
      );
      await _settle();

      _press('Enter');
      await _settle();

      expect(calls, ['key:Enter', 'click']);
    });

    testClient('other keys call only onKeyDown', (tester) async {
      final calls = <String>[];

      tester.pumpComponent(
        GestureDetector(
          gestures: GestureRecognizer(
            onClick: (_) => calls.add('click'),
            onKeyDown: (e) => calls.add('key:${e.key}'),
          ),
          child: const NakiText('Tap'),
        ),
      );
      await _settle();

      _press('a');
      await _settle();

      expect(calls, ['key:a']);
    });

    testClient('Space clicks without an onKeyDown', (tester) async {
      var clicks = 0;

      tester.pumpComponent(
        GestureDetector(
          gestures: GestureRecognizer(onClick: (_) => clicks++),
          child: const NakiText('Tap'),
        ),
      );
      await _settle();

      _press(' ');
      await _settle();

      expect(clicks, 1);
    });

    testClient('keeps a style passed in attributes', (tester) async {
      tester.pumpComponent(
        GestureDetector(
          gestures: GestureRecognizer(onClick: (_) {}),
          attributes: const {'style': 'translate: 4px 2px'},
          child: const NakiText('Drag'),
        ),
      );
      await _settle();

      final surface =
          web.document.querySelector('.naki-gesture-detector')!
              as web.HTMLElement;

      expect(surface.style.getPropertyValue('translate'), '4px 2px');
      expect(surface.style.getPropertyValue('cursor'), 'pointer');
    });
  });
}
