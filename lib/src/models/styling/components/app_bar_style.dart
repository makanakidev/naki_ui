part of '../index.dart';

/// Overrides [AppBar]'s theme tokens for one AppBar
/// and its descendants.
///
/// Each value replaces the matching `ComponentScheme` token,
/// set as an inline CSS variable. A [AppBar] property that
/// sets the same value takes precedence.
class AppBarStyle implements NakiStylable {
  /// Appbar background color.
  final Color? backgroundColor;

  /// Appbar height.
  final Dim? height;

  /// Backdrop blur for blurred app bars.
  final Dim? glassBlur;

  /// Creates a [AppBarStyle].
  const AppBarStyle({
    this.backgroundColor,
    this.height,
    this.glassBlur,
  });

  /// Creates a copy of this [AppBarStyle] with
  /// the given fields replaced.
  AppBarStyle copyWith({
    Color? backgroundColor,
    Dim? height,
    Dim? glassBlur,
  }) => AppBarStyle(
    backgroundColor: backgroundColor ?? this.backgroundColor,
    height: height ?? this.height,
    glassBlur: glassBlur ?? this.glassBlur,
  );

  /// The CSS variables this style overrides.
  @override
  Map<String, String> get props => {
    Tokens.current.appbarBgColor.name: ?backgroundColor?.value,
    Tokens.current.appbarHeight.name: ?height?.cssText,
    Tokens.current.appbarGlassBlur.name: ?glassBlur?.cssText,
  };

  @override
  String get cssText => props.cssText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AppBarStyle &&
          other.backgroundColor == backgroundColor &&
          other.height == height &&
          other.glassBlur == glassBlur;

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    height,
    glassBlur,
  );
}
