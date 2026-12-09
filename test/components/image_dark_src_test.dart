// dart test -p chrome test/components/image_dark_src_test.dart
@TestOn('browser')
library;

import 'package:jaspr/dom.dart' show Color, StyleRule;
import 'package:jaspr_test/client_test.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/src/styles/rules.dart';
import 'package:naki_ui/theme.dart';
import 'package:universal_web/web.dart' as web;

List<web.HTMLImageElement> get _images => [
  for (final e in web.document.querySelectorAll('img.naki-image').toList())
    e as web.HTMLImageElement,
];

extension on web.NodeList {
  List<web.Node> toList() => [for (var i = 0; i < length; i++) item(i)!];
}

void main() {
  void pump(ClientTester tester, Image image) {
    tester.pumpComponent(NakiThemeProvider(builder: (_) => image));
  }

  group('Image.darkSrc', () {
    testClient('renders one image without darkSrc', (tester) async {
      pump(tester, const Image('a.png', alt: 'A'));

      expect(_images, hasLength(1));
      expect(_images.single.classList.contains('naki-image-light'), isFalse);
      expect(_images.single.getAttribute('loading'), 'eager');
    });

    testClient('renders both sources, each with its shade class', (
      tester,
    ) async {
      pump(
        tester,
        const Image('light.png', darkSrc: 'dark.png', alt: 'Shot'),
      );

      expect(_images, hasLength(2));
      final [light, dark] = _images;
      expect(light.getAttribute('src'), 'light.png');
      expect(light.classList.contains('naki-image-light'), isTrue);
      expect(dark.getAttribute('src'), 'dark.png');
      expect(dark.classList.contains('naki-image-dark'), isTrue);
      for (final image in _images) {
        expect(image.alt, 'Shot');
        expect(image.getAttribute('loading'), 'lazy');
      }
    });

    testClient('keeps classes on both images inside a wrapper', (
      tester,
    ) async {
      pump(
        tester,
        const Image(
          'light.png',
          darkSrc: 'dark.png',
          classes: 'shot',
          backgroundColor: Color('#000000'),
        ),
      );

      expect(_images, hasLength(2));
      expect(_images.every((i) => i.classList.contains('shot')), isTrue);
    });

    test('rules hide the source that does not match the theme', () {
      final css = Rules.nakiImageRules
          .map((StyleRule r) => r.toCss())
          .join('\n');

      expect(
        css,
        contains('html[data-naki-theme="dark"] .naki-image-light'),
      );
      expect(
        css,
        contains('html[data-naki-theme="light"] .naki-image-dark'),
      );
      expect(css, contains('.naki-dark-mode .naki-image-light'));
      expect(css, contains('.naki-image-light.naki-dark-mode'));
      expect(css, contains('.naki-light-mode .naki-image-dark'));
      expect(css, contains('.naki-image-dark.naki-light-mode'));
      expect(css, contains('prefers-color-scheme: dark'));
      expect(css, contains('prefers-color-scheme: light'));
    });
  });
}
