part of '../index.dart';

/// Overrides [Table]'s theme tokens for one Table
/// and its descendants.
///
/// Each value replaces the matching `ComponentScheme`
/// token, set as an inline CSS variable. A [Table]
/// property that sets the same value takes precedence.
class TableStyle implements NakiStylable {
  /// Table header background color.
  final Color? headerBackgroundColor;

  /// Table header border color.
  final Color? headerBorderColor;

  /// Table row hover color.
  final Color? rowHoverColor;

  /// Border configuration defining the outer
  /// boundaries and interior cell dividers.
  ///
  /// {@macro Table.border}
  final TableBorder? border;

  /// Creates a [TableStyle].
  const TableStyle({
    this.headerBackgroundColor,
    this.headerBorderColor,
    this.rowHoverColor,
    this.border,
  });

  /// Creates a copy of this [TableStyle] with
  /// the given fields replaced.
  TableStyle copyWith({
    Color? headerBackgroundColor,
    Color? headerBorderColor,
    Color? rowHoverColor,
    TableBorder? border,
  }) => TableStyle(
    headerBackgroundColor: headerBackgroundColor ?? this.headerBackgroundColor,
    headerBorderColor: headerBorderColor ?? this.headerBorderColor,
    rowHoverColor: rowHoverColor ?? this.rowHoverColor,
    border: border ?? this.border,
  );

  /// The CSS variables this style overrides.
  @override
  Map<String, String> get props => {
    Tokens.current.tableHeaderBg.name: ?headerBackgroundColor?.value,
    Tokens.current.tableHeaderBorderColor.name: ?headerBorderColor?.value,
    Tokens.tableRowHoverVariable: ?rowHoverColor?.value,
  };

  @override
  String get cssText => props.cssText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TableStyle &&
          other.headerBackgroundColor == headerBackgroundColor &&
          other.headerBorderColor == headerBorderColor &&
          other.rowHoverColor == rowHoverColor &&
          other.border == border;

  @override
  int get hashCode => Object.hash(
    headerBackgroundColor,
    headerBorderColor,
    rowHoverColor,
    border,
  );
}
