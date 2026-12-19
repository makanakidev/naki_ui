part of 'theme_data.dart';

/// {@template ThemeConfig}
/// Naki Theme Configuration for defining global
/// light and dark theme customizations.
///
/// Theme configuration should occur once at the top-level root
/// component (e.g. inside `main()` or in the root `NakiApp` or
/// `NakiThemeProvider.fromConfig` declaration).
///
/// #### Example: Basic Usage
/// ```dart
/// final _themeConfig = ThemeConfig(
///   initialMode: ThemeMode.system,
///   cacheThemeMode: true,
///   theme: NakiThemeData(
///     colorSeed: ColorSeed(green: Color('#10b981')),
///   ),
///   darkTheme: NakiThemeData(
///     colorSeed: ColorSeed(green: Color('#059669')),
///   ),
/// );
///
/// void main() {
///   runApp(NakiThemeProvider.fromConfig(
///     configuration: _themeConfig,
///     builder: (context) => MyApp(),
///   ));
/// }
/// ```
/// {@endtemplate}
final class ThemeConfig {
  /// The theme, used in light mode and, without [darkTheme],
  /// in dark mode.
  ///
  /// {@macro NakiThemeData}
  final NakiThemeData? theme;

  /// The theme used in dark mode.
  ///
  /// When `null`, dark mode reuses [theme]: its seed
  /// colours only seed the colour families, so dark mode
  /// keeps its own tones. Fields this theme leaves unset
  /// also come from [theme].
  final NakiThemeData? darkTheme;

  /// Customise light mode properties.
  @Deprecated('Use theme. lightThemeData will be removed in v2.0.0.')
  final NakiThemeData? lightThemeData;

  /// Customise dark mode properties.
  @Deprecated('Use darkTheme. darkThemeData will be removed in v2.0.0.')
  final NakiThemeData? darkThemeData;

  /// Enables theme mode caching and restoration across sessions.
  final bool cacheThemeMode;

  /// Initial theme mode.
  final ThemeMode initialMode;

  /// Scroll bar configuration.
  final ScrollBarConfiguration? scrollBarConfiguration;

  /// Custom styles to add to the theme.
  final List<StyleRule> styles;

  /// {@macro ThemeConfig}
  const ThemeConfig({
    this.initialMode = ThemeMode.system,
    this.cacheThemeMode = false,
    this.theme,
    this.darkTheme,
    @Deprecated('Use theme. lightThemeData will be removed in v2.0.0.')
    this.lightThemeData,
    @Deprecated('Use darkTheme. darkThemeData will be removed in v2.0.0.')
    this.darkThemeData,
    this.scrollBarConfiguration,
    this.styles = const [],
  }) : assert(
         theme == null || lightThemeData == null,
         'Set theme or the deprecated lightThemeData, not both.',
       ),
       assert(
         darkTheme == null || darkThemeData == null,
         'Set darkTheme or the deprecated darkThemeData, not both.',
       );

  /// The default styles for theme modes
  static final defaultStyles = [
    css('html').styles(raw: {'naki-default-styles': 'true'}),
    ...modeStyleRules(_LightModeTokens(), _DarkModeTokens()),
  ];
}

/// (Internal) The tokens a [ThemeConfig] resolves to.
extension ThemeConfigTokens on ThemeConfig? {
  /// The light theme, from [ThemeConfig.theme] or the deprecated field.
  NakiThemeData? get _lightTheme =>
      // ignore: deprecated_member_use_from_same_package
      this?.theme ?? this?.lightThemeData;

  /// The dark theme, from [ThemeConfig.darkTheme] or the deprecated field.
  NakiThemeData? get _darkTheme =>
      // ignore: deprecated_member_use_from_same_package
      this?.darkTheme ?? this?.darkThemeData;

  /// Whether a light or dark theme is set.
  bool get hasTheme => _lightTheme != null || _darkTheme != null;

  /// The light mode tokens: the light theme's, else the defaults.
  Tokens get lightTokens => switch (_lightTheme) {
    final theme? => _LightThemeTokens(theme),
    null => _LightModeTokens(),
  };

  /// The dark mode tokens: the dark theme's, over the light
  /// theme's; else the light theme's, its seed colours only
  /// seeding the colour families; else the defaults.
  ///
  /// Fields the dark theme leaves unset come from the light
  /// theme. Without its own [NakiThemeData.colorSeed], dark mode
  /// uses the light theme's as it would with no dark theme.
  Tokens get darkTokens => switch ((_darkTheme, _lightTheme)) {
    (final dark?, final light?) => _DarkThemeTokens(
      _over(dark, light),
      useLightSeed: dark.colorSeed == null,
    ),
    (final dark?, null) => _DarkThemeTokens(dark),
    (null, final light?) => _DarkThemeTokens(light, useLightSeed: true),
    (null, null) => _DarkModeTokens(),
  };
}

/// [dark] with the fields it leaves unset taken from [light].
///
/// [NakiThemeData.styles] are merged, [dark]'s winning
/// for the same variable.
NakiThemeData _over(NakiThemeData dark, NakiThemeData light) {
  final styles = dark.styles == null || light.styles == null
      ? null
      : {...light.styles!, ...dark.styles!};

  return light.copyWith(
    colorSeed: dark.colorSeed,
    typography: dark.typography,
    spacing: dark.spacing,
    borderWidth: dark.borderWidth,
    elevation: dark.elevation,
    radius: dark.radius,
    // ignore: deprecated_member_use_from_same_package
    component: dark.component,
    components: dark.components,
    styles: styles ?? dark.styles,
  );
}

/// (Internal) The CSS variable rules of [light] and [dark] tokens.
///
/// Variables with the same value in both modes are declared once
/// on `:root`; the rest go to each mode's blocks. A value that
/// reads other variables is shared only when they are all
/// on `:root` too, since `var()` resolves where it is
/// declared and would otherwise carry light values
/// into nested dark subtrees.
List<StyleRule> modeStyleRules(Tokens light, Tokens dark) {
  final lightVariables = light.variables;
  final darkVariables = dark.variables;

  // All variables that are the same in both modes
  final dedupedVariables = {
    for (final MapEntry(key: name, :value) in lightVariables.entries)
      if (darkVariables[name] == value) name: value,
  };

  final root = <String, String>{};

  // Repeats until no more values move, as one may
  // read another shared value
  for (var moved = true; moved;) {
    moved = false;

    for (final MapEntry(key: name, :value) in dedupedVariables.entries) {
      if (root.containsKey(name)) continue;

      final reads = _variableReads.allMatches(value).map((m) => m[1]!);
      if (reads.every(root.containsKey)) {
        root[name] = value;
        moved = true;
      }
    }
  }

  // In the light map's order, so the output doesn't
  // depend on the passes
  final shared = {
    for (final name in lightVariables.keys) name: ?root[name],
  };

  final lightOnly = {
    for (final MapEntry(key: name, :value) in lightVariables.entries)
      if (!root.containsKey(name)) name: value,
  };

  final darkOnly = {
    for (final MapEntry(key: name, :value) in darkVariables.entries)
      if (!root.containsKey(name)) name: value,
  };

  return [
    css(':root').styles(raw: shared),

    css(':root, .naki-light-mode').styles(raw: lightOnly),
    css.media(const MediaQuery.all(prefersColorScheme: ColorScheme.light), [
      css('.naki-system-mode').styles(raw: lightOnly),
    ]),

    css('.naki-dark-mode').styles(raw: darkOnly),
    css.media(const MediaQuery.all(prefersColorScheme: ColorScheme.dark), [
      css('.naki-system-mode').styles(raw: darkOnly),
    ]),
  ];
}

/// The variable names a CSS value reads through `var()`.
final _variableReads = RegExp(r'var\(\s*(--[\w-]+)');
