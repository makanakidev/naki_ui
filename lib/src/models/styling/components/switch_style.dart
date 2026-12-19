part of '../index.dart';

/// Overrides [Switch]'s theme tokens for one Switch
/// and its descendants.
///
/// Each value replaces the matching `ComponentScheme` token,
/// set as an inline CSS variable. A [Switch] property
/// that sets the same value takes precedence.
class SwitchStyle implements NakiStylable {
  /// Color of the switch's thumb, border and track
  /// tint while active.
  final Color? activeColor;

  /// Color of the switch's thumb and border while inactive.
  final Color? inactiveColor;

  /// Switch thumb color (default: [activeColor] or [inactiveColor]).
  final Color? thumbColor;

  /// Creates a [SwitchStyle].
  const SwitchStyle({this.activeColor, this.inactiveColor, this.thumbColor});

  /// Creates a copy of this [SwitchStyle] with
  /// the given fields replaced.
  SwitchStyle copyWith({
    Color? activeColor,
    Color? inactiveColor,
    Color? thumbColor,
  }) => SwitchStyle(
    activeColor: activeColor ?? this.activeColor,
    inactiveColor: inactiveColor ?? this.inactiveColor,
    thumbColor: thumbColor ?? this.thumbColor,
  );

  /// The CSS variables this style overrides.
  @override
  Map<String, String> get props => {
    Tokens.current.switchActiveColor.name: ?activeColor?.value,
    Tokens.current.switchInactiveColor.name: ?inactiveColor?.value,
    Tokens.current.switchThumbColor.name: ?thumbColor?.value,
  };

  @override
  String get cssText => props.cssText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SwitchStyle &&
          other.activeColor == activeColor &&
          other.inactiveColor == inactiveColor &&
          other.thumbColor == thumbColor;

  @override
  int get hashCode => Object.hash(activeColor, inactiveColor, thumbColor);
}
