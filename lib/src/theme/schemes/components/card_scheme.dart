part of '../../theme_data.dart';

/// Represents customizable tokens for `Card`.
class CardScheme {
  /// Card background color.
  final Color? backgroundColor;

  /// Border color of an outlined card.
  final Color? borderColor;

  /// Card border radius.
  final BorderRadiusData? borderRadius;

  /// Backdrop blur for glass cards.
  final Dim? glassBlur;

  /// How much of the card background colour
  /// a glass card keeps, in percent.
  final double? glassTint;

  /// Creates optional overrides for `Card` tokens.
  const CardScheme({
    this.backgroundColor,
    this.borderColor,
    this.borderRadius,
    this.glassBlur,
    this.glassTint,
  });

  /// Returns a copy of this scheme with the given fields replaced.
  CardScheme copyWith({
    Color? backgroundColor,
    Color? borderColor,
    BorderRadiusData? borderRadius,
    Dim? glassBlur,
    double? glassTint,
  }) => CardScheme(
    backgroundColor: backgroundColor ?? this.backgroundColor,
    borderColor: borderColor ?? this.borderColor,
    borderRadius: borderRadius ?? this.borderRadius,
    glassBlur: glassBlur ?? this.glassBlur,
    glassTint: glassTint ?? this.glassTint,
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CardScheme &&
        other.backgroundColor == backgroundColor &&
        other.borderColor == borderColor &&
        other.borderRadius == borderRadius &&
        other.glassBlur == glassBlur &&
        other.glassTint == glassTint;
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    borderColor,
    borderRadius,
    glassBlur,
    glassTint,
  );
}
