@TestOn('vm')
library;

import 'package:jaspr/dom.dart' show Color;
import 'package:jaspr_test/jaspr_test.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/theme.dart';

import 'fixtures/rendered.dart';

void main() {
  Future<TestRenderElement> pumpSpinner(
    ComponentTester tester,
    Spinner spinner,
  ) async {
    tester.pumpComponent(NakiThemeProvider(builder: (_) => spinner));
    await tester.pump();

    return tester.single('naki-spinner');
  }

  group('Spinner', () {
    testComponents('glass works without a surface color', (tester) async {
      final spinner = await pumpSpinner(tester, const Spinner.glass());

      expect(spinner.attributes?['data-type'], 'glass');
      expect(spinner.style('--naki-spinner-surface-color'), isEmpty);
    });

    testComponents('glass applies a custom surface color', (tester) async {
      final spinner = await pumpSpinner(
        tester,
        const Spinner.glass(surfaceColor: Color('#ffffff')),
      );

      expect(spinner.attributes?['data-type'], 'glass');
      expect(
        spinner.style('--naki-spinner-surface-color'),
        'rgb(from #ffffff r g b / 0.4)',
      );
    });

    testComponents('surfaceColor keeps enabling glass', (tester) async {
      final spinner = await pumpSpinner(
        tester,
        const Spinner(surfaceColor: Color('#ffffff')),
      );

      expect(spinner.attributes?['data-type'], 'glass');
    });

    testComponents('other spinners are not glass', (tester) async {
      final spinner = await pumpSpinner(tester, const Spinner());

      expect(spinner.attributes?['data-type'], 'rounded');
    });
  });
}
