part of '../../theme_data.dart';

/// Represents customizable tokens for `Popover`.
class PopoverScheme {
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

  /// Creates optional overrides for `Popover` tokens.
  const PopoverScheme({
    this.backgroundColor,
    this.textColor,
    this.borderColor,
    this.borderRadius,
    this.padding,
  });

  /// Returns a copy of this scheme with the given
  /// fields replaced.
  PopoverScheme copyWith({
    Color? backgroundColor,
    Color? textColor,
    Color? borderColor,
    BorderRadiusData? borderRadius,
    EdgeInsets? padding,
  }) => PopoverScheme(
    backgroundColor: backgroundColor ?? this.backgroundColor,
    textColor: textColor ?? this.textColor,
    borderColor: borderColor ?? this.borderColor,
    borderRadius: borderRadius ?? this.borderRadius,
    padding: padding ?? this.padding,
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PopoverScheme &&
        other.backgroundColor == backgroundColor &&
        other.textColor == textColor &&
        other.borderColor == borderColor &&
        other.borderRadius == borderRadius &&
        other.padding == padding;
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    textColor,
    borderColor,
    borderRadius,
    padding,
  );
}
