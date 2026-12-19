part of '../index.dart';

/// Overrides [BottomSheet]'s theme tokens for one
/// BottomSheet and its descendants.
///
/// Each value replaces the matching `ComponentScheme` token,
/// set as an inline CSS variable. A [BottomSheet] property
/// that sets the same value takes precedence.
class BottomSheetStyle implements NakiStylable {
  /// Bottom sheet background color.
  final Color? backgroundColor;

  /// Bottom sheet max height.
  final Dim? maxHeight;

  /// Bottom sheet corner radius.
  final BorderRadiusData? borderRadius;

  /// Bottom sheet barrier backdrop color.
  final Color? barrierColor;

  /// Bottom sheet drag handle color.
  final Color? handleColor;

  /// Creates a [BottomSheetStyle].
  const BottomSheetStyle({
    this.backgroundColor,
    this.maxHeight,
    this.borderRadius,
    this.barrierColor,
    this.handleColor,
  });

  /// Creates a copy of this [BottomSheetStyle] with
  /// the given fields replaced.
  BottomSheetStyle copyWith({
    Color? backgroundColor,
    Dim? maxHeight,
    BorderRadiusData? borderRadius,
    Color? barrierColor,
    Color? handleColor,
  }) => BottomSheetStyle(
    backgroundColor: backgroundColor ?? this.backgroundColor,
    maxHeight: maxHeight ?? this.maxHeight,
    borderRadius: borderRadius ?? this.borderRadius,
    barrierColor: barrierColor ?? this.barrierColor,
    handleColor: handleColor ?? this.handleColor,
  );

  /// The CSS variables this style overrides.
  @override
  Map<String, String> get props => {
    Tokens.current.bottomSheetBgColor.name: ?backgroundColor?.value,
    Tokens.current.bottomSheetMaxHeight.name: ?maxHeight?.cssText,
    Tokens.current.bottomSheetBorderRadius.name: ?borderRadius?.value,
    Tokens.current.bottomSheetBarrierBg.name: ?barrierColor?.value,
    Tokens.current.bottomSheetHandleColor.name: ?handleColor?.value,
  };

  @override
  String get cssText => props.cssText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BottomSheetStyle &&
          other.backgroundColor == backgroundColor &&
          other.maxHeight == maxHeight &&
          other.borderRadius == borderRadius &&
          other.barrierColor == barrierColor &&
          other.handleColor == handleColor;

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    maxHeight,
    borderRadius,
    barrierColor,
    handleColor,
  );
}
