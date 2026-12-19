part of 'index.dart';

/// Decoration attributes of a card or container.
class BoxDecoration implements NakiStylable {
  /// Color applied to the box background.
  final Color? color;

  /// Color applied to the box background.
  @Deprecated('Use color instead. Will be removed in v2.0.0.')
  final Color? backgroundColor;

  /// Image applied to the box background.
  final String? backgroundImage;

  /// How the background image should be sized to fit the box.
  final ObjectFit? imageFit;

  /// How the background image should be positioned
  /// within the box.
  final ObjectPosition? imagePosition;

  /// Gradient painted on the box.
  final Gradient? gradient;

  /// Color applied to the box child.
  final Color? foregroundColor;

  /// The CSS display value of the box.
  final Display? display;

  /// Border of the box.
  final BorderData? border;

  /// How the box consumes available space
  /// inside a flexbox parent.
  final FlexData? flex;

  /// Whether to clip content that overflows the box.
  ///
  /// `null` keeps the component default (content may
  /// overflow, as with Flutter's `Clip.none`), `true`
  /// clips and `false` forces overflow to be visible.
  ///
  /// Use `true` to clip children to a rounded border.
  final bool? clip;

  /// Border radius of the box.
  final BorderRadiusData? borderRadius;

  /// Padding of the box child.
  final EdgeInsets? padding;

  /// Margin of the box.
  final EdgeInsets? margin;

  /// Alignment of the box child.
  final Alignment? alignment;

  /// Position of the box.
  final PositionData? position;

  /// Shadow applied to the box.
  final Shadow? shadow;

  /// Opacity of the box.
  final double? opacity;

  /// Create a new box decoration.
  const BoxDecoration({
    this.color,
    @Deprecated('Use color instead. Will be removed in v2.0.0.')
    this.backgroundColor,
    this.backgroundImage,
    this.imageFit,
    this.imagePosition,
    this.gradient,
    this.display,
    this.foregroundColor,
    this.border,
    this.clip,
    this.borderRadius,
    this.padding,
    this.margin,
    this.alignment,
    this.position,
    this.shadow,
    this.opacity,
    this.flex,
  }) : assert(
         color == null || backgroundColor == null,
         'Set color only; backgroundColor is deprecated.',
       );

  /// The background color, from [color] or the deprecated field.
  // ignore: deprecated_member_use_from_same_package
  Color? get _color => color ?? backgroundColor;

  /// Converts the ObjectFit enum to a CSS background-size value.
  String? get _backgroundImageSize => switch (imageFit) {
    ObjectFit.cover => 'cover',
    ObjectFit.contain => 'contain',
    ObjectFit.fill => '100% 100%',
    ObjectFit.none => 'auto',
    ObjectFit.scaleDown => 'auto',
    _ => null,
  };

  /// Normalizes the background image to a CSS-valid format.
  String? get _normalizedBackgroundImage => switch (backgroundImage) {
    final bg? when bg.contains('gradient') => null,
    final bg? when bg.startsWith('url(') => bg,
    final bg? => 'url("$bg")',
    null => null,
  };

  @override
  /// Converts box decoration attributes to a CSS style map.
  Map<String, String> get props => {
    'display': ?display?.value,
    'background-color': ?_color?.value,
    'background-image': ?_normalizedBackgroundImage,
    'background-size': ?_backgroundImageSize,
    'background-position': ?imagePosition?.css,
    'color': ?foregroundColor?.value,
    'opacity': ?opacity?.toCleanString,
    'overflow': ?switch (clip) {
      true => 'hidden',
      false => 'visible',
      null => null,
    },
    ...?flex?.props,
    ...?borderRadius?.props,
    ...?border?.props,
    ...?padding?.pProps,
    ...?margin?.mProps,
    ...?position?.props,
    ...?shadow?.props,
    ...?gradient?.props,
    if (alignment != null) ...{
      ...NakiAlignProps.mapAlignment(alignment!),
      'display': 'flex',
    },
  };

  @override
  String get cssText => props.cssText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BoxDecoration &&
          runtimeType == other.runtimeType &&
          _color == other._color &&
          backgroundImage == other.backgroundImage &&
          imageFit == other.imageFit &&
          imagePosition == other.imagePosition &&
          gradient == other.gradient &&
          foregroundColor == other.foregroundColor &&
          display == other.display &&
          border == other.border &&
          flex == other.flex &&
          clip == other.clip &&
          borderRadius == other.borderRadius &&
          padding == other.padding &&
          margin == other.margin &&
          alignment == other.alignment &&
          position == other.position &&
          shadow == other.shadow &&
          opacity == other.opacity;

  @override
  int get hashCode => Object.hashAll([
    _color,
    backgroundImage,
    imageFit,
    imagePosition,
    gradient,
    foregroundColor,
    display,
    border,
    flex,
    clip,
    borderRadius,
    padding,
    margin,
    alignment,
    position,
    shadow,
    opacity,
  ]);
}
