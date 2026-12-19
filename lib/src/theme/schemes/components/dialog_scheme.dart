part of '../../theme_data.dart';

/// Represents customizable tokens for `Dialog`.
class DialogScheme {
  /// Dialog background color.
  final Color? backgroundColor;

  /// Dialog border radius.
  final BorderRadiusData? borderRadius;

  /// Dialog content padding.
  final EdgeInsets? padding;

  /// Dialog barrier backdrop color.
  final Color? barrierColor;

  /// Backdrop blur for glass dialogs.
  final Dim? glassBlur;

  /// Creates optional overrides for `Dialog` tokens.
  const DialogScheme({
    this.backgroundColor,
    this.borderRadius,
    this.padding,
    this.barrierColor,
    this.glassBlur,
  });

  /// Returns a copy of this scheme with the given fields replaced.
  DialogScheme copyWith({
    Color? backgroundColor,
    BorderRadiusData? borderRadius,
    EdgeInsets? padding,
    Color? barrierColor,
    Dim? glassBlur,
  }) => DialogScheme(
    backgroundColor: backgroundColor ?? this.backgroundColor,
    borderRadius: borderRadius ?? this.borderRadius,
    padding: padding ?? this.padding,
    barrierColor: barrierColor ?? this.barrierColor,
    glassBlur: glassBlur ?? this.glassBlur,
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DialogScheme &&
        other.backgroundColor == backgroundColor &&
        other.borderRadius == borderRadius &&
        other.padding == padding &&
        other.barrierColor == barrierColor &&
        other.glassBlur == glassBlur;
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    borderRadius,
    padding,
    barrierColor,
    glassBlur,
  );
}
