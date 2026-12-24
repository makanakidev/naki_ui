part of '../index.dart';

/// Overrides [CodeBlock]'s theme tokens for one CodeBlock
/// and its descendants.
///
/// Each value replaces the matching `ComponentScheme` token,
/// set as an inline CSS variable. A [CodeBlock] property
/// that sets the same value takes precedence.
class CodeBlockStyle implements NakiStylable {
  /// Background color.
  final Color? backgroundColor;

  /// Border radius.
  final BorderRadiusData? borderRadius;

  /// Tab group background color.
  final Color? tabGroupBackgroundColor;

  /// Radius of the tab group's top corners
  /// (default: the top-left corner of [borderRadius],
  /// when set). The tabs inside follow it.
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

  /// Creates a [CodeBlockStyle].
  const CodeBlockStyle({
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

  /// Creates a copy of this [CodeBlockStyle] with
  /// the given fields replaced.
  CodeBlockStyle copyWith({
    Color? backgroundColor,
    BorderRadiusData? borderRadius,
    Color? tabGroupBackgroundColor,
    Dim? tabGroupTopRadius,
    Color? selectedTabBackgroundColor,
    Color? selectedTabForegroundColor,
    Color? highlightedLineBackgroundColor,
    Color? highlightedLineBorderColor,
    Dim? fontSize,
  }) => CodeBlockStyle(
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

  /// The CSS variables this style overrides.
  @override
  Map<String, String> get props => {
    Tokens.current.codeBlockBgColor.name: ?backgroundColor?.value,
    Tokens.current.codeBlockBorderRadius.name: ?borderRadius?.value,
    Tokens.current.codeBlockTabGroupBackgroundColor.name:
        ?tabGroupBackgroundColor?.value,
    Tokens.current.codeBlockTabGroupTopRadius.name:
        ?(tabGroupTopRadius ?? borderRadius?.topLeft)?.cssText,
    Tokens.current.codeBlockSelectedTabBackgroundColor.name:
        ?selectedTabBackgroundColor?.value,
    Tokens.current.codeBlockSelectedTabForegroundColor.name:
        ?selectedTabForegroundColor?.value,
    Tokens.current.codeBlockHighlightedLineBackgroundColor.name:
        ?highlightedLineBackgroundColor?.value,
    Tokens.current.codeBlockHighlightedLineBorderColor.name:
        ?highlightedLineBorderColor?.value,
    Tokens.current.codeBlockFontSize.name: ?fontSize?.cssText,
  };

  @override
  String get cssText => props.cssText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CodeBlockStyle &&
          other.backgroundColor == backgroundColor &&
          other.borderRadius == borderRadius &&
          other.tabGroupBackgroundColor == tabGroupBackgroundColor &&
          other.tabGroupTopRadius == tabGroupTopRadius &&
          other.selectedTabBackgroundColor == selectedTabBackgroundColor &&
          other.selectedTabForegroundColor == selectedTabForegroundColor &&
          other.highlightedLineBackgroundColor ==
              highlightedLineBackgroundColor &&
          other.highlightedLineBorderColor == highlightedLineBorderColor &&
          other.fontSize == fontSize;

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    borderRadius,
    tabGroupBackgroundColor,
    tabGroupTopRadius,
    selectedTabBackgroundColor,
    selectedTabForegroundColor,
    highlightedLineBackgroundColor,
    highlightedLineBorderColor,
    fontSize,
  );
}
