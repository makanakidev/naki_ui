@TestOn('vm')
library;

import 'package:jaspr/dom.dart' show Color, StyleRule;
import 'package:jaspr_test/jaspr_test.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/src/styles/rules.dart';
import 'package:naki_ui/theme.dart';

import 'fixtures/rendered.dart';

void main() {
  Future<List<TestRenderElement>> pump(
    ComponentTester tester,
    Image image,
  ) async {
    tester.pumpComponent(NakiThemeProvider(builder: (_) => image));
    await tester.pump();

    return [
      for (final element in tester.withClass('naki-image'))
        if (element.tag == 'img') element,
    ];
  }

  group('Image.darkSrc', () {
    testComponents('renders one image without darkSrc', (tester) async {
      final images = await pump(tester, const Image('a.png', alt: 'A'));

      expect(images, hasLength(1));
      expect(images.single.hasClass('naki-image-light'), isFalse);
      expect(images.single.attributes?['loading'], 'eager');
    });

    testComponents('renders both sources, each with its shade class', (
      tester,
    ) async {
      final images = await pump(
        tester,
        const Image('light.png', darkSrc: 'dark.png', alt: 'Shot'),
      );

      expect(images, hasLength(2));
      final [light, dark] = images;
      expect(light.attributes?['src'], 'light.png');
      expect(light.hasClass('naki-image-light'), isTrue);
      expect(dark.attributes?['src'], 'dark.png');
      expect(dark.hasClass('naki-image-dark'), isTrue);
      for (final image in images) {
        expect(image.attributes?['alt'], 'Shot');
        expect(image.attributes?['loading'], 'lazy');
      }
    });

    testComponents('keeps classes on both images inside a wrapper', (
      tester,
    ) async {
      final images = await pump(
        tester,
        const Image(
          'light.png',
          darkSrc: 'dark.png',
          classes: 'shot',
          backgroundColor: Color('#000000'),
        ),
      );

      expect(images, hasLength(2));
      expect(images.every((i) => i.hasClass('shot')), isTrue);
    });

    test('each mode class hands down which source shows', () {
      final css = Rules.nakiImageRules
          .map((StyleRule r) => r.toCss())
          .join('\n');

      expect(
        css,
        contains('display: var(--naki-image-light-display, block)'),
      );
      expect(css, contains('display: var(--naki-image-dark-display, none)'));
      expect(css, contains('.naki-light-mode, .naki-system-mode'));
      expect(css, contains('.naki-dark-mode'));
      expect(css, contains('prefers-color-scheme: dark'));
      // no descendant selectors, which a farther mode could win
      expect(css, isNot(contains('.naki-dark-mode .naki-image')));
    });
  });
}
