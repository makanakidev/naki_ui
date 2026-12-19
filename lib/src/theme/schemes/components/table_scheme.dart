part of '../../theme_data.dart';

/// Represents customizable tokens for `Table`.
class TableScheme {
  /// Table header background color.
  final Color? headerBackgroundColor;

  /// Table header border color.
  final Color? headerBorderColor;

  /// Creates optional overrides for `Table` tokens.
  const TableScheme({
    this.headerBackgroundColor,
    this.headerBorderColor,
  });

  /// Returns a copy of this scheme with the given fields replaced.
  TableScheme copyWith({
    Color? headerBackgroundColor,
    Color? headerBorderColor,
  }) => TableScheme(
    headerBackgroundColor: headerBackgroundColor ?? this.headerBackgroundColor,
    headerBorderColor: headerBorderColor ?? this.headerBorderColor,
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TableScheme &&
        other.headerBackgroundColor == headerBackgroundColor &&
        other.headerBorderColor == headerBorderColor;
  }

  @override
  int get hashCode => Object.hash(
    headerBackgroundColor,
    headerBorderColor,
  );
}
