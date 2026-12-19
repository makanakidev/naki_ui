part of '../index.dart';

/// Overrides [Tooltip]'s theme tokens for one Tooltip
/// and its descendants.
///
/// Each value replaces the matching `ComponentScheme`
/// token, set as an inline CSS variable. A [Tooltip]
/// property that sets the same value takes precedence.
class TooltipStyle implements NakiStylable {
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

  /// Creates a [TooltipStyle].
  const TooltipStyle({
    this.backgroundColor,
    this.textColor,
    this.borderRadius,
    this.fontSize,
    this.padding,
  });

  /// Creates a copy of this [TooltipStyle] with
  /// the given fields replaced.
  TooltipStyle copyWith({
    Color? backgroundColor,
    Color? textColor,
    BorderRadiusData? borderRadius,
    Dim? fontSize,
    EdgeInsets? padding,
  }) => TooltipStyle(
    backgroundColor: backgroundColor ?? this.backgroundColor,
    textColor: textColor ?? this.textColor,
    borderRadius: borderRadius ?? this.borderRadius,
    fontSize: fontSize ?? this.fontSize,
    padding: padding ?? this.padding,
  );

  /// The CSS variables this style overrides.
  @override
  Map<String, String> get props => {
    Tokens.current.tooltipBgColor.name: ?backgroundColor?.value,
    Tokens.current.tooltipTextColor.name: ?textColor?.value,
    Tokens.current.tooltipBorderRadius.name: ?borderRadius?.value,
    Tokens.current.tooltipFontSize.name: ?fontSize?.cssText,
    Tokens.current.tooltipPadding.name: ?padding?.value,
  };

  @override
  String get cssText => props.cssText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TooltipStyle &&
          other.backgroundColor == backgroundColor &&
          other.textColor == textColor &&
          other.borderRadius == borderRadius &&
          other.fontSize == fontSize &&
          other.padding == padding;

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    textColor,
    borderRadius,
    fontSize,
    padding,
  );
}
