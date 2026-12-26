@TestOn('browser')
library;

import 'package:jaspr/dom.dart' show Styles, button, div;
import 'package:jaspr/jaspr.dart' show Component;
import 'package:jaspr_test/client_test.dart';
import 'package:naki_ui/framework.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:universal_web/web.dart' as web;

Future<void> wait([int ms = 50]) =>
    Future<void>.delayed(Duration(milliseconds: ms));

web.Element get surface => web.document.querySelector('.naki-draggable')!;

/// The child's offset, read from its `translate`.
(double, double) get offset {
  final parts = (surface as web.HTMLElement).style.translate
      .split(' ')
      .map((part) => double.parse(part.replaceAll('px', '')))
      .toList();
  return (parts.first, parts.length > 1 ? parts[1] : 0);
}

void pointer(String type, web.EventTarget target, num x, num y) {
  target.dispatchEvent(
    web.PointerEvent(
      type,
      web.PointerEventInit(
        bubbles: true,
        cancelable: true,
        clientX: x.toInt(),
        clientY: y.toInt(),
        pointerId: 1,
        isPrimary: true,
      ),
    ),
  );
}

/// Drags from inside [target] by ([dx], [dy]).
Future<void> drag(web.Element target, num dx, num dy) async {
  final box = target.getBoundingClientRect();
  final x = box.left + 10;
  final y = box.top + 10;

  pointer('pointerdown', target, x, y);
  await wait();
  pointer('pointermove', surface, x + dx, y + dy);
  await wait();
  pointer('pointerup', surface, x + dx, y + dy);
  await wait();
}

Component box(Component draggable) => div(
  styles: const Styles(
    raw: {
      'width': '300px',
      'height': '200px',
      'position': 'relative',
    },
  ),
  [draggable],
);

Component card({Component? child}) => div(
  styles: const Styles(raw: {'width': '100px', 'height': '50px'}),
  [?child],
);

void main() {
  group('Draggable', () {
    testClient('follows the pointer', (tester) async {
      final ends = <DragDetails>[];
      tester.pumpComponent(
        box(Draggable(onDragEnd: ends.add, child: card())),
      );
      await wait();

      await drag(surface, 40, 30);

      expect(offset, (40, 30));
      expect(ends.single.x, 40);
      expect(surface.hasAttribute('data-dragging'), isFalse);
    });

    testClient('stays inside its parent', (tester) async {
      tester.pumpComponent(
        box(Draggable(keepInParent: true, child: card())),
      );
      await wait();

      await drag(surface, 500, -80);

      // 300 - 100 across, and no higher than the parent's top
      expect(offset, (200, 0));
    });

    testClient('a press on a control starts no drag', (tester) async {
      tester.pumpComponent(
        box(
          Draggable(
            child: card(child: const button(classes: 'control', [])),
          ),
        ),
      );
      await wait();

      await drag(web.document.querySelector('.control')!, 40, 30);

      expect(offset, (0, 0));
    });

    testClient('the arrow keys move it by a step', (tester) async {
      tester.pumpComponent(box(Draggable(step: 10, child: card())));
      await wait();

      for (final key in ['ArrowRight', 'ArrowRight', 'ArrowDown']) {
        surface.dispatchEvent(
          web.KeyboardEvent(
            'keydown',
            web.KeyboardEventInit(key: key, bubbles: true, cancelable: true),
          ),
        );
        await wait();
      }

      expect(offset, (20, 10));
    });

    testClient('a position owned outside moves only when set', (
      tester,
    ) async {
      final updates = <DragDetails>[];
      tester.pumpComponent(
        box(Draggable(x: 5, y: 5, onDragUpdate: updates.add, child: card())),
      );
      await wait();

      await drag(surface, 40, 30);

      expect(updates.last.x, 45);
      expect(updates.last.y, 35);
      expect(offset, (5, 5));
    });
  });
}
