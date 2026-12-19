part of '../../theme_data.dart';

/// Represents customizable tokens for `BottomNavigationBar`.
class BottomNavigationBarScheme {
  /// Bottom navbar background color.
  final Color? backgroundColor;

  /// Bottom navbar height.
  final Dim? height;

  /// How much of the bottom navbar background color
  /// a frosted glass bar keeps `in percent`.
  ///
  /// e.g. 10 means 10% of the background color will be visible.
  final double? glassTint;

  /// Strength of the light rim on a frosted glass bar
  /// and its droplet `in percent`.
  ///
  /// e.g. 10 means the rim will be 10% stronger.
  final double? glassRim;

  /// How strongly the droplet of a frosted glass bar darkens
  /// and tints the content behind it `in percent`.
  ///
  /// e.g. 50 means the droplet will darken and tint the content
  /// behind it by 50%.
  final double? glassDroplet;

  /// Backdrop blur of a frosted glass bottom navbar,
  /// for example `Dim.px(20)`.
  final Dim? glassBlur;

  /// Displacement of a liquid glass bottom navbar `in percent`,
  /// where `0` leaves the bar frosted.
  ///
  /// e.g. 25 means the bar will be 25% more liquid.
  final double? glassRefraction;

  /// Creates optional overrides for `BottomNavigationBar` tokens.
  const BottomNavigationBarScheme({
    this.backgroundColor,
    this.height,
    this.glassTint,
    this.glassRim,
    this.glassDroplet,
    this.glassBlur,
    this.glassRefraction,
  });

  /// Returns a copy of this scheme with the given fields replaced.
  BottomNavigationBarScheme copyWith({
    Color? backgroundColor,
    Dim? height,
    double? glassTint,
    double? glassRim,
    double? glassDroplet,
    Dim? glassBlur,
    double? glassRefraction,
  }) => BottomNavigationBarScheme(
    backgroundColor: backgroundColor ?? this.backgroundColor,
    height: height ?? this.height,
    glassTint: glassTint ?? this.glassTint,
    glassRim: glassRim ?? this.glassRim,
    glassDroplet: glassDroplet ?? this.glassDroplet,
    glassBlur: glassBlur ?? this.glassBlur,
    glassRefraction: glassRefraction ?? this.glassRefraction,
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BottomNavigationBarScheme &&
        other.backgroundColor == backgroundColor &&
        other.height == height &&
        other.glassTint == glassTint &&
        other.glassRim == glassRim &&
        other.glassDroplet == glassDroplet &&
        other.glassBlur == glassBlur &&
        other.glassRefraction == glassRefraction;
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    height,
    glassTint,
    glassRim,
    glassDroplet,
    glassBlur,
    glassRefraction,
  );
}
