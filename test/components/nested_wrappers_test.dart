// Wrappers nested in wrappers must all reach the child element.
@TestOn('vm')
library;

import 'package:jaspr/dom.dart' hide Padding, Transform;
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_test/jaspr_test.dart';
import 'package:naki_ui/framework.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/theme.dart';

import 'fixtures/rendered.dart';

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
    testComponents('Opacity keeps its class around Transform', (tester) async {
      tester.pumpComponent(
        Opacity(opacity: 0.6, child: Transform.rotate(-30, child: _child)),
      );
      await tester.pump();

      final box = tester.single('naki-text');
      expect(box.hasClass('naki-opacity'), isTrue);
      expect(box.hasClass('naki-transform'), isTrue);
      expect(box.style('--naki-opacity'), '0.6');
      expect(box.style('--naki-transform'), isNotEmpty);
    });

    testComponents('three wrappers all reach the child', (tester) async {
      tester.pumpComponent(
        const Padding(
          padding: EdgeInsets.all(Dim.px(4)),
          child: Opacity(
            opacity: 0.5,
            child: ColoredBox(color: Colors.red, child: _child),
          ),
        ),
      );
      await tester.pump();

      final box = tester.single('naki-text');
      expect(box.style('padding'), '4px');
      for (final c in ['naki-opacity', 'naki-coloredbox']) {
        expect(box.hasClass(c), isTrue, reason: c);
      }
    });

    testComponents('an outer wrapper update reaches the child', (tester) async {
      tester.pumpComponent(const _Toggle());
      await tester.pump();
      expect(tester.single('naki-text').style('--naki-opacity'), '0.6');

      await tester.click(find.byType(GestureDetector));

      final box = tester.single('naki-text');
      expect(box.style('--naki-opacity'), '0.2');
      expect(box.hasClass('naki-transform'), isTrue);
    });
  });
}
