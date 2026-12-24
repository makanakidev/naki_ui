part of '../index.dart';

/// Overrides [Slider]'s theme tokens for one Slider
/// and its descendants.
///
/// Each value replaces the matching `ComponentScheme` token,
/// set as an inline CSS variable. A [Slider] property
/// that sets the same value takes precedence.
class SliderStyle implements NakiStylable {
  /// Slider thumb color.
  final Color? thumbColor;

  /// Slider track color.
  final Color? trackColor;

  /// Slider thumb size.
  final Dim? thumbSize;

  /// Colour of the filled part of the track.
  /// Defaults to [thumbColor].
  final Color? fillColor;

  /// Gradient for the filled part of the track.
  /// Takes precedence over [fillColor].
  final Gradient? fillGradient;

  /// Creates a [SliderStyle].
  const SliderStyle({
    this.thumbColor,
    this.trackColor,
    this.thumbSize,
    this.fillColor,
    this.fillGradient,
  });

  /// The fill as a CSS background: [fillGradient], else [fillColor].
  String? get fill => fillGradient?.cssText ?? fillColor?.value;

  /// Creates a copy of this [SliderStyle] with
  /// the given fields replaced.
  SliderStyle copyWith({
    Color? thumbColor,
    Color? trackColor,
    Dim? thumbSize,
    Color? fillColor,
    Gradient? fillGradient,
  }) => SliderStyle(
    thumbColor: thumbColor ?? this.thumbColor,
    trackColor: trackColor ?? this.trackColor,
    thumbSize: thumbSize ?? this.thumbSize,
    fillColor: fillColor ?? this.fillColor,
    fillGradient: fillGradient ?? this.fillGradient,
  );

  /// The CSS variables this style overrides.
  @override
  Map<String, String> get props => {
    Tokens.current.sliderThumbColor.name: ?thumbColor?.value,
    Tokens.current.sliderTrackColor.name: ?trackColor?.value,
    Tokens.current.sliderThumbSize.name: ?thumbSize?.cssText,
    Tokens.current.sliderFill.name: ?fill,
  };

  @override
  String get cssText => props.cssText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SliderStyle &&
          other.thumbColor == thumbColor &&
          other.trackColor == trackColor &&
          other.thumbSize == thumbSize &&
          other.fillColor == fillColor &&
          other.fillGradient == fillGradient;

  @override
  int get hashCode => Object.hash(
    thumbColor,
    trackColor,
    thumbSize,
    fillColor,
    fillGradient,
  );
}
