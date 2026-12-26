import 'package:naki_ui/theme.dart';
import 'package:test/test.dart';

void main() {
  group('Dim.important', () {
    test('adds the declaration to any dimension', () {
      expect(const Dim.px(500).important.cssText, '500px !important');
      expect(const Dim.percent(50).important.cssText, '50% !important');
      expect(Dim.auto.important.cssText, 'auto !important');
      expect(Dim.zero.important.cssText, '0 !important');
      expect(
        const Dim.raw('calc(100% - 48px)').important.cssText,
        'calc(100% - 48px) !important',
      );
      expect(
        const Dim.variable('--gap', defaultValue: '8px').important.cssText,
        'var(--gap, 8px) !important',
      );
    });

    test('leaves the original dimension unchanged', () {
      const dim = Dim.px(500);

      expect(dim.important.isImportant, isTrue);
      expect(dim.isImportant, isFalse);
      expect(dim.cssText, '500px');
    });

    test('returns the same instance when already important', () {
      final dim = const Dim.px(500).important;

      expect(identical(dim.important, dim), isTrue);
    });

    test('is part of equality', () {
      expect(const Dim.px(500).important, isNot(const Dim.px(500)));
      expect(const Dim.px(500).important, const Dim.px(500).important);
      expect(
        const Dim(500, unit: 'px', important: true),
        const Dim.px(500).important,
      );
    });

    test('survives copyWith and arithmetic', () {
      final dim = const Dim.px(10).important;

      expect(dim.copyWith(value: 20).cssText, '20px !important');
      expect((dim + const Dim.px(5)).cssText, '15px !important');
      expect((dim - const Dim.px(5)).cssText, '5px !important');
      expect((dim * 2).cssText, '20px !important');
      expect((dim / 2).cssText, '5px !important');
      expect(dim.copyWith(important: false).cssText, '10px');
    });
  });

  test('named constructors stay constant and keep their units', () {
    const dims = <(Dim, String)>[
      (Dim.px(1), '1px'),
      (Dim.percent(1), '1%'),
      (Dim.em(1), '1em'),
      (Dim.rem(1), '1rem'),
      (Dim.vw(1), '1vw'),
      (Dim.vh(1), '1vh'),
      (Dim.vmin(1), '1vmin'),
      (Dim.vmax(1), '1vmax'),
      (Dim.dvh(1), '1dvh'),
      (Dim.dvw(1), '1dvw'),
      (Dim.svh(1), '1svh'),
      (Dim.svw(1), '1svw'),
      (Dim.lvh(1), '1lvh'),
      (Dim.lvw(1), '1lvw'),
      (Dim.deg(1), '1deg'),
      (Dim.rad(1), '1rad'),
      (Dim.grad(1), '1grad'),
      (Dim.maxContent, 'max-content'),
      (Dim.minContent, 'min-content'),
      (Dim.fitContent, 'fit-content'),
      (Dim.zero, '0'),
      (Dim.inherit, 'inherit'),
      (Dim.auto, 'auto'),
      (Dim.normal, 'normal'),
      (Dim.raw('calc(1px)'), 'calc(1px)'),
      (Dim.variable('--gap'), 'var(--gap)'),
    ];

    for (final (dim, css) in dims) {
      expect(dim.cssText, css);
    }
  });

  group('rounding', () {
    test('keeps small values exact', () {
      expect(const Dim.em(-0.045).cssText, '-0.045em');
      expect(const Dim.em(0.0125).cssText, '0.0125em');
    });

    test('drops floating-point noise', () {
      expect(Dim.px(0.1 + 0.2).cssText, '0.3px');
      expect(Dim.px(100 / 3).cssText, '33.3333px');
    });

    test('drops a whole number\'s decimals', () {
      expect(const Dim.px(12.0).cssText, '12px');
    });
  });

  group('CSS functions', () {
    test('clamp keeps its three values in order', () {
      expect(
        Dim.clamp(
          const Dim.px(28),
          const Dim.vw(6.4),
          const Dim.px(92),
        ).cssText,
        'clamp(28px, 6.4vw, 92px)',
      );
    });

    test('min and max join their values', () {
      expect(
        Dim.min([const Dim.px(560), const Dim.vw(100)]).cssText,
        'min(560px, 100vw)',
      );
      expect(
        Dim.max([
          const Dim.px(16),
          const Dim.raw('env(safe-area-inset-left)'),
        ]).cssText,
        'max(16px, env(safe-area-inset-left))',
      );
    });

    test('a single value needs no function', () {
      expect(Dim.min([const Dim.px(16)]), const Dim.px(16));
      expect(Dim.max([Dim.auto]), Dim.auto);
    });

    test('calc trims its expression', () {
      expect(Dim.calc(' 100svh - 316px ').cssText, 'calc(100svh - 316px)');
    });

    test('functions nest', () {
      expect(
        Dim.clamp(
          const Dim.px(320),
          Dim.calc('100svh - 316px'),
          const Dim.px(540),
        ).cssText,
        'clamp(320px, calc(100svh - 316px), 540px)',
      );
    });

    test('important stays outside the function', () {
      expect(
        Dim.min([const Dim.px(300), const Dim.vw(72).important]).cssText,
        'min(300px, 72vw)',
      );
      expect(
        Dim.clamp(
          const Dim.px(1),
          const Dim.px(2),
          const Dim.px(3),
        ).important.cssText,
        'clamp(1px, 2px, 3px) !important',
      );
    });
  });
}
