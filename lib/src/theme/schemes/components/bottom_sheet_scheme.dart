part of '../../theme_data.dart';

/// Represents customizable tokens for `BottomSheet`.
class BottomSheetScheme {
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

  /// Creates optional overrides for `BottomSheet` tokens.
  const BottomSheetScheme({
    this.backgroundColor,
    this.maxHeight,
    this.borderRadius,
    this.barrierColor,
    this.handleColor,
  });

  /// Returns a copy of this scheme with the given fields replaced.
  BottomSheetScheme copyWith({
    Color? backgroundColor,
    Dim? maxHeight,
    BorderRadiusData? borderRadius,
    Color? barrierColor,
    Color? handleColor,
  }) => BottomSheetScheme(
    backgroundColor: backgroundColor ?? this.backgroundColor,
    maxHeight: maxHeight ?? this.maxHeight,
    borderRadius: borderRadius ?? this.borderRadius,
    barrierColor: barrierColor ?? this.barrierColor,
    handleColor: handleColor ?? this.handleColor,
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BottomSheetScheme &&
        other.backgroundColor == backgroundColor &&
        other.maxHeight == maxHeight &&
        other.borderRadius == borderRadius &&
        other.barrierColor == barrierColor &&
        other.handleColor == handleColor;
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    maxHeight,
    borderRadius,
    barrierColor,
    handleColor,
  );
}
