import 'package:naki_ui/framework.dart' show TextWrapStyle;
import 'package:naki_ui/theme.dart';
import 'package:test/test.dart';

void main() {
  group('TextStyle text-wrap', () {
    test('wraps when maxLines clamps', () {
      expect(const TextStyle(maxLines: 2).props['text-wrap'], 'wrap');
      expect(const TextStyle(maxLines: 1).props['text-wrap'], 'wrap');
    });

    test('softWrap false wins over maxLines', () {
      final props = const TextStyle(maxLines: 2, softWrap: false).props;
      expect(props['text-wrap'], 'nowrap');
    });

    test('is left to inherit by default', () {
      expect(const TextStyle().props.containsKey('text-wrap'), isFalse);
    });

    test('softWrap false disables wrapping', () {
      expect(const TextStyle(softWrap: false).props['text-wrap'], 'nowrap');
    });

    test('maxLines 0 does not clamp', () {
      expect(
        const TextStyle(maxLines: 0).props.containsKey('text-wrap'),
        isFalse,
      );
    });
  });

  group('wrapStyle and tabularFigures', () {
    test('emit text-wrap-style and font-variant-numeric', () {
      final props = const TextStyle(
        wrapStyle: TextWrapStyle.balance,
        tabularFigures: true,
      ).props;

      expect(props['text-wrap-style'], 'balance');
      expect(props['font-variant-numeric'], 'tabular-nums');
    });

    test('false asks for proportional digits, null for none', () {
      expect(
        const TextStyle(tabularFigures: false).props['font-variant-numeric'],
        'proportional-nums',
      );
      expect(
        const TextStyle().props.containsKey('font-variant-numeric'),
        isFalse,
      );
    });

    test('the wrap style comes after the text-wrap shorthand', () {
      final keys = const TextStyle(
        maxLines: 2,
        wrapStyle: TextWrapStyle.pretty,
      ).props.keys.toList();

      expect(
        keys.indexOf('text-wrap-style'),
        greaterThan(keys.indexOf('text-wrap')),
      );
    });

    test('no wrap style without soft wrapping', () {
      expect(
        const TextStyle(
          softWrap: false,
          wrapStyle: TextWrapStyle.balance,
        ).props.containsKey('text-wrap-style'),
        isFalse,
      );
    });

    test('combineWith and copyWith keep both', () {
      final style = const TextStyle(
        wrapStyle: TextWrapStyle.balance,
      ).combineWith(const TextStyle(tabularFigures: true));

      expect(style.wrapStyle, TextWrapStyle.balance);
      expect(style.copyWith().tabularFigures, isTrue);
    });
  });
}
