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
  NakiThemeData? get lightTheme =>
      // ignore: deprecated_member_use_from_same_package
      this?.theme ?? this?.lightThemeData;

  /// The dark theme, from [ThemeConfig.darkTheme] or the deprecated field.
  NakiThemeData? get darkTheme =>
      // ignore: deprecated_member_use_from_same_package
      this?.darkTheme ?? this?.darkThemeData;

  /// Whether a light or dark theme is set.
  bool get hasTheme => lightTheme != null || darkTheme != null;

  /// Whether there are extra style rules.
  bool get hasStyleRules => styleRules.isNotEmpty;

  /// The light mode tokens: the light theme's, else the defaults.
  Tokens get lightTokens => switch (lightTheme) {
    final theme? => _LightThemeTokens(theme),
    null => _LightModeTokens(),
  };

  /// The additional style rules for the application.
  List<StyleRule> get styleRules => this?.styles ?? [];

  /// The dark mode tokens: the dark theme's, over the light
  /// theme's; else the light theme's, its seed colours only
  /// seeding the colour families; else the defaults.
  ///
  /// Fields the dark theme leaves unset come from the light
  /// theme. Without its own [NakiThemeData.colorSeed], dark mode
  /// uses the light theme's as it would with no dark theme.
  Tokens get darkTokens => switch ((darkTheme, lightTheme)) {
    (final dark?, final light?) => _DarkThemeTokens(
      _over(dark, light),
      useLightSeed: dark.colorSeed == null,
    ),
    (final dark?, null) => _DarkThemeTokens(dark),
    (null, final light?) => _DarkThemeTokens(light, useLightSeed: true),
    (null, null) => _DarkModeTokens(),
  };

  /// This configuration with [seed] as its only colour seed,
  /// for a nested [NakiThemeProvider].
  ///
  /// Dark mode takes its own tones from [seed], as it does
  /// from [ThemeConfig.theme] when there is no dark theme.
  ThemeConfig withColorSeed(ColorSeed seed) {
    final dark = darkTheme;

    return ThemeConfig(
      theme: (lightTheme ?? const NakiThemeData()).copyWith(colorSeed: seed),

      // copyWith can't unset the dark theme's own seed
      darkTheme: dark == null
          ? null
          : NakiThemeData(
              typography: dark.typography,
              spacing: dark.spacing,
              borderWidth: dark.borderWidth,
              elevation: dark.elevation,
              radius: dark.radius,
              // ignore: deprecated_member_use_from_same_package
              component: dark.component,
              components: dark.components,
              styles: dark.styles,
              variables: dark.variables,
            ),

      styles: styleRules,
      initialMode: this?.initialMode ?? ThemeMode.system,
      cacheThemeMode: this?.cacheThemeMode ?? false,
      scrollBarConfiguration: this?.scrollBarConfiguration,
    );
  }
}

/// [dark] with the fields it leaves unset taken from [light].
///
/// [NakiThemeData.styles] are merged, [dark]'s winning
/// for the same variable.
NakiThemeData _over(NakiThemeData dark, NakiThemeData light) {
  final styles = dark.styles == null || light.styles == null
      ? null
      : {...light.styles!, ...dark.styles!};

  final variables = dark.variables == null || light.variables == null
      ? null
      : {...light.variables!, ...dark.variables!};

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
    // ignore: deprecated_member_use_from_same_package
    styles: styles ?? dark.styles,
    variables: variables ?? dark.variables,
  );
}

/// (Internal) The CSS variable rules of [light] and [dark] tokens.
/// It will add any extra [styles] to the end of the list.
///
/// Variables with the same value in both modes are declared once
/// on `:root`; the rest go to each mode's blocks. A value that
/// reads other variables is shared only when they are all
/// on `:root` too, since `var()` resolves where it is
/// declared and would otherwise carry light values
/// into nested dark subtrees.
List<StyleRule> modeStyleRules(
  Tokens light,
  Tokens dark, [
  List<StyleRule>? styles,
]) {
  final (lightVariables, darkVariables) = _modeVariables(light, dark);

  final root = _rootVariables(lightVariables, darkVariables);

  final lightOnly = {
    for (final MapEntry(key: name, :value) in lightVariables.entries)
      if (!root.containsKey(name)) name: value,
  };

  final darkOnly = {
    for (final MapEntry(key: name, :value) in darkVariables.entries)
      if (!root.containsKey(name)) name: value,
  };

  return [
    css(':root').styles(raw: root),

    css(':root, .naki-light-mode').styles(raw: lightOnly),
    css.media(const MediaQuery.all(prefersColorScheme: ColorScheme.light), [
      css('.naki-system-mode').styles(raw: lightOnly),
    ]),

    css('.naki-dark-mode').styles(raw: darkOnly),
    css.media(const MediaQuery.all(prefersColorScheme: ColorScheme.dark), [
      css('.naki-system-mode').styles(raw: darkOnly),
    ]),

    if (styles != null) ...styles,
  ];
}

/// (Internal) The rules that give a nested provider the
/// colours of [seed], over the rules [modeStyleRules]
/// writes for [config].
///
/// They are scoped to `className`, to be set on the
/// element that has the theme mode class, and declare
/// only what the seed changes: the colour family steps,
/// the roles drawn from them, and the values declared on `:root`
/// that read either, which `var()` has already resolved there.
({String className, List<StyleRule> rules}) seedStyleRules(
  ColorSeed seed,
  ThemeConfig? config,
) {
  final seeded = config.withColorSeed(seed);
  final unseeded = config.withColorSeed(const ColorSeed());

  final (light, dark) = _modeVariables(seeded.lightTokens, seeded.darkTokens);
  final (configLight, configDark) = _modeVariables(
    config.lightTokens,
    config.darkTokens,
  );

  final steps = seeded.lightTokens.palette.variables.keys.toSet();
  final names = {...steps};

  /// Adds the [variables] that read a step or differ from [others].
  void addColors(
    Map<String, String> variables,
    List<Map<String, String>> others,
  ) {
    for (final MapEntry(key: name, :value) in variables.entries) {
      if (_reads(value).any(steps.contains) ||
          others.any((other) => other[name] != value)) {
        names.add(name);
      }
    }
  }

  addColors(light, [unseeded.lightTokens.variables, configLight]);
  addColors(dark, [unseeded.darkTokens.variables, configDark]);

  final root = {
    ..._rootVariables(light, dark),
    ..._rootVariables(configLight, configDark),
  };

  // Repeats until no more names are added, as a value may read another
  for (var added = true; added;) {
    added = false;

    for (final MapEntry(key: name, :value) in root.entries) {
      if (!names.contains(name) && _reads(value).any(names.contains)) {
        added = names.add(name);
      }
    }
  }

  final shared = {
    for (final MapEntry(key: name, :value) in light.entries)
      if (names.contains(name) && dark[name] == value) name: value,
  };

  final lightOnly = {
    for (final MapEntry(key: name, :value) in light.entries)
      if (names.contains(name) && !shared.containsKey(name)) name: value,
  };

  final darkOnly = {
    for (final MapEntry(key: name, :value) in dark.entries)
      if (names.contains(name) && !shared.containsKey(name)) name: value,
  };

  const anyMode = ':is(.naki-light-mode, .naki-dark-mode, .naki-system-mode)';

  // The same colours share one class, whichever provider sets them
  final className = nakiStableKey('naki-seed', '$shared$lightOnly$darkOnly');

  final rules = [
    css('.$className$anyMode').styles(raw: shared),

    css('.$className.naki-light-mode').styles(raw: lightOnly),
    css.media(const MediaQuery.all(prefersColorScheme: ColorScheme.light), [
      css('.$className.naki-system-mode').styles(raw: lightOnly),
    ]),

    css('.$className.naki-dark-mode').styles(raw: darkOnly),
    css.media(const MediaQuery.all(prefersColorScheme: ColorScheme.dark), [
      css('.$className.naki-system-mode').styles(raw: darkOnly),
    ]),
  ];

  return (className: className, rules: rules);
}

/// The CSS variables of [light] and [dark].
///
/// A colour family step that only one mode reads is in both, when they have
/// the same family. It then goes on `:root`, and a mode class inside
/// a section with other colours doesn't bring the page's back.
(Map<String, String>, Map<String, String>) _modeVariables(
  Tokens light,
  Tokens dark,
) {
  final lightVariables = light.variables;
  final darkVariables = dark.variables;

  final lightSteps = light.palette.variables;
  final darkSteps = dark.palette.variables;

  final steps = {
    for (final MapEntry(key: name, :value) in lightSteps.entries)
      if (darkSteps[name] == value &&
          (lightVariables.containsKey(name) || darkVariables.containsKey(name)))
        name: value,
  };

  return ({...steps, ...lightVariables}, {...steps, ...darkVariables});
}

/// The variables declared once on `:root`: those with the
/// same value in [lightVariables] and [darkVariables]
/// that read no others.
///
/// Kept in the light map's order, so the output
/// doesn't depend on the passes.
Map<String, String> _rootVariables(
  Map<String, String> lightVariables,
  Map<String, String> darkVariables,
) {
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

      if (_reads(value).every(root.containsKey)) {
        root[name] = value;
        moved = true;
      }
    }
  }

  return {
    for (final name in lightVariables.keys) name: ?root[name],
  };
}

/// The variable names a CSS value reads through `var()`.
Iterable<String> _reads(String value) =>
    _variableReads.allMatches(value).map((match) => match[1]!);

final _variableReads = RegExp(r'var\(\s*(--[\w-]+)');
