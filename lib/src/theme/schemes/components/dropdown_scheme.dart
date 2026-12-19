part of '../../theme_data.dart';

/// Represents customizable tokens for `Dropdown`.
class DropdownScheme {
  /// Dropdown default trigger height.
  final Dim? height;

  /// Dropdown default trigger width.
  final Dim? width;

  /// Dropdown menu height.
  final Dim? menuHeight;

  /// Dropdown menu background color.
  final Color? menuBackgroundColor;

  /// Dropdown menu option font size.
  final Dim? optionFontSize;

  /// Dropdown menu option padding.
  final Dim? optionPadding;

  /// Creates optional overrides for `Dropdown` tokens.
  const DropdownScheme({
    this.height,
    this.width,
    this.menuHeight,
    this.menuBackgroundColor,
    this.optionFontSize,
    this.optionPadding,
  });

  /// Returns a copy of this scheme with the given fields replaced.
  DropdownScheme copyWith({
    Dim? height,
    Dim? width,
    Dim? menuHeight,
    Color? menuBackgroundColor,
    Dim? optionFontSize,
    Dim? optionPadding,
  }) => DropdownScheme(
    height: height ?? this.height,
    width: width ?? this.width,
    menuHeight: menuHeight ?? this.menuHeight,
    menuBackgroundColor: menuBackgroundColor ?? this.menuBackgroundColor,
    optionFontSize: optionFontSize ?? this.optionFontSize,
    optionPadding: optionPadding ?? this.optionPadding,
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DropdownScheme &&
        other.height == height &&
        other.width == width &&
        other.menuHeight == menuHeight &&
        other.menuBackgroundColor == menuBackgroundColor &&
        other.optionFontSize == optionFontSize &&
        other.optionPadding == optionPadding;
  }

  @override
  int get hashCode => Object.hash(
    height,
    width,
    menuHeight,
    menuBackgroundColor,
    optionFontSize,
    optionPadding,
  );
}
