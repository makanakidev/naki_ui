part of '../index.dart';

/// Overrides [GridView]'s theme tokens and scrolling
/// for one GridView and its descendants.
///
/// [gap] replaces the matching `ComponentScheme` token,
/// set as an inline CSS variable. A [GridView] property
/// that sets the same value takes precedence.
class GridViewStyle implements NakiStylable {
  /// Grid gap.
  final Dim? gap;

  /// Scroll physics, used when the grid sets no `physics`.
  final ScrollPhysics? physics;

  /// Scroll direction, used when the grid
  /// sets no `direction`.
  final ScrollDirection? direction;

  /// Creates a [GridViewStyle].
  const GridViewStyle({this.gap, this.physics, this.direction});

  /// Creates a copy of this [GridViewStyle] with
  /// the given fields replaced.
  GridViewStyle copyWith({
    Dim? gap,
    ScrollPhysics? physics,
    ScrollDirection? direction,
  }) => GridViewStyle(
    gap: gap ?? this.gap,
    physics: physics ?? this.physics,
    direction: direction ?? this.direction,
  );

  /// The CSS variables this style overrides. [physics]
  /// and [direction] are read by the grid itself.
  @override
  Map<String, String> get props => {
    Tokens.current.gridGap.name: ?gap?.cssText,
  };

  @override
  String get cssText => props.cssText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GridViewStyle &&
          other.gap == gap &&
          other.physics == physics &&
          other.direction == direction;

  @override
  int get hashCode => Object.hash(gap, physics, direction);
}
