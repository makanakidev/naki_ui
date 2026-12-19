part of '../../theme_data.dart';

/// Represents customizable tokens for `Snackbar`.
class SnackbarScheme {
  /// Snackbar background color.
  final Color? backgroundColor;

  /// Snackbar foreground color.
  final Color? foregroundColor;

  /// Snackbar border radius.
  final BorderRadiusData? borderRadius;

  /// Snackbar padding.
  final EdgeInsets? padding;

  /// Snackbar distance (in pixels) from the screen edge.
  final double? offset;

  /// Creates optional overrides for `Snackbar` tokens.
  const SnackbarScheme({
    this.backgroundColor,
    this.foregroundColor,
    this.borderRadius,
    this.padding,
    this.offset,
  });

  /// Returns a copy of this scheme with the given fields replaced.
  SnackbarScheme copyWith({
    Color? backgroundColor,
    Color? foregroundColor,
    BorderRadiusData? borderRadius,
    EdgeInsets? padding,
    double? offset,
  }) => SnackbarScheme(
    backgroundColor: backgroundColor ?? this.backgroundColor,
    foregroundColor: foregroundColor ?? this.foregroundColor,
    borderRadius: borderRadius ?? this.borderRadius,
    padding: padding ?? this.padding,
    offset: offset ?? this.offset,
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SnackbarScheme &&
        other.backgroundColor == backgroundColor &&
        other.foregroundColor == foregroundColor &&
        other.borderRadius == borderRadius &&
        other.padding == padding &&
        other.offset == offset;
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    foregroundColor,
    borderRadius,
    padding,
    offset,
  );
}
