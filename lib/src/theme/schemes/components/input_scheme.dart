part of '../../theme_data.dart';

/// Represents customizable tokens shared by input
/// components and `Dropdown`.
class InputScheme {
  /// Height of input components.
  final Dim? height;

  /// Color of text in input components.
  final Color? textColor;

  /// Border radius of input components and `Dropdown`.
  final BorderRadiusData? borderRadius;

  /// Border of input components and `Dropdown`.
  final BorderData? border;

  /// Label color.
  final Color? labelColor;

  /// Font size of input components and `Dropdown`.
  final Dim? fontSize;

  /// Background color of input components and `Dropdown`.
  final Color? backgroundColor;

  /// Opacity of input placeholder text, from 0 to 1.
  final double? placeholderOpacity;

  /// Creates optional overrides for shared input tokens.
  const InputScheme({
    this.height,
    this.textColor,
    this.borderRadius,
    this.border,
    this.labelColor,
    this.fontSize,
    this.backgroundColor,
    this.placeholderOpacity,
  });

  /// Returns a copy of this scheme with the given fields replaced.
  InputScheme copyWith({
    Dim? height,
    Color? textColor,
    BorderRadiusData? borderRadius,
    BorderData? border,
    Color? labelColor,
    Dim? fontSize,
    Color? backgroundColor,
    double? placeholderOpacity,
  }) => InputScheme(
    height: height ?? this.height,
    textColor: textColor ?? this.textColor,
    borderRadius: borderRadius ?? this.borderRadius,
    border: border ?? this.border,
    labelColor: labelColor ?? this.labelColor,
    fontSize: fontSize ?? this.fontSize,
    backgroundColor: backgroundColor ?? this.backgroundColor,
    placeholderOpacity: placeholderOpacity ?? this.placeholderOpacity,
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is InputScheme &&
        other.height == height &&
        other.textColor == textColor &&
        other.borderRadius == borderRadius &&
        other.border == border &&
        other.labelColor == labelColor &&
        other.fontSize == fontSize &&
        other.backgroundColor == backgroundColor &&
        other.placeholderOpacity == placeholderOpacity;
  }

  @override
  int get hashCode => Object.hash(
    height,
    textColor,
    borderRadius,
    border,
    labelColor,
    fontSize,
    backgroundColor,
    placeholderOpacity,
  );
}
