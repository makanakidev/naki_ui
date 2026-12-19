part of '../index.dart';

/// Overrides [ListView]'s theme tokens and scrolling
/// for one ListView and its descendants.
///
/// The item extents replace the matching `ComponentScheme`
/// tokens, set as inline CSS variables. A [ListView]
/// property that sets the same value takes precedence.
class ListViewStyle implements NakiStylable {
  /// ListView item height for vertical lists
  /// with `itemExtent`.
  final Dim? itemExtentHeight;

  /// ListView item width for horizontal lists
  /// with `itemExtent`.
  final Dim? itemExtentWidth;

  /// Scroll physics, used when the list sets no `physics`.
  final ScrollPhysics? physics;

  /// Scroll direction, used when the list sets
  /// no `direction`.
  final ScrollDirection? direction;

  /// Creates a [ListViewStyle].
  const ListViewStyle({
    this.itemExtentHeight,
    this.itemExtentWidth,
    this.physics,
    this.direction,
  });

  /// Creates a copy of this [ListViewStyle] with
  /// the given fields replaced.
  ListViewStyle copyWith({
    Dim? itemExtentHeight,
    Dim? itemExtentWidth,
    ScrollPhysics? physics,
    ScrollDirection? direction,
  }) => ListViewStyle(
    itemExtentHeight: itemExtentHeight ?? this.itemExtentHeight,
    itemExtentWidth: itemExtentWidth ?? this.itemExtentWidth,
    physics: physics ?? this.physics,
    direction: direction ?? this.direction,
  );

  /// The CSS variables this style overrides. [physics]
  /// and [direction] are read by the list itself.
  @override
  Map<String, String> get props => {
    Tokens.current.listViewItemExtentHeight.name: ?itemExtentHeight?.cssText,
    Tokens.current.listViewItemExtentWidth.name: ?itemExtentWidth?.cssText,
  };

  @override
  String get cssText => props.cssText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ListViewStyle &&
          other.itemExtentHeight == itemExtentHeight &&
          other.itemExtentWidth == itemExtentWidth &&
          other.physics == physics &&
          other.direction == direction;

  @override
  int get hashCode => Object.hash(
    itemExtentHeight,
    itemExtentWidth,
    physics,
    direction,
  );
}
