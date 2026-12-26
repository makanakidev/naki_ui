@TestOn('vm')
library;

import 'package:jaspr/dom.dart' show a;
import 'package:jaspr/jaspr.dart' show Component;
import 'package:jaspr_test/jaspr_test.dart';
import 'package:naki_ui/naki_ui.dart';

import 'fixtures/rendered.dart';

void main() {
  testComponents('renders the action below the text', (tester) async {
    tester.pumpComponent(
      const PageNotFound(
        errorTitle: '404',
        errorText: 'Gone.',
        action: a(href: '/', classes: 'home-link', [
          Component.text('Back to home'),
        ]),
      ),
    );
    await tester.pump();

    expect(tester.single('home-link').attributes?['href'], '/');

    final text = tester.text;
    expect(text.indexOf('Gone.') < text.indexOf('Back to home'), isTrue);
  });

  testComponents('renders no action by default', (tester) async {
    tester.pumpComponent(const PageNotFound());
    await tester.pump();

    expect(tester.elements.where((e) => e.tag == 'a'), isEmpty);
    expect(tester.text, contains('Page Not Found'));
  });
}
