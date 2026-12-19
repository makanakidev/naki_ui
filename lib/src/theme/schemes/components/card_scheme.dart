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

  /// Creates optional overrides for `Card` tokens.
  const CardScheme({
    this.backgroundColor,
    this.borderColor,
    this.borderRadius,
    this.glassBlur,
  });

  /// Returns a copy of this scheme with the given fields replaced.
  CardScheme copyWith({
    Color? backgroundColor,
    Color? borderColor,
    BorderRadiusData? borderRadius,
    Dim? glassBlur,
  }) => CardScheme(
    backgroundColor: backgroundColor ?? this.backgroundColor,
    borderColor: borderColor ?? this.borderColor,
    borderRadius: borderRadius ?? this.borderRadius,
    glassBlur: glassBlur ?? this.glassBlur,
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CardScheme &&
        other.backgroundColor == backgroundColor &&
        other.borderColor == borderColor &&
        other.borderRadius == borderRadius &&
        other.glassBlur == glassBlur;
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    borderColor,
    borderRadius,
    glassBlur,
  );
}
