part of '../../theme_data.dart';

/// Represents customizable tokens for `RadioButton`.
class RadioButtonScheme {
  /// Radio button radius.
  final Dim? radius;

  /// Radio button color.
  final Color? color;

  /// Creates optional overrides for `RadioButton` tokens.
  const RadioButtonScheme({
    this.radius,
    this.color,
  });

  /// Returns a copy of this scheme with the given
  /// fields replaced.
  RadioButtonScheme copyWith({
    Dim? radius,
    Color? color,
  }) => RadioButtonScheme(
    radius: radius ?? this.radius,
    color: color ?? this.color,
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is RadioButtonScheme &&
        other.radius == radius &&
        other.color == color;
  }

  @override
  int get hashCode => Object.hash(
    radius,
    color,
  );
}
