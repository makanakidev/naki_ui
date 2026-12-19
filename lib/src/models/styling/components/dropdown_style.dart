part of '../index.dart';

/// Overrides [Dropdown]'s theme tokens for one Dropdown
/// and its descendants.
///
/// Each value replaces the matching `ComponentScheme` token,
/// set as an inline CSS variable. A [Dropdown] property
/// that sets the same value takes precedence.
class DropdownStyle implements NakiStylable {
  /// Dropdown default trigger height.
  final Dim? height;

  /// Dropdown default trigger width.
  final Dim? width;

  /// Dropdown menu height.
  final Dim? menuHeight;

  /// Dropdown menu background color.
  final Color? menuBackgroundColor;

  /// Dropdown option font size.
  final Dim? optionFontSize;

  /// Dropdown option padding.
  final Dim? optionPadding;

  /// Text style of the trigger's text
  /// (**supported properties**: `fontSize`, `color`).
  final TextStyle? textStyle;

  /// Creates a [DropdownStyle].
  const DropdownStyle({
    this.height,
    this.width,
    this.menuHeight,
    this.menuBackgroundColor,
    this.optionFontSize,
    this.optionPadding,
    this.textStyle,
  });

  /// Creates a copy of this [DropdownStyle] with
  /// the given fields replaced.
  DropdownStyle copyWith({
    Dim? height,
    Dim? width,
    Dim? menuHeight,
    Color? menuBackgroundColor,
    Dim? optionFontSize,
    Dim? optionPadding,
    TextStyle? textStyle,
  }) => DropdownStyle(
    height: height ?? this.height,
    width: width ?? this.width,
    menuHeight: menuHeight ?? this.menuHeight,
    menuBackgroundColor: menuBackgroundColor ?? this.menuBackgroundColor,
    optionFontSize: optionFontSize ?? this.optionFontSize,
    optionPadding: optionPadding ?? this.optionPadding,
    textStyle: textStyle ?? this.textStyle,
  );

  /// The CSS variables this style overrides.
  @override
  Map<String, String> get props => {
    Tokens.current.dropdownHeight.name: ?height?.cssText,
    Tokens.current.dropdownWidth.name: ?width?.cssText,
    Tokens.current.dropdownMenuHeight.name: ?menuHeight?.cssText,
    Tokens.current.dropdownMenuBgColor.name: ?menuBackgroundColor?.value,
    Tokens.current.dropdownOptionFontSize.name: ?optionFontSize?.cssText,
    Tokens.current.dropdownOptionPadding.name: ?optionPadding?.cssText,
  };

  @override
  String get cssText => props.cssText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DropdownStyle &&
          other.height == height &&
          other.width == width &&
          other.menuHeight == menuHeight &&
          other.menuBackgroundColor == menuBackgroundColor &&
          other.optionFontSize == optionFontSize &&
          other.optionPadding == optionPadding &&
          other.textStyle == textStyle;

  @override
  int get hashCode => Object.hash(
    height,
    width,
    menuHeight,
    menuBackgroundColor,
    optionFontSize,
    optionPadding,
    textStyle,
  );
}
