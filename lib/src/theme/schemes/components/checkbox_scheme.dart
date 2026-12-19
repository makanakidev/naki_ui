part of '../../theme_data.dart';

/// Represents customizable tokens for `Checkbox`.
class CheckboxScheme {
  /// Checkbox tick color.
  final Color? color;

  /// Checkbox width and height.
  final Dim? size;

  /// Checkbox border radius.
  final BorderRadiusData? borderRadius;

  /// Creates optional overrides for `Checkbox` tokens.
  const CheckboxScheme({
    this.color,
    this.size,
    this.borderRadius,
  });

  /// Returns a copy of this scheme with the given fields replaced.
  CheckboxScheme copyWith({
    Color? color,
    Dim? size,
    BorderRadiusData? borderRadius,
  }) => CheckboxScheme(
    color: color ?? this.color,
    size: size ?? this.size,
    borderRadius: borderRadius ?? this.borderRadius,
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CheckboxScheme &&
        other.color == color &&
        other.size == size &&
        other.borderRadius == borderRadius;
  }

  @override
  int get hashCode => Object.hash(
    color,
    size,
    borderRadius,
  );
}
