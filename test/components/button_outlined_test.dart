import 'package:jaspr/dom.dart';
import 'package:jaspr_test/jaspr_test.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/theme.dart' show BorderData, ButtonStyle;

void main() {
  group('Button.outlined', () {
    const outline = BorderData(color: Colors.blue);

    test('has a transparent background by default', () {
      final button = Button.outlined(outline, child: const NakiText('Add'));

      expect(button.backgroundColor, Colors.transparent);
    });

    test('keeps a background that is set', () {
      final button = Button.outlined(
        outline,
        backgroundColor: Colors.red,
        child: const NakiText('Add'),
      );

      expect(button.backgroundColor, Colors.red);
    });

    test("leaves the background to the style's", () {
      final button = Button.outlined(
        outline,
        style: const ButtonStyle(backgroundColor: Colors.red),
        child: const NakiText('Add'),
      );

      expect(button.backgroundColor, isNull);
    });
  });
}
