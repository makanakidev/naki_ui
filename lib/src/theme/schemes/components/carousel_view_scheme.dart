part of '../../theme_data.dart';

/// Represents customizable tokens for `CarouselView`.
class CarouselViewScheme {
  /// Carousel item extent.
  final Dim? itemExtent;

  /// Carousel gap.
  final Dim? gap;

  /// Creates optional overrides for `CarouselView` tokens.
  const CarouselViewScheme({
    this.itemExtent,
    this.gap,
  });

  /// Returns a copy of this scheme with the given fields replaced.
  CarouselViewScheme copyWith({
    Dim? itemExtent,
    Dim? gap,
  }) => CarouselViewScheme(
    itemExtent: itemExtent ?? this.itemExtent,
    gap: gap ?? this.gap,
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CarouselViewScheme &&
        other.itemExtent == itemExtent &&
        other.gap == gap;
  }

  @override
  int get hashCode => Object.hash(
    itemExtent,
    gap,
  );
}
