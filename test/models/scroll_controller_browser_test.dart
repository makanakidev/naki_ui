@TestOn('browser')
library;

import 'package:naki_ui/framework.dart';
import 'package:test/test.dart';
import 'package:universal_web/web.dart' as web;

/// A 200px-wide horizontal scroller with [contentWidth] of content.
web.HTMLElement _scroller(int contentWidth) {
  final content = web.document.createElement('div') as web.HTMLElement
    ..style.width = '${contentWidth}px'
    ..style.height = '10px'
    ..style.flexShrink = '0';
  final element = web.document.createElement('div') as web.HTMLElement
    ..style.display = 'flex'
    ..style.width = '200px'
    ..style.overflowX = 'auto'
    ..append(content);
  web.document.body!.append(element);
  return element;
}

void main() {
  group('ScrollController edge getters', () {
    late web.HTMLElement element;
    late ScrollController controller;

    setUp(() {
      element = _scroller(600); // maxScrollExtent: 400
      controller = ScrollController(direction: ScrollDirection.horizontal)
        ..attach(element);
    });

    tearDown(() {
      controller.dispose();
      element.remove();
    });

    test('isAtStart is always the opposite of hasScrolled', () {
      for (final offset in [0, 1, 2, 200, 399, 400]) {
        element.scrollLeft = offset;
        expect(
          controller.isAtStart,
          !controller.hasScrolled,
          reason: '$offset',
        );
      }
    });

    test('the start allows 1px', () {
      element.scrollLeft = 1;
      expect(controller.isAtStart, isTrue);
      expect(controller.hasScrolled, isFalse);

      element.scrollLeft = 2;
      expect(controller.isAtStart, isFalse);
      expect(controller.hasScrolled, isTrue);
    });

    test('the end allows 1px', () {
      expect(controller.maxScrollExtent, 400);

      element.scrollLeft = 398;
      expect(controller.hasReachedEnd, isFalse);

      element.scrollLeft = 399;
      expect(controller.hasReachedEnd, isTrue);

      element.scrollLeft = 400;
      expect(controller.hasReachedEnd, isTrue);
    });

    test('content that fits is at both the start and the end', () {
      controller.dispose();
      element.remove();
      element = _scroller(100);
      controller = ScrollController(direction: ScrollDirection.horizontal)
        ..attach(element);

      expect(controller.maxScrollExtent, 0);
      expect(controller.isAtStart, isTrue);
      expect(controller.hasScrolled, isFalse);
      expect(controller.hasReachedEnd, isTrue);
    });
  });
}
