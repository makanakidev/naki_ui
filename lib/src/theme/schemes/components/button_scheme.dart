part of '../../theme_data.dart';

/// Represents customizable tokens for `Button`.
class ButtonScheme {
  /// Button background color.
  final Color? backgroundColor;

  /// Button text color.
  final Color? foregroundColor;

  /// Button height.
  final Dim? height;

  /// Button width.
  final Dim? width;

  /// Button border radius.
  final BorderRadiusData? borderRadius;

  /// Button border.
  final BorderData? border;

  /// Creates optional overrides for `Button` tokens.
  const ButtonScheme({
    this.backgroundColor,
    this.foregroundColor,
    this.height,
    this.width,
    this.borderRadius,
    this.border,
  });

  /// Returns a copy of this scheme with the given fields replaced.
  ButtonScheme copyWith({
    Color? backgroundColor,
    Color? foregroundColor,
    Dim? height,
    Dim? width,
    BorderRadiusData? borderRadius,
    BorderData? border,
  }) => ButtonScheme(
    backgroundColor: backgroundColor ?? this.backgroundColor,
    foregroundColor: foregroundColor ?? this.foregroundColor,
    height: height ?? this.height,
    width: width ?? this.width,
    borderRadius: borderRadius ?? this.borderRadius,
    border: border ?? this.border,
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ButtonScheme &&
        other.backgroundColor == backgroundColor &&
        other.foregroundColor == foregroundColor &&
        other.height == height &&
        other.width == width &&
        other.borderRadius == borderRadius &&
        other.border == border;
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    foregroundColor,
    height,
    width,
    borderRadius,
    border,
  );
}
