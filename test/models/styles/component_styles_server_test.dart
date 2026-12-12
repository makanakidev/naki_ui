@TestOn('vm')
library;

import 'package:jaspr/server.dart';
import 'package:jaspr_test/server_test.dart';
import 'package:naki_ui/naki_ui.dart';

import 'fixtures/component_style_cases.dart';

void main() {
  for (final sample in componentStyleCases) {
    testServer('${sample.name} collects runtime CSS during SSR', (
      tester,
    ) async {
      tester.pumpComponent(Document(body: NakiApp(home: sample.build())));

      final response = await tester.request('/');
      final regions = response.document!.head!.querySelectorAll('#naki-styles');

      expect(response.statusCode, 200);
      expect(regions, hasLength(1));
      expect(regions.single.text, contains(sample.selector));
    });
  }
}
