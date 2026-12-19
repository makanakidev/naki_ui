part of '../theme_data.dart';

/// Represents customizable shadow and elevation variables.
class ElevationScheme {
  /// Shadow color.
  final Color? shadowColor;

  /// Small shadow color.
  final Color? smallShadowColor;

  /// Medium shadow color.
  final Color? mediumShadowColor;

  /// Large shadow color.
  final Color? largeShadowColor;

  /// Elevated card shadow.
  final String? cardShadow;

  /// Popover shadow.
  final String? popoverShadow;

  /// AppBar shadow.
  final String? appbarShadow;

  /// Bottom navigation bar shadow.
  final String? bottomNavbarShadow;

  /// Floating bottom navigation bar shadow.
  final String? bottomNavbarFloatingShadow;

  /// Glassmorphism surface shadow.
  final String? glassShadow;

  /// Has no effect: card hover is opt-in.
  @Deprecated('Set Card.hoverShadow instead. Will be removed in v2.0.0.')
  final String? cardGlassHoverShadow;

  const ElevationScheme({
    this.shadowColor,
    this.smallShadowColor,
    this.mediumShadowColor,
    this.largeShadowColor,
    this.cardShadow,
    this.popoverShadow,
    this.appbarShadow,
    this.bottomNavbarShadow,
    this.bottomNavbarFloatingShadow,
    this.glassShadow,
    @Deprecated('Set Card.hoverShadow instead. Will be removed in v2.0.0.')
    this.cardGlassHoverShadow,
  });

  ElevationScheme copyWith({
    Color? shadowColor,
    Color? smallShadowColor,
    Color? mediumShadowColor,
    Color? largeShadowColor,
    String? cardShadow,
    String? popoverShadow,
    String? appbarShadow,
    String? bottomNavbarShadow,
    String? bottomNavbarFloatingShadow,
    String? glassShadow,
    @Deprecated('Set Card.hoverShadow instead. Will be removed in v2.0.0.')
    String? cardGlassHoverShadow,
  }) {
    return ElevationScheme(
      shadowColor: shadowColor ?? this.shadowColor,
      smallShadowColor: smallShadowColor ?? this.smallShadowColor,
      mediumShadowColor: mediumShadowColor ?? this.mediumShadowColor,
      largeShadowColor: largeShadowColor ?? this.largeShadowColor,
      cardShadow: cardShadow ?? this.cardShadow,
      popoverShadow: popoverShadow ?? this.popoverShadow,
      appbarShadow: appbarShadow ?? this.appbarShadow,
      bottomNavbarShadow: bottomNavbarShadow ?? this.bottomNavbarShadow,
      bottomNavbarFloatingShadow:
          bottomNavbarFloatingShadow ?? this.bottomNavbarFloatingShadow,
      glassShadow: glassShadow ?? this.glassShadow,
      // ignore: deprecated_member_use_from_same_package
      cardGlassHoverShadow: cardGlassHoverShadow ?? this.cardGlassHoverShadow,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ElevationScheme &&
        other.shadowColor == shadowColor &&
        other.smallShadowColor == smallShadowColor &&
        other.mediumShadowColor == mediumShadowColor &&
        other.largeShadowColor == largeShadowColor &&
        other.cardShadow == cardShadow &&
        other.popoverShadow == popoverShadow &&
        other.appbarShadow == appbarShadow &&
        other.bottomNavbarShadow == bottomNavbarShadow &&
        other.bottomNavbarFloatingShadow == bottomNavbarFloatingShadow &&
        other.glassShadow == glassShadow &&
        // ignore: deprecated_member_use_from_same_package
        other.cardGlassHoverShadow == cardGlassHoverShadow;
  }

  @override
  int get hashCode => Object.hash(
    shadowColor,
    smallShadowColor,
    mediumShadowColor,
    largeShadowColor,
    cardShadow,
    popoverShadow,
    appbarShadow,
    bottomNavbarShadow,
    bottomNavbarFloatingShadow,
    glassShadow,
    // ignore: deprecated_member_use_from_same_package
    cardGlassHoverShadow,
  );
}
