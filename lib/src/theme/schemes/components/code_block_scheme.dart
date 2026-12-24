part of '../../theme_data.dart';

/// Represents customizable code block colors and styles.
class CodeBlockScheme {
  /// Background color.
  final Color? backgroundColor;

  /// Border radius.
  final BorderRadiusData? borderRadius;

  /// Tab group background color.
  final Color? tabGroupBackgroundColor;

  /// Radius of the tab group's top corners.
  final Dim? tabGroupTopRadius;

  /// Selected tab background color.
  final Color? selectedTabBackgroundColor;

  /// Selected tab text color.
  final Color? selectedTabForegroundColor;

  /// Highlighted line background color.
  final Color? highlightedLineBackgroundColor;

  /// Highlighted line border color.
  final Color? highlightedLineBorderColor;

  /// Font size of the code.
  final Dim? fontSize;

  /// Creates optional overrides for `CodeBlock` tokens.
  const CodeBlockScheme({
    this.backgroundColor,
    this.borderRadius,
    this.tabGroupBackgroundColor,
    this.tabGroupTopRadius,
    this.selectedTabBackgroundColor,
    this.selectedTabForegroundColor,
    this.highlightedLineBackgroundColor,
    this.highlightedLineBorderColor,
    this.fontSize,
  });

  /// Copies this scheme with the supplied values replacing existing ones.
  CodeBlockScheme copyWith({
    Color? backgroundColor,
    BorderRadiusData? borderRadius,
    Color? tabGroupBackgroundColor,
    Dim? tabGroupTopRadius,
    Color? selectedTabBackgroundColor,
    Color? selectedTabForegroundColor,
    Color? highlightedLineBackgroundColor,
    Color? highlightedLineBorderColor,
    Dim? fontSize,
  }) {
    return CodeBlockScheme(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      borderRadius: borderRadius ?? this.borderRadius,
      tabGroupBackgroundColor:
          tabGroupBackgroundColor ?? this.tabGroupBackgroundColor,
      tabGroupTopRadius: tabGroupTopRadius ?? this.tabGroupTopRadius,
      selectedTabBackgroundColor:
          selectedTabBackgroundColor ?? this.selectedTabBackgroundColor,
      selectedTabForegroundColor:
          selectedTabForegroundColor ?? this.selectedTabForegroundColor,
      highlightedLineBackgroundColor:
          highlightedLineBackgroundColor ?? this.highlightedLineBackgroundColor,
      highlightedLineBorderColor:
          highlightedLineBorderColor ?? this.highlightedLineBorderColor,
      fontSize: fontSize ?? this.fontSize,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is CodeBlockScheme &&
        runtimeType == other.runtimeType &&
        backgroundColor == other.backgroundColor &&
        borderRadius == other.borderRadius &&
        tabGroupBackgroundColor == other.tabGroupBackgroundColor &&
        tabGroupTopRadius == other.tabGroupTopRadius &&
        selectedTabBackgroundColor == other.selectedTabBackgroundColor &&
        selectedTabForegroundColor == other.selectedTabForegroundColor &&
        highlightedLineBackgroundColor ==
            other.highlightedLineBackgroundColor &&
        highlightedLineBorderColor == other.highlightedLineBorderColor &&
        fontSize == other.fontSize;
  }

  @override
  int get hashCode =>
      backgroundColor.hashCode ^
      borderRadius.hashCode ^
      tabGroupBackgroundColor.hashCode ^
      tabGroupTopRadius.hashCode ^
      selectedTabBackgroundColor.hashCode ^
      selectedTabForegroundColor.hashCode ^
      highlightedLineBackgroundColor.hashCode ^
      highlightedLineBorderColor.hashCode ^
      fontSize.hashCode;
}
