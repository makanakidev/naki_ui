part of '../index.dart';

/// Overrides [BottomNavigationBar]'s theme tokens for
/// one BottomNavigationBar and its descendants.
///
/// Each value replaces the matching `ComponentScheme` token,
/// set as an inline CSS variable. A [BottomNavigationBar]
/// property that sets the same value takes precedence.
class BottomNavigationBarStyle implements NakiStylable {
  /// Bottom navbar background color.
  final Color? backgroundColor;

  /// Bottom navbar height.
  final Dim? height;

  /// How much of the bottom navbar background color
  /// a frosted glass bar keeps `in percent`.
  final double? glassTint;

  /// Strength of the light rim on a frosted glass bar
  /// and its droplet `in percent`.
  final double? glassRim;

  /// How strongly the droplet of a frosted glass bar
  /// darkens and tints the content behind it `in percent`.
  final double? glassDroplet;

  /// Backdrop blur of a frosted glass bottom navbar,
  /// for example `Dim.px(20)`.
  final Dim? glassBlur;

  /// Creates a [BottomNavigationBarStyle].
  const BottomNavigationBarStyle({
    this.backgroundColor,
    this.height,
    this.glassTint,
    this.glassRim,
    this.glassDroplet,
    this.glassBlur,
  });

  /// Creates a copy of this [BottomNavigationBarStyle]
  /// with the given fields replaced.
  BottomNavigationBarStyle copyWith({
    Color? backgroundColor,
    Dim? height,
    double? glassTint,
    double? glassRim,
    double? glassDroplet,
    Dim? glassBlur,
  }) => BottomNavigationBarStyle(
    backgroundColor: backgroundColor ?? this.backgroundColor,
    height: height ?? this.height,
    glassTint: glassTint ?? this.glassTint,
    glassRim: glassRim ?? this.glassRim,
    glassDroplet: glassDroplet ?? this.glassDroplet,
    glassBlur: glassBlur ?? this.glassBlur,
  );

  /// The CSS variables this style overrides.
  @override
  Map<String, String> get props => {
    Tokens.current.bottomNavbarBgColor.name: ?backgroundColor?.value,
    Tokens.current.bottomNavbarHeight.name: ?height?.cssText,
    Tokens.current.bottomNavbarGlassTint.name: ?glassTint?.toPct,
    Tokens.current.bottomNavbarGlassRim.name: ?glassRim?.toPct,
    Tokens.current.bottomNavbarGlassDroplet.name: ?glassDroplet?.toPct,
    Tokens.current.bottomNavbarGlassBlur.name: ?glassBlur?.cssText,
  };

  @override
  String get cssText => props.cssText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BottomNavigationBarStyle &&
          other.backgroundColor == backgroundColor &&
          other.height == height &&
          other.glassTint == glassTint &&
          other.glassRim == glassRim &&
          other.glassDroplet == glassDroplet &&
          other.glassBlur == glassBlur;

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    height,
    glassTint,
    glassRim,
    glassDroplet,
    glassBlur,
  );
}
