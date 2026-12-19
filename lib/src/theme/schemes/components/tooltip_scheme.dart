part of '../../theme_data.dart';

/// Represents customizable tokens for `Tooltip`.
class TooltipScheme {
  /// Tooltip background color.
  final Color? backgroundColor;

  /// Tooltip text color.
  final Color? textColor;

  /// Tooltip border radius.
  final BorderRadiusData? borderRadius;

  /// Tooltip font size.
  final Dim? fontSize;

  /// Tooltip padding.
  final EdgeInsets? padding;

  /// Creates optional overrides for `Tooltip` tokens.
  const TooltipScheme({
    this.backgroundColor,
    this.textColor,
    this.borderRadius,
    this.fontSize,
    this.padding,
  });

  /// Returns a copy of this scheme with the given fields replaced.
  TooltipScheme copyWith({
    Color? backgroundColor,
    Color? textColor,
    BorderRadiusData? borderRadius,
    Dim? fontSize,
    EdgeInsets? padding,
  }) => TooltipScheme(
    backgroundColor: backgroundColor ?? this.backgroundColor,
    textColor: textColor ?? this.textColor,
    borderRadius: borderRadius ?? this.borderRadius,
    fontSize: fontSize ?? this.fontSize,
    padding: padding ?? this.padding,
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TooltipScheme &&
        other.backgroundColor == backgroundColor &&
        other.textColor == textColor &&
        other.borderRadius == borderRadius &&
        other.fontSize == fontSize &&
        other.padding == padding;
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    textColor,
    borderRadius,
    fontSize,
    padding,
  );
}
