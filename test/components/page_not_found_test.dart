// dart test -p chrome test/components/page_not_found_test.dart
@TestOn('browser')
library;

import 'package:jaspr/dom.dart' show a;
import 'package:jaspr/jaspr.dart' show Component;
import 'package:jaspr_test/client_test.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:universal_web/web.dart' as web;

void main() {
  testClient('renders the action below the text', (tester) async {
    tester.pumpComponent(
      const PageNotFound(
        errorTitle: '404',
        errorText: 'Gone.',
        action: a(href: '/', classes: 'home-link', [
          Component.text('Back to home'),
        ]),
      ),
    );

    final link = web.document.querySelector('.home-link')!;
    expect(link.getAttribute('href'), '/');

    final body = web.document.body!.textContent!;
    expect(body.indexOf('Gone.') < body.indexOf('Back to home'), isTrue);
  });

  testClient('renders no action by default', (tester) async {
    tester.pumpComponent(const PageNotFound());

    expect(web.document.querySelector('a'), isNull);
    expect(web.document.body!.textContent, contains('Page Not Found'));
  });
}
