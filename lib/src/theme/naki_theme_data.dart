part of 'theme_data.dart';

/// Light mode theme data.
@Deprecated('Use NakiThemeData. LightThemeData will be removed in 2.0.')
typedef LightThemeData = NakiThemeData;

/// Dark mode theme data.
@Deprecated('Use NakiThemeData. DarkThemeData will be removed in 2.0.')
typedef DarkThemeData = NakiThemeData;

/// {@template NakiThemeData}
/// Customisation of the theme's colours, typography, spacing, borders,
/// elevation, corner radii and component tokens.
///
/// Set it as `NakiApp.theme` and, optionally, `NakiApp.darkTheme` (or
/// [ThemeConfig.theme] and [ThemeConfig.darkTheme]). Without a dark theme,
/// dark mode reuses [NakiApp.theme]: its [colorSeed] still seeds the colour
/// families, but dark mode takes its own tones from them instead of the
/// seed colours themselves, so contrast holds in both modes.
///
/// #### Example
/// ```dart
/// NakiApp(
///   theme: NakiThemeData(
///     colorSeed: ColorSeed(primary: Color('#2563eb')),
///     typography: TypographyScheme(fontFamily: ['Inter', 'sans-serif']),
///   ),
///   darkTheme: NakiThemeData(
///     colorSeed: ColorSeed(primary: Color('#60a5fa')),
///     typography: TypographyScheme(fontFamily: ['Inter', 'sans-serif']),
///   ),
///   home: const HomePage(),
/// );
/// ```
/// {@endtemplate}
class NakiThemeData {
  /// Seed for customizing base and semantic color tokens.
  final ColorSeed? colorSeed;

  /// Seed for customizing font family, sizes, and weights.
  final TypographyScheme? typography;

  /// Seed for customizing global padding and margin spacing tokens.
  final SpacingScheme? spacing;

  /// Seed for customizing border width tokens.
  final BorderScheme? borderWidth;

  /// Seed for customizing shadow and elevation color tokens.
  final ElevationScheme? elevation;

  /// Seed for customizing radius tokens.
  final RadiusScheme? radius;

  /// Seed for customizing component-specific token overrides.
  final ComponentScheme? component;

  /// Custom CSS key-value variables to inject into this theme's styles.
  final Map<String, String>? styles;

  /// {@macro NakiThemeData}
  const NakiThemeData({
    this.colorSeed,
    this.typography,
    this.spacing,
    this.borderWidth,
    this.elevation,
    this.radius,
    this.component,
    this.styles,
  });

  /// Returns a copy of this theme with the given fields replaced.
  NakiThemeData copyWith({
    ColorSeed? colorSeed,
    TypographyScheme? typography,
    SpacingScheme? spacing,
    BorderScheme? borderWidth,
    ElevationScheme? elevation,
    RadiusScheme? radius,
    ComponentScheme? component,
    Map<String, String>? styles,
  }) {
    return NakiThemeData(
      colorSeed: colorSeed ?? this.colorSeed,
      typography: typography ?? this.typography,
      spacing: spacing ?? this.spacing,
      borderWidth: borderWidth ?? this.borderWidth,
      elevation: elevation ?? this.elevation,
      radius: radius ?? this.radius,
      component: component ?? this.component,
      styles: styles ?? this.styles,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NakiThemeData &&
        other.colorSeed == colorSeed &&
        other.typography == typography &&
        other.spacing == spacing &&
        other.borderWidth == borderWidth &&
        other.elevation == elevation &&
        other.radius == radius &&
        other.component == component &&
        mapEquals(other.styles, styles);
  }

  @override
  int get hashCode => Object.hash(
    colorSeed,
    typography,
    spacing,
    borderWidth,
    elevation,
    radius,
    component,
    styles == null
        ? null
        : Object.hashAllUnordered([
            for (final MapEntry(:key, :value) in styles!.entries)
              Object.hash(key, value),
          ]),
  );
}
