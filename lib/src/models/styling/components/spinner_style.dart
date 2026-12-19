part of '../index.dart';

/// Overrides [Spinner]'s theme tokens for one Spinner
/// and its descendants.
///
/// Each value replaces the matching `ComponentScheme` token,
/// set as an inline CSS variable. A [Spinner] property
/// that sets the same value takes precedence.
class SpinnerStyle implements NakiStylable {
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

  /// Creates a [SpinnerStyle].
  const SpinnerStyle({
    this.size,
    this.borderWidth,
    this.trackColor,
    this.color,
    this.bladeColor,
    this.surfaceColor,
    this.glassRim,
    this.glassBlur,
  });

  /// Creates a copy of this [SpinnerStyle] with
  /// the given fields replaced.
  SpinnerStyle copyWith({
    Dim? size,
    Dim? borderWidth,
    Color? trackColor,
    Color? color,
    Color? bladeColor,
    Color? surfaceColor,
    double? glassRim,
    Dim? glassBlur,
  }) => SpinnerStyle(
    size: size ?? this.size,
    borderWidth: borderWidth ?? this.borderWidth,
    trackColor: trackColor ?? this.trackColor,
    color: color ?? this.color,
    bladeColor: bladeColor ?? this.bladeColor,
    surfaceColor: surfaceColor ?? this.surfaceColor,
    glassRim: glassRim ?? this.glassRim,
    glassBlur: glassBlur ?? this.glassBlur,
  );

  /// The CSS variables this style overrides.
  @override
  Map<String, String> get props => {
    Tokens.current.spinnerSize.name: ?size?.cssText,
    Tokens.current.spinnerBorderWidth.name: ?borderWidth?.cssText,
    Tokens.current.spinnerTrackColor.name: ?trackColor?.value,
    Tokens.current.spinnerColor.name: ?color?.value,
    Tokens.current.spinnerBladeColor.name: ?bladeColor?.value,
    Tokens.current.spinnerSurfaceColor.name: ?surfaceColor?.value,
    Tokens.current.spinnerGlassRim.name: ?glassRim?.toPct,
    Tokens.current.spinnerGlassBlur.name: ?glassBlur?.cssText,
  };

  @override
  String get cssText => props.cssText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SpinnerStyle &&
          other.size == size &&
          other.borderWidth == borderWidth &&
          other.trackColor == trackColor &&
          other.color == color &&
          other.bladeColor == bladeColor &&
          other.surfaceColor == surfaceColor &&
          other.glassRim == glassRim &&
          other.glassBlur == glassBlur;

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
