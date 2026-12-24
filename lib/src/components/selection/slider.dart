part of 'index.dart';

/// {@template Slider}
/// A component that displays a range slider, with support for custom
/// ranges, snapping divisions, custom track and thumb colors,
/// and an optional value indicator.
///
/// ### Example
/// ```dart
/// Slider(
///   value: 45,
///   minValue: 0,
///   maxValue: 100,
///   divisions: 10,
///   showValueIndicator: true,
///   expand: true,
///   onChange: (value) {
///     print('Slider value: $value');
///   },
/// )
/// ```
/// {@endtemplate}
class Slider extends StatelessComponent {
  /// Width of the slider track.
  final Dim? width;

  /// Unique identifier of the slider.
  final String id;

  /// Name used when the slider participates in a native form.
  final String? name;

  /// The height of the slider's thumb.
  final Dim? height;

  /// Custom color applied to the slider track.
  final Color? color;

  /// Custom color applied to the slider thumb.
  final Color? thumbColor;

  /// The current value of the slider.
  final double value;

  /// Whether to display a floating value indicator tooltip
  /// when the user interacts with the slider.
  ///
  /// This is only available when [enable] is true.
  final bool showValueIndicator;

  /// The minimum selectable value for the slider.
  final double minValue;

  /// The maximum selectable value for the slider.
  final double maxValue;

  /// The number of discrete intervals between [minValue]
  /// and [maxValue] to snap the value to.
  ///
  /// When `null`, the slider is continuous otherwise it
  /// snaps to the nearest division.
  final int? divisions;

  /// Whether to draw a dot on the track at each of
  /// the [divisions]. Only drawn when [divisions] is set.
  final bool showSteps;

  /// Callback invoked when the slider value changes after
  /// the parent rebuilds using [value] as the new value.
  final ValueChanged<double>? onChange;

  /// Whether user interaction with the slider is allowed.
  final bool enable;

  /// Additional CSS classes applied to the slider component.
  final String? classes;

  /// Accessible name announced by screen readers (e.g. `'Volume'`).
  final String? semanticLabel;

  /// Theme token overrides for this Slider and its descendants.
  ///
  /// A property of this Slider that sets the same value takes precedence.
  final SliderStyle? style;

  /// {@macro Slider}
  const Slider({
    super.key,
    this.style,
    required this.id,
    this.value = 0,
    this.minValue = 0.0,
    this.maxValue = 100.0,
    this.enable = true,
    this.showValueIndicator = false,
    this.showSteps = false,
    this.height,
    this.width,
    this.name,
    this.onChange,
    this.divisions,
    this.classes,
    this.thumbColor,
    this.color,
    this.semanticLabel,
  }) : assert(id != '', 'id cannot be empty'),
       assert(minValue < maxValue, 'maxValue must be greater than minValue'),
       assert(
         value >= minValue && value <= maxValue,
         'value must be between minValue and maxValue',
       ),
       assert(
         divisions == null || divisions >= 1,
         'divisions must be at least 1',
       );

  @override
  Component build(BuildContext context) {
    final _id = 'nsl_$id';
    final showTooltip = enable && showValueIndicator;

    final position = _positionOf(value);
    final effectiveClasses = joinClasses([?classes, 'naki-slider']);

    return StyleScope(
      id: 'naki.slider',
      rules: SelectionStyles.slider,
      child: .element(
        tag: 'naki-slider',
        styles: Styles(
          raw: {
            ...?style?.props,
            Tokens.current.sliderThumbColor.name: ?thumbColor?.value,
            Tokens.current.sliderTrackColor.name: ?color?.value,
            Tokens.current.sliderThumbSize.name: ?height?.cssText,
            'width': ?width?.cssText,
          },
        ),
        children: [
          // Thumb
          input<double>(
            id: _id,
            key: key,
            name: name,
            type: InputType.range,
            classes: effectiveClasses,
            disabled: !enable,
            value: value.toCleanString,
            attributes: {
              'min': minValue.toCleanString,
              'max': maxValue.toCleanString,
              'step': divisions == null
                  ? 'any'
                  : ((maxValue - minValue) / divisions!).toCleanString,
              'aria-label': ?semanticLabel,
            },
            onInput: enable ? (v) => onChange?.call(v) : null,
          ),

          // Active track
          span(
            id: '$_id-track',
            classes: 'naki-slider-active-track',
            styles: Styles(raw: {'width': position}),
            const [],
          ),

          // Step dots
          if (showSteps && divisions != null) _steps(divisions!),

          // Tooltip
          if (showTooltip)
            .element(
              tag: 'output',
              classes: 'slider-tooltip',
              id: '$_id-tooltip',
              attributes: {'for': _id},
              styles: Styles(raw: {'left': position}),
              children: [.text('${value.roundDown}')],
            ),
        ],
      ),
    );
  }

  /// A dot at each of the [count] divisions and at both ends, spread from
  /// the thumb's centre at [minValue] to its centre at [maxValue].
  Component _steps(int count) => span(
    classes: 'naki-slider-steps',
    attributes: const {'aria-hidden': 'true'},
    [
      for (var i = 0; i <= count; i++)
        const span(classes: 'naki-slider-step', []),
    ],
  );

  /// The offset from the start of the track to the thumb's centre at [v];
  /// the thumb travels half its size less than the track at each end.
  String _positionOf(double v) {
    final percent = (v - minValue) * 100 / (maxValue - minValue);
    final thumbSize = Tokens.current.sliderThumbSize.css;
    return 'calc($percent% + $thumbSize * ${0.5 - percent / 100})';
  }
}
