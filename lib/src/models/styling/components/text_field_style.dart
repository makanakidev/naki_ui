part of '../index.dart';

/// Overrides [TextField]'s theme tokens for one
/// TextField and its descendants.
///
/// Each value replaces the matching `ComponentScheme`
/// token, set as an inline CSS variable. A [TextField]
/// property that sets the same value takes precedence.
class TextFieldStyle implements NakiStylable {
  /// Input height.
  final Dim? height;

  /// Input text color.
  final Color? textColor;

  /// Label color.
  final Color? labelColor;

  /// Input font size.
  final Dim? fontSize;

  /// Input background color.
  final Color? backgroundColor;

  /// Opacity of input placeholder text, from 0 to 1.
  final double? placeholderOpacity;

  /// Border configuration.
  final BorderData? border;

  /// Creates a [TextFieldStyle].
  const TextFieldStyle({
    this.height,
    this.textColor,
    this.labelColor,
    this.fontSize,
    this.backgroundColor,
    this.placeholderOpacity,
    this.border,
  });

  /// Creates a copy of this [TextFieldStyle] with
  /// the given fields replaced.
  TextFieldStyle copyWith({
    Dim? height,
    Color? textColor,
    Color? labelColor,
    Dim? fontSize,
    Color? backgroundColor,
    double? placeholderOpacity,
    BorderData? border,
  }) => TextFieldStyle(
    height: height ?? this.height,
    textColor: textColor ?? this.textColor,
    labelColor: labelColor ?? this.labelColor,
    fontSize: fontSize ?? this.fontSize,
    backgroundColor: backgroundColor ?? this.backgroundColor,
    placeholderOpacity: placeholderOpacity ?? this.placeholderOpacity,
    border: border ?? this.border,
  );

  /// The CSS variables this style overrides.
  @override
  Map<String, String> get props => {
    Tokens.current.inputHeight.name: ?height?.cssText,
    Tokens.current.inputTextColor.name: ?textColor?.value,
    Tokens.current.labelColor.name: ?labelColor?.value,
    Tokens.current.fontSizeInput.name: ?fontSize?.cssText,
    Tokens.current.fieldBackgroundColor.name: ?backgroundColor?.value,
    Tokens.current.placeholderOpacity.name: ?placeholderOpacity?.toCleanString,
  };

  @override
  String get cssText => props.cssText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TextFieldStyle &&
          other.height == height &&
          other.textColor == textColor &&
          other.labelColor == labelColor &&
          other.fontSize == fontSize &&
          other.backgroundColor == backgroundColor &&
          other.placeholderOpacity == placeholderOpacity &&
          other.border == border;

  @override
  int get hashCode => Object.hash(
    height,
    textColor,
    labelColor,
    fontSize,
    backgroundColor,
    placeholderOpacity,
    border,
  );
}
