// dart test -p chrome test/components/image_display_test.dart
@TestOn('browser')
library;

import 'package:jaspr/dom.dart' show StyleRule, div;
import 'package:jaspr_test/client_test.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/src/styles/rules.dart';
import 'package:naki_ui/theme.dart';
import 'package:universal_web/web.dart' as web;

web.HTMLElement get _host =>
    web.document.querySelector('.host')! as web.HTMLElement;

web.HTMLElement _image(String selector) =>
    web.document.querySelector(selector)! as web.HTMLElement;

String _display(String selector) =>
    web.window.getComputedStyle(_image(selector)).display;

void main() {
  setUpAll(() {
    final style = web.document.createElement('style')
      ..textContent = Rules.nakiImageRules
          .map((StyleRule r) => r.toCss())
          .join('\n');
    web.document.head!.append(style);
  });

  tearDown(
    () => web.document.documentElement!.removeAttribute('data-naki-theme'),
  );

  testClient('fills its container with no baseline gap below', (tester) async {
    tester.pumpComponent(
      const div(classes: 'host', [
        Image(
          'a.png',
          size: SizeConstraints(width: Dim.px(100), height: Dim.px(50)),
        ),
      ]),
    );

    expect(_display('img.naki-image'), 'block');
    // An inline image would leave the host taller than 50px.
    expect(_host.getBoundingClientRect().height, 50);
  });

  testClient('still hides the source that does not match the theme', (
    tester,
  ) async {
    web.document.documentElement!.setAttribute('data-naki-theme', 'dark');
    tester.pumpComponent(
      const div(classes: 'host', [
        Image(
          'light.png',
          darkSrc: 'dark.png',
          size: SizeConstraints(width: Dim.px(100), height: Dim.px(50)),
        ),
      ]),
    );

    expect(_display('.naki-image-light'), 'none');
    expect(_display('.naki-image-dark'), 'block');
    expect(_host.getBoundingClientRect().height, 50);
  });
}
