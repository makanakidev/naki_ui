import 'theme_data.dart' show NakiThemeData, SpacingScheme, TypographyScheme;
import 'tokens.dart';

/// Tokens built from a [NakiThemeData].
abstract interface class ThemedTokens {
  /// The theme these tokens apply.
  NakiThemeData get theme;
}

/// The spacing, font size and line height steps of [Tokens].
extension TokenSteps on Tokens {
  /// The spacing steps, in pixels, on a 4px rhythm.
  static const paceSteps = [
    0, 2, 4, 6, 8, 12, //
    16, 20, 24, 32, 40, //
    48, 64, 80, 96,
  ];

  /// The font size steps, in pixels.
  static const fontSteps = [12, 14, 16, 18, 20, 24, 30, 36, 48];

  /// The line height steps, in pixels.
  static const lineSteps = [16, 20, 21, 24, 28, 32, 36, 44, 56];

  /// Spacing of [px] pixels, one of [paceSteps]
  /// (CSS variable: `--naki-pace-<px>`, e.g. `--naki-pace-16` is 16px).
  ///
  /// Throws an [ArgumentError] when [px] isn't one of [paceSteps].
  Token pace(int px) {
    if (!paceSteps.contains(px)) {
      throw ArgumentError.value(px, 'px', 'Not one of TokenSteps.paceSteps');
    }

    return Token(
      value: _spacingValue(px) ?? '${px}px',
      name: '--naki-pace-$px',
    );
  }

  /// Font size of [px] pixels, one of [fontSteps]
  /// (CSS variable: `--naki-font-<px>`).
  ///
  /// Throws an [ArgumentError] when [px] isn't one of [fontSteps].
  Token font(int px) {
    if (!fontSteps.contains(px)) {
      throw ArgumentError.value(px, 'px', 'Not one of TokenSteps.fontSteps');
    }

    return Token(
      value: _typographyValue(px) ?? '${px}px',
      name: '--naki-font-$px',
    );
  }

  /// Line height of [px] pixels, one of [lineSteps]
  /// (CSS variable: `--naki-line-<px>`).
  ///
  /// Throws an [ArgumentError] when [px] isn't one of [lineSteps].
  Token line(int px) {
    if (!lineSteps.contains(px)) {
      throw ArgumentError.value(px, 'px', 'Not one of TokenSteps.lineSteps');
    }

    return Token(value: '${px}px', name: '--naki-line-$px');
  }

  /// The [SpacingScheme] size the theme sets for the `pace` step [px]
  /// if any: each padding size, else the margin of the same size.
  String? _spacingValue(int px) {
    final spacing = switch (this) {
      ThemedTokens(:final theme) => theme.spacing,
      _ => null,
    };

    return switch (px) {
      8 => spacing?.paddingXs?.cssText ?? spacing?.marginXs?.cssText,
      12 => spacing?.paddingSm?.cssText ?? spacing?.marginSm?.cssText,
      20 => spacing?.paddingMd?.cssText ?? spacing?.marginMd?.cssText,
      40 => spacing?.paddingLg?.cssText ?? spacing?.marginLg?.cssText,
      _ => null,
    };
  }

  /// The [TypographyScheme] font size the theme sets for
  /// the `font` step [px], if any.
  String? _typographyValue(int px) {
    final typography = switch (this) {
      ThemedTokens(:final theme) => theme.typography,
      _ => null,
    };

    return switch (px) {
      12 => typography?.fontSizeSm?.cssText,
      14 => typography?.fontSizeMd?.cssText,
      16 => typography?.fontSizeLg?.cssText,
      18 => typography?.fontSizeXl?.cssText,
      20 => typography?.fontSize2xl?.cssText,
      24 => typography?.fontSize3xl?.cssText,
      30 => typography?.fontSize4xl?.cssText,
      36 => typography?.fontSize5xl?.cssText,
      _ => null,
    };
  }
}
