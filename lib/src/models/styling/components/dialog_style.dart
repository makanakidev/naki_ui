part of '../index.dart';

/// Overrides [Dialog]'s theme tokens for one Dialog
/// and its descendants.
///
/// Each value replaces the matching `ComponentScheme` token,
/// set as an inline CSS variable. A [Dialog] property that
/// sets the same value takes precedence.
class DialogStyle implements NakiStylable {
  /// Dialog background color.
  final Color? backgroundColor;

  /// Dialog border radius.
  final BorderRadiusData? borderRadius;

  /// Dialog content padding.
  final EdgeInsets? padding;

  /// Dialog barrier backdrop color.
  final Color? barrierColor;

  /// Backdrop blur for glass dialogs.
  final Dim? glassBlur;

  /// Backdrop blur for dialog barrier.
  final Dim? barrierBlur;

  /// Creates a [DialogStyle].
  const DialogStyle({
    this.backgroundColor,
    this.borderRadius,
    this.padding,
    this.barrierColor,
    this.glassBlur,
    this.barrierBlur,
  });

  /// Creates a copy of this [DialogStyle] with the
  /// given fields replaced.
  DialogStyle copyWith({
    Color? backgroundColor,
    BorderRadiusData? borderRadius,
    EdgeInsets? padding,
    Color? barrierColor,
    Dim? glassBlur,
    Dim? barrierBlur,
  }) => DialogStyle(
    backgroundColor: backgroundColor ?? this.backgroundColor,
    borderRadius: borderRadius ?? this.borderRadius,
    padding: padding ?? this.padding,
    barrierColor: barrierColor ?? this.barrierColor,
    glassBlur: glassBlur ?? this.glassBlur,
    barrierBlur: barrierBlur ?? this.barrierBlur,
  );

  /// The CSS variables this style overrides.
  @override
  Map<String, String> get props => {
    Tokens.current.dialogBgColor.name: ?backgroundColor?.value,
    Tokens.current.dialogBorderRadius.name: ?borderRadius?.value,
    Tokens.current.dialogPadding.name: ?padding?.value,
    Tokens.current.dialogBarrierBg.name: ?barrierColor?.value,
    Tokens.current.dialogGlassBlur.name: ?glassBlur?.cssText,
    Tokens.current.barrierBlur.name: ?barrierBlur?.cssText,
  };

  @override
  String get cssText => props.cssText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DialogStyle &&
          other.backgroundColor == backgroundColor &&
          other.borderRadius == borderRadius &&
          other.padding == padding &&
          other.barrierColor == barrierColor &&
          other.glassBlur == glassBlur &&
          other.barrierBlur == barrierBlur;

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    borderRadius,
    padding,
    barrierColor,
    glassBlur,
    barrierBlur,
  );
}
