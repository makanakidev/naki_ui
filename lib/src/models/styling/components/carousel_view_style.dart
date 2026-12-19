part of '../index.dart';

/// Overrides [CarouselView]'s theme tokens for one
/// CarouselView and its descendants.
///
/// Each value replaces the matching `ComponentScheme` token,
/// set as an inline CSS variable. A [CarouselView] property
/// that sets the same value takes precedence.
class CarouselViewStyle implements NakiStylable {
  /// Carousel item extent.
  final Dim? itemExtent;

  /// Carousel gap.
  final Dim? gap;

  /// Creates a [CarouselViewStyle].
  const CarouselViewStyle({
    this.itemExtent,
    this.gap,
  });

  /// Creates a copy of this [CarouselViewStyle] with
  /// the given fields replaced.
  CarouselViewStyle copyWith({
    Dim? itemExtent,
    Dim? gap,
  }) => CarouselViewStyle(
    itemExtent: itemExtent ?? this.itemExtent,
    gap: gap ?? this.gap,
  );

  /// The CSS variables this style overrides.
  @override
  Map<String, String> get props => {
    Tokens.current.carouselItemExtent.name: ?itemExtent?.cssText,
    Tokens.current.carouselGap.name: ?gap?.cssText,
  };

  @override
  String get cssText => props.cssText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CarouselViewStyle &&
          other.itemExtent == itemExtent &&
          other.gap == gap;

  @override
  int get hashCode => Object.hash(
    itemExtent,
    gap,
  );
}
