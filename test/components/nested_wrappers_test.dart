// Wrappers nested in wrappers must all reach the child element, so these
// tests run in a browser: dart test -p chrome test/components/nested_wrappers_test.dart
@TestOn('browser')
library;

import 'package:jaspr/dom.dart' hide Padding, Transform;
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_test/client_test.dart';
import 'package:naki_ui/framework.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/theme.dart';
import 'package:universal_web/web.dart' as web;

Future<void> _settle() =>
    Future<void>.delayed(const Duration(milliseconds: 50));

web.HTMLElement get _box =>
    web.document.querySelector('.naki-text')! as web.HTMLElement;

const _child = NakiText('Box');

class _Toggle extends StatefulComponent {
  const _Toggle();

  @override
  State<_Toggle> createState() => _ToggleState();
}

class _ToggleState extends State<_Toggle> {
  double opacity = 0.6;

  @override
  Component build(BuildContext context) => GestureDetector(
    gestures: GestureRecognizer(onClick: (_) => setState(() => opacity = 0.2)),
    // the same child instance, so only the outer wrapper changes
    child: Opacity(opacity: opacity, child: _rotated),
  );
}

final _rotated = Transform.rotate(-30, child: _child);

void main() {
  group('nested wrappers', () {
    testClient('Opacity keeps its class around Transform', (tester) async {
      tester.pumpComponent(
        Opacity(opacity: 0.6, child: Transform.rotate(-30, child: _child)),
      );
      await _settle();

      expect(_box.classList.contains('naki-opacity'), isTrue);
      expect(_box.classList.contains('naki-transform'), isTrue);
      expect(_box.style.getPropertyValue('--naki-opacity'), '0.6');
      expect(_box.style.getPropertyValue('--naki-transform'), isNotEmpty);
    });

    testClient('three wrappers all reach the child', (tester) async {
      tester.pumpComponent(
        const Padding(
          padding: EdgeInsets.all(Dim.px(4)),
          child: Opacity(
            opacity: 0.5,
            child: ColoredBox(color: Colors.red, child: _child),
          ),
        ),
      );
      await _settle();

      expect(_box.style.padding, '4px');
      for (final c in ['naki-opacity', 'naki-coloredbox']) {
        expect(_box.classList.contains(c), isTrue, reason: c);
      }
    });

    testClient('an outer wrapper update reaches the child', (tester) async {
      tester.pumpComponent(const _Toggle());
      await _settle();
      expect(_box.style.getPropertyValue('--naki-opacity'), '0.6');

      _box.click();
      await _settle();

      expect(_box.style.getPropertyValue('--naki-opacity'), '0.2');
      expect(_box.classList.contains('naki-transform'), isTrue);
    });
  });
}
