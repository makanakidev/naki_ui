part of '../../theme_data.dart';

/// Represents customizable tokens for `Slider`.
class SliderScheme {
  /// Slider thumb color.
  final Color? thumbColor;

  /// Slider track color.
  final Color? trackColor;

  /// Slider thumb size.
  final Dim? thumbSize;

  /// Colour of the track.
  final Color? fillColor;

  /// Gradient for the track.
  final Gradient? fillGradient;

  /// Creates optional overrides for `Slider` tokens.
  const SliderScheme({
    this.thumbColor,
    this.trackColor,
    this.thumbSize,
    this.fillColor,
    this.fillGradient,
  });

  /// Returns a copy of this scheme with the given fields replaced.
  SliderScheme copyWith({
    Color? thumbColor,
    Color? trackColor,
    Dim? thumbSize,
    Color? fillColor,
    Gradient? fillGradient,
  }) => SliderScheme(
    thumbColor: thumbColor ?? this.thumbColor,
    trackColor: trackColor ?? this.trackColor,
    thumbSize: thumbSize ?? this.thumbSize,
    fillColor: fillColor ?? this.fillColor,
    fillGradient: fillGradient ?? this.fillGradient,
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SliderScheme &&
        other.thumbColor == thumbColor &&
        other.trackColor == trackColor &&
        other.thumbSize == thumbSize &&
        other.fillColor == fillColor &&
        other.fillGradient == fillGradient;
  }

  @override
  int get hashCode => Object.hash(
    thumbColor,
    trackColor,
    thumbSize,
    fillColor,
    fillGradient,
  );
}
