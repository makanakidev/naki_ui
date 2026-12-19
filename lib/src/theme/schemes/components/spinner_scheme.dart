part of '../../theme_data.dart';

/// Represents customizable tokens for `Spinner`.
class SpinnerScheme {
  /// Spinner size.
  final Dim? size;

  /// Spinner border width.
  final Dim? borderWidth;

  /// Spinner track color.
  final Color? trackColor;

  /// Spinner color.
  final Color? color;

  /// Spinner blade color (for iOS spinner style).
  final Color? bladeColor;

  /// Spinner surface color (for glassmorphism spinner style).
  final Color? surfaceColor;

  /// Strength of the light rim on a glass spinner `in percent`.
  final double? glassRim;

  /// Backdrop blur for glass spinners.
  final Dim? glassBlur;

  /// Creates optional overrides for `Spinner` tokens.
  const SpinnerScheme({
    this.size,
    this.borderWidth,
    this.trackColor,
    this.color,
    this.bladeColor,
    this.surfaceColor,
    this.glassRim,
    this.glassBlur,
  });

  /// Returns a copy of this scheme with the given fields replaced.
  SpinnerScheme copyWith({
    Dim? size,
    Dim? borderWidth,
    Color? trackColor,
    Color? color,
    Color? bladeColor,
    Color? surfaceColor,
    double? glassRim,
    Dim? glassBlur,
  }) => SpinnerScheme(
    size: size ?? this.size,
    borderWidth: borderWidth ?? this.borderWidth,
    trackColor: trackColor ?? this.trackColor,
    color: color ?? this.color,
    bladeColor: bladeColor ?? this.bladeColor,
    surfaceColor: surfaceColor ?? this.surfaceColor,
    glassRim: glassRim ?? this.glassRim,
    glassBlur: glassBlur ?? this.glassBlur,
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SpinnerScheme &&
        other.size == size &&
        other.borderWidth == borderWidth &&
        other.trackColor == trackColor &&
        other.color == color &&
        other.bladeColor == bladeColor &&
        other.surfaceColor == surfaceColor &&
        other.glassRim == glassRim &&
        other.glassBlur == glassBlur;
  }

  @override
  int get hashCode => Object.hash(
    size,
    borderWidth,
    trackColor,
    color,
    bladeColor,
    surfaceColor,
    glassRim,
    glassBlur,
  );
}
