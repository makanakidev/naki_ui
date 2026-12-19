part of '../../theme_data.dart';

/// Represents customizable tokens for `Drawer`.
class DrawerScheme {
  /// Drawer background color.
  final Color? backgroundColor;

  /// Drawer width.
  final Dim? width;

  /// Drawer barrier color.
  final Color? barrierColor;

  /// Creates optional overrides for `Drawer` tokens.
  const DrawerScheme({
    this.backgroundColor,
    this.width,
    this.barrierColor,
  });

  /// Returns a copy of this scheme with the given fields replaced.
  DrawerScheme copyWith({
    Color? backgroundColor,
    Dim? width,
    Color? barrierColor,
  }) => DrawerScheme(
    backgroundColor: backgroundColor ?? this.backgroundColor,
    width: width ?? this.width,
    barrierColor: barrierColor ?? this.barrierColor,
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DrawerScheme &&
        other.backgroundColor == backgroundColor &&
        other.width == width &&
        other.barrierColor == barrierColor;
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    width,
    barrierColor,
  );
}
