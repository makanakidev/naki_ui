part of '../index.dart';

/// Overrides [RadioButton]'s theme tokens for one
/// RadioButton and its descendants.
///
/// Each value replaces the matching `ComponentScheme` token,
/// set as an inline CSS variable. A [RadioButton] property
/// that sets the same value takes precedence.
class RadioButtonStyle implements NakiStylable {
  /// Radio button radius.
  final Dim? radius;

  /// Radio button color.
  final Color? color;

  /// Creates a [RadioButtonStyle].
  const RadioButtonStyle({
    this.radius,
    this.color,
  });

  /// Creates a copy of this [RadioButtonStyle] with
  /// the given fields replaced.
  RadioButtonStyle copyWith({
    Dim? radius,
    Color? color,
  }) => RadioButtonStyle(
    radius: radius ?? this.radius,
    color: color ?? this.color,
  );

  /// The CSS variables this style overrides.
  @override
  Map<String, String> get props => {
    Tokens.current.radioBtnRadius.name: ?radius?.cssText,
    Tokens.current.radioBtnColor.name: ?color?.value,
  };

  @override
  String get cssText => props.cssText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RadioButtonStyle &&
          other.radius == radius &&
          other.color == color;

  @override
  int get hashCode => Object.hash(
    radius,
    color,
  );
}
