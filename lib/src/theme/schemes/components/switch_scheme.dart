part of '../../theme_data.dart';

/// Represents customizable tokens for `Switch`.
class SwitchScheme {
  /// Color of an active switch's thumb, border and track tint.
  final Color? activeColor;

  /// Color of an inactive switch's thumb and border.
  final Color? inactiveColor;

  /// Switch thumb color (default: the switch's active
  /// or inactive color).
  final Color? thumbColor;

  /// Creates optional overrides for `Switch` tokens.
  const SwitchScheme({
    this.activeColor,
    this.inactiveColor,
    this.thumbColor,
  });

  /// Returns a copy of this scheme with the given
  /// fields replaced.
  SwitchScheme copyWith({
    Color? activeColor,
    Color? inactiveColor,
    Color? thumbColor,
  }) => SwitchScheme(
    activeColor: activeColor ?? this.activeColor,
    inactiveColor: inactiveColor ?? this.inactiveColor,
    thumbColor: thumbColor ?? this.thumbColor,
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SwitchScheme &&
        other.activeColor == activeColor &&
        other.inactiveColor == inactiveColor &&
        other.thumbColor == thumbColor;
  }

  @override
  int get hashCode => Object.hash(
    activeColor,
    inactiveColor,
    thumbColor,
  );
}
