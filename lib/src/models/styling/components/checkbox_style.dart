part of '../index.dart';

/// Overrides [Checkbox]'s theme tokens for one Checkbox and its descendants.
///
/// Each value replaces the matching `ComponentScheme` token, set as an
/// inline CSS variable. A [Checkbox] property that sets the same value
/// takes precedence.
class CheckboxStyle implements NakiStylable {
  /// Checkbox tick color.
  final Color? color;

  /// Checkbox width and height.
  final Dim? size;

  /// Checkbox border radius.
  final Dim? borderRadius;

  /// Creates a [CheckboxStyle].
  const CheckboxStyle({this.color, this.size, this.borderRadius});

  /// Creates a copy of this [CheckboxStyle] with the given fields replaced.
  CheckboxStyle copyWith({Color? color, Dim? size, Dim? borderRadius}) =>
      CheckboxStyle(
        color: color ?? this.color,
        size: size ?? this.size,
        borderRadius: borderRadius ?? this.borderRadius,
      );

  /// The CSS variables this style overrides.
  @override
  Map<String, String> get props => {
    Tokens.current.checkboxColor.name: ?color?.value,
    Tokens.current.checkboxSize.name: ?size?.cssText,
    Tokens.current.checkboxBorderRadius.name: ?borderRadius?.cssText,
  };

  @override
  String get cssText => props.cssText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CheckboxStyle &&
          other.color == color &&
          other.size == size &&
          other.borderRadius == borderRadius;

  @override
  int get hashCode => Object.hash(color, size, borderRadius);
}
