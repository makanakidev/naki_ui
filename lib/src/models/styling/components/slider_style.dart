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

  /// Creates a [SliderStyle].
  const SliderStyle({
    this.thumbColor,
    this.trackColor,
    this.thumbSize,
  });

  /// Creates a copy of this [SliderStyle] with
  /// the given fields replaced.
  SliderStyle copyWith({
    Color? thumbColor,
    Color? trackColor,
    Dim? thumbSize,
  }) => SliderStyle(
    thumbColor: thumbColor ?? this.thumbColor,
    trackColor: trackColor ?? this.trackColor,
    thumbSize: thumbSize ?? this.thumbSize,
  );

  /// The CSS variables this style overrides.
  @override
  Map<String, String> get props => {
    Tokens.current.sliderThumbColor.name: ?thumbColor?.value,
    Tokens.current.sliderTrackColor.name: ?trackColor?.value,
    Tokens.current.sliderThumbSize.name: ?thumbSize?.cssText,
  };

  @override
  String get cssText => props.cssText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SliderStyle &&
          other.thumbColor == thumbColor &&
          other.trackColor == trackColor &&
          other.thumbSize == thumbSize;

  @override
  int get hashCode => Object.hash(
    thumbColor,
    trackColor,
    thumbSize,
  );
}
