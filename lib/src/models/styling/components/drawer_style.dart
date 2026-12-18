part of '../index.dart';

/// Overrides [Drawer]'s theme tokens for one Drawer and its descendants.
///
/// Each value replaces the matching `ComponentScheme` token, set as an
/// inline CSS variable. A [Drawer] property that sets the same value
/// takes precedence.
class DrawerStyle implements NakiStylable {
  /// Drawer background color.
  final Color? backgroundColor;

  /// Drawer width.
  final Dim? width;

  /// Drawer barrier backdrop color.
  final Color? barrierColor;

  /// Creates a [DrawerStyle].
  const DrawerStyle({
    this.backgroundColor,
    this.width,
    this.barrierColor,
  });

  /// Creates a copy of this [DrawerStyle] with the given fields replaced.
  DrawerStyle copyWith({
    Color? backgroundColor,
    Dim? width,
    Color? barrierColor,
  }) => DrawerStyle(
    backgroundColor: backgroundColor ?? this.backgroundColor,
    width: width ?? this.width,
    barrierColor: barrierColor ?? this.barrierColor,
  );

  /// The CSS variables this style overrides.
  @override
  Map<String, String> get props => {
    Tokens.current.drawerBgColor.name: ?backgroundColor?.value,
    Tokens.current.drawerWidth.name: ?width?.cssText,
    Tokens.current.drawerBarrierBg.name: ?barrierColor?.value,
  };

  @override
  String get cssText => props.cssText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DrawerStyle &&
          other.backgroundColor == backgroundColor &&
          other.width == width &&
          other.barrierColor == barrierColor;

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    width,
    barrierColor,
  );
}
