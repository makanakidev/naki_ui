part of '../index.dart';

/// Overrides [Snackbar]'s theme tokens for one Snackbar
/// and its descendants.
///
/// Each value replaces the matching `ComponentScheme` token,
/// set as anvinline CSS variable. A [Snackbar] property that
/// sets the same value takes precedence.
class SnackbarStyle implements NakiStylable {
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

  /// Creates a [SnackbarStyle].
  const SnackbarStyle({
    this.backgroundColor,
    this.foregroundColor,
    this.borderRadius,
    this.padding,
    this.offset,
  });

  /// Creates a copy of this [SnackbarStyle] with
  /// the given fields replaced.
  SnackbarStyle copyWith({
    Color? backgroundColor,
    Color? foregroundColor,
    BorderRadiusData? borderRadius,
    EdgeInsets? padding,
    double? offset,
  }) => SnackbarStyle(
    backgroundColor: backgroundColor ?? this.backgroundColor,
    foregroundColor: foregroundColor ?? this.foregroundColor,
    borderRadius: borderRadius ?? this.borderRadius,
    padding: padding ?? this.padding,
    offset: offset ?? this.offset,
  );

  /// The CSS variables this style overrides.
  @override
  Map<String, String> get props => {
    Tokens.current.snackbarBgColor.name: ?backgroundColor?.value,
    Tokens.current.snackbarForegroundColor.name: ?foregroundColor?.value,
    Tokens.current.snackbarBorderRadius.name: ?borderRadius?.value,
    Tokens.current.snackbarPadding.name: ?padding?.value,
    Tokens.current.snackbarOffset.name: ?offset?.toPx,
  };

  @override
  String get cssText => props.cssText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SnackbarStyle &&
          other.backgroundColor == backgroundColor &&
          other.foregroundColor == foregroundColor &&
          other.borderRadius == borderRadius &&
          other.padding == padding &&
          other.offset == offset;

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    foregroundColor,
    borderRadius,
    padding,
    offset,
  );
}
