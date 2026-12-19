part of '../index.dart';

/// Overrides [Popover]'s theme tokens for one Popover
/// and its descendants.
///
/// Each value replaces the matching `ComponentScheme` token,
/// set as an inline CSS variable. A [Popover] property
/// that sets the same value takes precedence.
class PopoverStyle implements NakiStylable {
  /// Popover background color.
  final Color? backgroundColor;

  /// Popover text color.
  final Color? textColor;

  /// Popover border color.
  final Color? borderColor;

  /// Popover border radius.
  final BorderRadiusData? borderRadius;

  /// Popover padding.
  final EdgeInsets? padding;

  /// Creates a [PopoverStyle].
  const PopoverStyle({
    this.backgroundColor,
    this.textColor,
    this.borderColor,
    this.borderRadius,
    this.padding,
  });

  /// Creates a copy of this [PopoverStyle] with the
  /// given fields replaced.
  PopoverStyle copyWith({
    Color? backgroundColor,
    Color? textColor,
    Color? borderColor,
    BorderRadiusData? borderRadius,
    EdgeInsets? padding,
  }) => PopoverStyle(
    backgroundColor: backgroundColor ?? this.backgroundColor,
    textColor: textColor ?? this.textColor,
    borderColor: borderColor ?? this.borderColor,
    borderRadius: borderRadius ?? this.borderRadius,
    padding: padding ?? this.padding,
  );

  /// The CSS variables this style overrides.
  @override
  Map<String, String> get props => {
    Tokens.current.popoverBgColor.name: ?backgroundColor?.value,
    Tokens.current.popoverTextColor.name: ?textColor?.value,
    Tokens.current.popoverBorderColor.name: ?borderColor?.value,
    Tokens.current.popoverBorderRadius.name: ?borderRadius?.value,
    Tokens.current.popoverPadding.name: ?padding?.value,
  };

  @override
  String get cssText => props.cssText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PopoverStyle &&
          other.backgroundColor == backgroundColor &&
          other.textColor == textColor &&
          other.borderColor == borderColor &&
          other.borderRadius == borderRadius &&
          other.padding == padding;

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    textColor,
    borderColor,
    borderRadius,
    padding,
  );
}
