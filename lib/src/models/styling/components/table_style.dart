part of '../index.dart';

/// Overrides [Table]'s theme tokens for one Table and its descendants.
///
/// Each value replaces the matching `ComponentScheme` token, set as an
/// inline CSS variable. A [Table] property that sets the same value
/// takes precedence.
class TableStyle implements NakiStylable {
  /// Table header background color.
  final Color? headerBackgroundColor;

  /// Table header border color.
  final Color? headerBorderColor;

  /// Creates a [TableStyle].
  const TableStyle({
    this.headerBackgroundColor,
    this.headerBorderColor,
  });

  /// Creates a copy of this [TableStyle] with the given fields replaced.
  TableStyle copyWith({
    Color? headerBackgroundColor,
    Color? headerBorderColor,
  }) => TableStyle(
    headerBackgroundColor: headerBackgroundColor ?? this.headerBackgroundColor,
    headerBorderColor: headerBorderColor ?? this.headerBorderColor,
  );

  /// The CSS variables this style overrides.
  @override
  Map<String, String> get props => {
    Tokens.current.tableHeaderBg.name: ?headerBackgroundColor?.value,
    Tokens.current.tableHeaderBorderColor.name: ?headerBorderColor?.value,
  };

  @override
  String get cssText => props.cssText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TableStyle &&
          other.headerBackgroundColor == headerBackgroundColor &&
          other.headerBorderColor == headerBorderColor;

  @override
  int get hashCode => Object.hash(
    headerBackgroundColor,
    headerBorderColor,
  );
}
