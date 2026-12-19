part of '../index.dart';

/// Overrides [Button]'s theme tokens for one Button
/// and its descendants.
///
/// Each value replaces the matching `ComponentScheme` token,
/// set as an inline CSS variable. A [Button] property
/// that sets the same value takes precedence.
class ButtonStyle implements NakiStylable {
  /// Button background color.
  final Color? backgroundColor;

  /// Button text color.
  final Color? foregroundColor;

  /// Button height.
  final Dim? height;

  /// Button width.
  final Dim? width;

  /// Background color while the button is hovered.
  /// Setting it turns on the hover state.
  final Color? hoverColor;

  /// Background color while the button is disabled.
  final Color? disabledBackgroundColor;

  /// Border of the button.
  final BorderData? border;

  /// border radius of the button.
  final BorderRadiusData? borderRadius;

  /// Creates a [ButtonStyle].
  const ButtonStyle({
    this.backgroundColor,
    this.foregroundColor,
    this.height,
    this.width,
    this.hoverColor,
    this.disabledBackgroundColor,
    this.border,
    this.borderRadius,
  });

  /// Creates a copy of this [ButtonStyle] with
  /// the given fields replaced.
  ButtonStyle copyWith({
    Color? backgroundColor,
    Color? foregroundColor,
    Dim? height,
    Dim? width,
    Color? hoverColor,
    Color? disabledBackgroundColor,
    BorderData? border,
    BorderRadiusData? borderRadius,
  }) => ButtonStyle(
    backgroundColor: backgroundColor ?? this.backgroundColor,
    foregroundColor: foregroundColor ?? this.foregroundColor,
    height: height ?? this.height,
    width: width ?? this.width,
    hoverColor: hoverColor ?? this.hoverColor,
    disabledBackgroundColor:
        disabledBackgroundColor ?? this.disabledBackgroundColor,
    border: border ?? this.border,
    borderRadius: borderRadius ?? this.borderRadius,
  );

  /// The CSS variables this style overrides.
  @override
  Map<String, String> get props => {
    Tokens.current.buttonBackgroundColor.name: ?backgroundColor?.value,
    Tokens.current.buttonForegroundColor.name: ?foregroundColor?.value,
    Tokens.current.buttonHeight.name: ?height?.cssText,
    Tokens.current.buttonWidth.name: ?width?.cssText,
    Tokens.buttonHoverVariable: ?hoverColor?.value,
    Tokens.current.disabledBgColor.name: ?disabledBackgroundColor?.value,
    Tokens.current.buttonBorder.name: ?border?.value,
    Tokens.current.buttonBorderRadius.name:
        ?borderRadius?.value ?? border?.radius?.value,
  };

  @override
  String get cssText => props.cssText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ButtonStyle &&
          other.backgroundColor == backgroundColor &&
          other.foregroundColor == foregroundColor &&
          other.height == height &&
          other.width == width &&
          other.hoverColor == hoverColor &&
          other.disabledBackgroundColor == disabledBackgroundColor &&
          other.border == border &&
          other.borderRadius == borderRadius;

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    foregroundColor,
    height,
    width,
    hoverColor,
    disabledBackgroundColor,
    border,
    borderRadius,
  );
}
