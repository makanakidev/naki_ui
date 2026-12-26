part of 'theme_data.dart';

/// Light mode theme data.
@Deprecated('Use NakiThemeData. LightThemeData will be removed in 2.0.')
typedef LightThemeData = NakiThemeData;

/// Dark mode theme data.
@Deprecated('Use NakiThemeData. DarkThemeData will be removed in 2.0.')
typedef DarkThemeData = NakiThemeData;

/// {@template NakiThemeData}
/// Customisation of the theme's colours, typography, spacing,
/// borders, elevation, corner radii and component tokens.
///
/// Set it as `NakiApp.theme` and, optionally, `NakiApp.darkTheme`
/// (or [ThemeConfig.theme] and [ThemeConfig.darkTheme]).
///
/// Without a dark theme, dark mode reuses `NakiApp.theme`: its
/// [colorSeed] still seeds the colour families, but dark mode takes
/// its own tones from them instead of the seed colours themselves,
/// so contrast holds in both modes.
///
/// A dark theme takes the fields it leaves unset from
/// `NakiApp.theme` the same way.
///
/// #### Example
/// ```dart
/// NakiApp(
///   theme: NakiThemeData(
///     colorSeed: ColorSeed(primary: Color('#2563eb')),
///     typography: TypographyScheme(
///       fontFamily: ['Inter', 'sans-serif'],
///     ),
///   ),
///   darkTheme: NakiThemeData(
///     colorSeed: ColorSeed(primary: Color('#60a5fa')),
///     typography: TypographyScheme(
///       fontFamily: ['Inter', 'sans-serif'],
///     ),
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

  /// Seed for customizing padding and margin spacing tokens.
  final SpacingScheme? spacing;

  /// Seed for customizing border width tokens.
  final BorderScheme? borderWidth;

  /// Seed for customizing shadow and elevation color tokens.
  final ElevationScheme? elevation;

  /// Seed for customizing border radius tokens.
  final RadiusScheme? radius;

  /// Seed for customizing component tokens.
  @Deprecated('Use components instead. Will be removed in v2.0.0.')
  final ComponentScheme? component;

  /// Component-specific token overrides grouped by component.
  final ComponentSchemes? components;

  /// Custom CSS key-value variables to inject into this
  /// theme's styles.
  @Deprecated('Use variables instead. Will be removed in v2.0.0.')
  final Map<String, String>? styles;

  /// Custom CSS key-value variables injected into
  /// the application's root element.
  final Map<String, String>? variables;

  /// {@macro NakiThemeData}
  const NakiThemeData({
    this.colorSeed,
    this.typography,
    this.spacing,
    this.borderWidth,
    this.elevation,
    this.radius,
    @Deprecated('Use components instead. Will be removed in v2.0.0.')
    this.component,
    this.components,
    this.variables,
    @Deprecated('Use variables instead. Will be removed in v2.0.0.')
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
    @Deprecated('Use components instead. Will be removed in v2.0.0.')
    ComponentScheme? component,
    ComponentSchemes? components,
    Map<String, String>? variables,
    @Deprecated('Use variables instead. Will be removed in v2.0.0.')
    Map<String, String>? styles,
  }) {
    return NakiThemeData(
      colorSeed: colorSeed ?? this.colorSeed,
      typography: typography ?? this.typography,
      spacing: spacing ?? this.spacing,
      borderWidth: borderWidth ?? this.borderWidth,
      elevation: elevation ?? this.elevation,
      radius: radius ?? this.radius,
      // ignore: deprecated_member_use_from_same_package
      component: component ?? this.component,
      components: components ?? this.components,
      // ignore: deprecated_member_use_from_same_package
      styles: styles ?? this.styles,
      variables: variables ?? this.variables,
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
        // ignore: deprecated_member_use_from_same_package
        other.component == component &&
        other.components == components &&
        // ignore: deprecated_member_use_from_same_package
        mapEquals(other.styles, styles) &&
        mapEquals(other.variables, variables);
  }

  @override
  int get hashCode => Object.hash(
    colorSeed,
    typography,
    spacing,
    borderWidth,
    elevation,
    radius,
    // ignore: deprecated_member_use_from_same_package
    component,
    components,
    // ignore: deprecated_member_use_from_same_package
    styles == null
        ? null
        : Object.hashAllUnordered([
            for (final MapEntry(:key, :value) in styles!.entries)
              Object.hash(key, value),
          ]),
    variables == null
        ? null
        : Object.hashAllUnordered([
            for (final MapEntry(:key, :value) in variables!.entries)
              Object.hash(key, value),
          ]),
  );
}
