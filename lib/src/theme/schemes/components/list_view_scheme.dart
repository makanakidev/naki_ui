part of '../../theme_data.dart';

/// Represents customizable tokens for `ListView`.
class ListViewScheme {
  /// ListView item height for vertical lists with `itemExtent`.
  final Dim? itemExtentHeight;

  /// ListView item width for horizontal lists with `itemExtent`.
  final Dim? itemExtentWidth;

  /// Creates optional overrides for `ListView` tokens.
  const ListViewScheme({
    this.itemExtentHeight,
    this.itemExtentWidth,
  });

  /// Returns a copy of this scheme with the given fields replaced.
  ListViewScheme copyWith({
    Dim? itemExtentHeight,
    Dim? itemExtentWidth,
  }) => ListViewScheme(
    itemExtentHeight: itemExtentHeight ?? this.itemExtentHeight,
    itemExtentWidth: itemExtentWidth ?? this.itemExtentWidth,
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ListViewScheme &&
        other.itemExtentHeight == itemExtentHeight &&
        other.itemExtentWidth == itemExtentWidth;
  }

  @override
  int get hashCode => Object.hash(
    itemExtentHeight,
    itemExtentWidth,
  );
}
