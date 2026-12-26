part of 'theme.dart';

// /////////////////////////////////////////////////////////////////////////////
// NAKI THEME COMPONENTS
// /////////////////////////////////////////////////////////////////////////////

/// {@template NakiThemeProvider}
/// A Naki component that propagates theme state down the component tree.
///
/// * Enables switching between theme modes.
/// * Caches theme mode and restores it in subsequent sessions.
/// * Can be used as the root component of a Jaspr application or
/// wrap a Naki component to access and use theme-specific styles.
///
/// **For a more robust theme management, consider using [NakiApp] or
/// [NakiThemeProvider.fromConfig] constructor in a `@client` annotated
/// component.**
///
/// ### Example
///
/// ```dart
/// @override
/// Component build(BuildContext context) {
///   return NakiThemeProvider(
///     mode: ThemeMode.light,
///     builder: (context) => const Scaffold(
///       body: NakiText('Hello world'),
///     ),
///   );
/// }
/// ```
///
/// ### Nested themes
///
/// Inside another [NakiThemeProvider] (or [NakiApp]), a
/// provider themes only its own subtree: it keeps the
/// surrounding theme, and takes its own [mode] and
/// [colorSeed]. The page around it doesn't change.
///
/// ```dart
/// NakiThemeProvider(
///   mode: ThemeMode.dark,
///   colorSeed: const ColorSeed(tide: Color('#0f766e')),
///   builder: (context) => const Card(child: NakiText('Teal and dark')),
/// );
/// ```
///
/// In a `@client` component on a page rendered by a server-side [NakiApp],
/// the provider can't read the app's [NakiThemeData] in Dart, but its CSS
/// still applies. [setMode] and [toggleMode] switch the whole page there,
/// while changing [mode] switches only this subtree. A provider made with
/// [NakiThemeProvider.fromConfig] switches the whole page when its
/// [ThemeConfig.initialMode] changes.
/// {@endtemplate}
class NakiThemeProvider extends StatefulComponent {
  /// Initial theme mode (default is [ThemeMode.system]).
  final ThemeMode mode;

  /// Seed colours for this subtree, in place of the surrounding theme's.
  ///
  /// Colours it leaves unset use the defaults; to keep the app's, pass a
  /// [ColorSeed.copyWith] of its seed. Dark mode takes its own tones from
  /// the seed, as it does when [NakiApp] has no dark theme.
  ///
  /// When `null`, the subtree keeps the surrounding theme's colours.
  final ColorSeed? colorSeed;

  /// Allow theme mode caching and restoration on page loads.
  ///
  /// When [configuration] is provided, this value is ignored and
  /// [ThemeConfig.cacheThemeMode] value is used instead.
  final bool enableCache;

  /// [ThemeConfig] enables you to customize theme by:
  ///
  /// * setting custom light and dark mode styles
  /// * providing additional custom styles
  /// * overriding the default theme
  /// * enabling theme caching and restoration
  final ThemeConfig? configuration;

  /// Child component subtree.
  final ComponentBuilder builder;

  /// Optional callback executed when theme mode changes.
  final ValueChanged<ThemeMode>? onModeChanged;

  /// {@macro NakiThemeProvider}
  const NakiThemeProvider({
    required this.builder,
    this.mode = ThemeMode.system,
    this.colorSeed,
    this.onModeChanged,
    super.key,
  }) : enableCache = false,
       configuration = null;

  /// Creates a [NakiThemeProvider] instance using [ThemeConfig].
  ///
  /// This is the recommended constructor when you need to customize
  /// light and dark mode theme tokens.
  ///
  /// **NOTE: Do not use this constructor if theme configuration is already
  /// handled by [NakiApp] because there can only be one instance of
  /// [ThemeConfig] in an application.**
  NakiThemeProvider.fromConfig({
    required this.configuration,
    required this.builder,
    super.key,
  }) : onModeChanged = null,
       colorSeed = null,
       mode = configuration?.initialMode ?? ThemeMode.system,
       enableCache = configuration?.cacheThemeMode ?? false;

  /// Finds the nearest [InheritedTheme] instance in the component tree.
  /// This scans the component tree upwards from the parent of [context]
  /// until it finds an instance of [InheritedTheme].
  ///
  /// Returns `null` if no [InheritedTheme] is in the component tree.
  static InheritedTheme? of(BuildContext context) {
    return context.dependOnInheritedComponentOfExactType<InheritedTheme>();
  }

  /// Toggles the current theme mode.
  ///
  /// Returns `true` if successful, `false` if no [NakiThemeProvider]
  /// is in the component tree.
  static bool toggleMode(BuildContext context) {
    final state = of(context);
    if (state == null) return false;
    state.toggleMode();
    return true;
  }

  /// Sets theme mode to the provided mode.
  ///
  /// Returns `true` if successful, `false` if no [NakiThemeProvider]
  /// is in the component tree.
  static bool setMode(BuildContext context, ThemeMode mode) {
    final state = of(context);
    if (state == null) return false;
    state.setMode(mode);
    return true;
  }

  /// Brightness of the active theme relative to the [context].
  ///
  /// Returns `null` when there's no [NakiThemeProvider]
  /// in the component tree.
  static Brightness? brightnessOf(BuildContext context) =>
      of(context)?.brightness;

  /// System brightness is only available in client-side.
  ///
  /// Returns `null` in server-side or when there's no
  /// [NakiThemeProvider] in the component tree.
  static Brightness? systemBrightness(BuildContext context) =>
      of(context)?.systemBrightness;

  /// Design tokens of the active theme relative to the [context].
  ///
  /// Returns global tokens for backward compatibility if no
  /// [NakiThemeProvider] is in the component tree.
  static Tokens tokensOf(BuildContext context) =>
      of(context)?.tokens ?? Tokens.current;

  /// Returns the current theme mode.
  ///
  /// Returns [ThemeMode.system] for backward compatibility if no
  /// [NakiThemeProvider] is in the component tree.
  static ThemeMode modeOf(BuildContext context) =>
      of(context)?.mode ?? ThemeMode.system;

  @override
  State<NakiThemeProvider> createState() => _NakiThemeProviderState();

  static List<StyleRule> get styles => ThemeStyles.foundation;
}

class _NakiThemeProviderState extends State<NakiThemeProvider>
    with NakiStatefulMixin {
  late Tokens _tokens;
  late ThemeMode _mode;

  Brightness _brightness = Brightness.light;
  Brightness? _systemBrightness;
  ThemeConfig? _config;

  /// The theme around this provider, or null at the top of the tree.
  InheritedTheme? _parent;

  /// The colour seed in effect, this provider's or the nearest one's.
  ColorSeed? _seed;

  /// Class name and rules of [_seed].
  ({String className, List<StyleRule> rules})? _seedStyles;

  bool _isRoot = false;
  bool _isClientComponent = false;
  bool _initialized = false;
  bool _allowCache = false;

  /// Whether this provider's colors are fading to a new mode.
  bool _isFading = false;

  /// Ends the fade.
  Timer? _fadeTimer;

  final BrowserLifecycleListeners _lifecycle = BrowserLifecycleListeners();
  final _domIdRegistry = NakiDomIdRegistry();

  @override
  void setState(VoidCallback fn) {
    if (mounted && kIsWeb) super.setState(fn);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    _parent = NakiThemeProvider.of(context);
    _isClientComponent = isNakiClientComponent(context);

    if (!_initialized) {
      _initialized = true;
      _initializeTheme();
    } else if (!_isRoot) {
      // the surrounding theme changed;
      // the mode is this provider's own
      _syncConfig();
      _syncTokens();
    }
  }

  @override
  FutureOr<VoidCallback?> afterRender(BuildContext context) {
    // registers the colors ahead, so the first switch fades too
    if (!_isRoot && kIsWeb) themeColorTransition();

    if (_isRoot) {
      _lifecycle.whenSystemThemeChanged = (mode) {
        _systemBrightness = mode == ThemeMode.dark
            ? Brightness.dark
            : Brightness.light;

        if (_mode == ThemeMode.system) {
          _brightness = _systemBrightness!;

          _tokens = _brightness == Brightness.dark
              ? _config.darkTokens
              : _config.lightTokens;
        }

        setState(() {});
      };

      _lifecycle.register();
    }

    return _lifecycle.dispose;
  }

  @override
  void didUpdateComponent(NakiThemeProvider oldComponent) {
    super.didUpdateComponent(oldComponent);

    if (oldComponent.mode != component.mode ||
        oldComponent.configuration != component.configuration) {
      _initializeTheme(true);
    } else if (oldComponent.colorSeed != component.colorSeed) {
      _syncConfig();
      _syncTokens();
    }
  }

  @override
  void dispose() {
    _fadeTimer?.cancel();
    _lifecycle.dispose();
    super.dispose();
  }

  /// Returns the brightness of the active theme.
  Brightness get brightness => _brightness;

  /// Returns the browser's brightness preference.
  /// Returns `null` in server-side.
  Brightness? get systemBrightness => _systemBrightness;

  /// Returns the current theme tokens.
  Tokens get tokens => _tokens;

  /// Initialize theme data from component properties.
  void _initializeTheme([bool refresh = false]) {
    // set theme mode
    _mode = component.mode;

    // determine if this is the root theme component
    _isRoot = component.configuration != null;

    // set configuration
    _syncConfig();

    // set cache flag
    _allowCache = component.enableCache;

    if (kIsWeb) {
      _systemBrightness ??=
          window.matchMedia('(prefers-color-scheme: dark)').matches
          ? Brightness.dark
          : Brightness.light;
    }

    // sync tokens
    _syncTokens(refresh: refresh);

    if (refresh) _fadeMode();

    // a `@client` component's own mode leaves the page around it alone,
    // unless the provider holds the page's configuration
    if (refresh && (_isRoot || !_isClientComponent)) _updateRootTheme();
  }

  /// The configuration around this provider, before any [_seed].
  ThemeConfig? get _baseConfig =>
      component.configuration ?? _parent?.configuration;

  /// Sync the configuration and colour seed with the component
  /// and the surrounding theme.
  void _syncConfig() {
    final seed = _isRoot ? null : component.colorSeed ?? _parent?.colorSeed;
    final config = _baseConfig;

    _seed = seed;
    _config = seed == null ? config : config.withColorSeed(seed);
    _seedStyles = seed == null ? null : seedStyleRules(seed, config);
  }

  /// Applies the mode to the page, unless this provider
  /// only themes a part of it.
  void _updateRootTheme() {
    if (_isRoot || _parent == null) updateRootTheme(_mode.name);
  }

  /// Set new theme mode.
  void setMode(ThemeMode newMode) {
    if (_mode == newMode) return;

    _mode = newMode;
    _syncTokens(refresh: true);
    _updateRootTheme();
    _fadeMode();

    component.onModeChanged?.call(_mode);
    setState(() {});
  }

  /// Fades this provider's colors to its new mode, when it sets the mode on
  /// its own element; the page's fade on `<html>` can't reach them there.
  void _fadeMode() {
    if (_isRoot || !kIsWeb) return;

    _isFading = true;
    _fadeTimer?.cancel();
    _fadeTimer = Timer(
      const Duration(milliseconds: 150),
      () => setState(() => _isFading = false),
    );
  }

  /// Toggle theme mode (light <-> dark <-> system).
  void toggleMode() {
    setMode(
      _mode == ThemeMode.dark
          ? ThemeMode.light
          : _mode == ThemeMode.light
          ? ThemeMode.system
          : ThemeMode.dark,
    );
  }

  /// Sync tokens.
  void _syncTokens({bool refresh = false}) {
    // restore cached theme if enabled
    if (_allowCache && kIsWeb) {
      final cachedTheme = _getCachedTheme(refresh);
      if (_mode != cachedTheme) _mode = cachedTheme;
    }

    // update brightness
    _brightness = _mode == ThemeMode.dark
        ? Brightness.dark
        : _mode == ThemeMode.light
        ? Brightness.light
        : (_systemBrightness ?? Brightness.light);

    // update tokens
    final lmTokens = _config.lightTokens;
    final dmTokens = _config.darkTokens;

    _tokens = switch (_mode) {
      ThemeMode.dark => dmTokens,
      ThemeMode.light => lmTokens,
      ThemeMode.system => _brightness == Brightness.dark ? dmTokens : lmTokens,
    };
  }

  /// Get cached theme from local storage. If not found,
  /// set it to [_mode] and return it.
  ThemeMode _getCachedTheme([bool refresh = false]) {
    final cached = NakiStorage.get<String>('theme-mode');

    if (cached == null || refresh) {
      NakiStorage.set('theme-mode', _mode.name);
      return _mode;
    }

    return ThemeMode.from(cached);
  }

  @override
  Component build(BuildContext context) {
    final scrollBarConfig = _config?.scrollBarConfiguration;
    final setCustomTokens =
        _isRoot && (_config.hasTheme || _config.hasStyleRules);

    final styles = <StyleRule>[];
    final baseStyles = ThemeConfig.defaultStyles;
    final hasNakiApp = AppScope.of(context) != null;

    // a provider inside another theme, or in a `@client` component,
    // uses the styles already on the page
    final isTopLevel = _isRoot || (_parent == null && !_isClientComponent);

    // Set default styles if NakiApp is not in the component tree and this
    // provider is the top-level theme component without custom tokens
    if (!hasNakiApp && !setCustomTokens && isTopLevel) {
      // scroll bar style rules
      if (scrollBarConfig != null) {
        styles.addAll(Rules.buildScrollbarRules(':root', scrollBarConfig));
      }

      // default and custom style rules
      styles.addAll([...baseStyles, ..._config.styleRules]);
    }

    // Set custom theme styles if tokens are provided
    if (setCustomTokens) {
      // scroll bar style rules
      if (scrollBarConfig != null) {
        styles.addAll(Rules.buildScrollbarRules(':root', scrollBarConfig));
      }

      // light/dark mode and custom style rules
      styles.addAll(
        modeStyleRules(
          _config.lightTokens,
          _config.darkTokens,
          _config.styleRules,
        ),
      );
    }

    final themedContent = InheritedTheme(
      mode: _mode,
      tokens: _tokens,
      brightness: _brightness,
      systemBrightness: _systemBrightness,
      configuration: _baseConfig,
      colorSeed: _seed,
      onSetMode: setMode,
      onToggleMode: toggleMode,
      child: _ThemeBuilder(
        mode: _mode,
        isFading: _isFading,
        styles: styles,
        builder: component.builder,
        hasConfig: _isRoot,
        seedStyles: _seedStyles,
      ),
    );

    if (NakiDomIdScope.maybeOf(context) != null) return themedContent;

    return NakiDomIdScope(
      registry: _isClientComponent ? NakiDomIdRegistry.client : _domIdRegistry,
      child: _isClientComponent
          ? StyleHost(child: themedContent)
          : themedContent,
    );
  }
}

/// Whether [a] and [b] set the same themes.
bool _sameThemes(ThemeConfig? a, ThemeConfig? b) =>
    identical(a, b) ||
    (a.lightTheme == b.lightTheme && a.darkTheme == b.darkTheme);

/// Inherited theme component propagated down the component tree.
class InheritedTheme extends InheritedComponent {
  /// Active theme mode.
  final ThemeMode mode;

  /// Design tokens for the active theme.
  final Tokens tokens;

  /// Theme configuration used to create this theme.
  ///
  /// A nested theme has the configuration of the theme around it.
  final ThemeConfig? configuration;

  /// The [NakiThemeProvider.colorSeed] in effect, set by the nearest
  /// provider that has one. It replaces the [configuration]'s.
  final ColorSeed? colorSeed;

  /// Brightness preference of the browser.
  /// Returns `null` in server mode.
  final Brightness? systemBrightness;

  /// Brightness of the active theme.
  final Brightness brightness;

  /// Callback to set theme mode.
  final ValueChanged<ThemeMode> _onSetMode;

  /// Callback to toggle theme mode.
  final VoidCallback _onToggleMode;

  /// Creates an [InheritedTheme] instance.
  const InheritedTheme({
    super.key,
    required this.mode,
    required this.tokens,
    required super.child,
    required this.brightness,
    this.systemBrightness,
    this.configuration,
    this.colorSeed,
    required ValueChanged<ThemeMode> onSetMode,
    required VoidCallback onToggleMode,
  }) : _onSetMode = onSetMode,
       _onToggleMode = onToggleMode;

  /// Toggles the theme mode between light, dark, and system.
  void toggleMode() => _onToggleMode();

  /// Sets the theme mode to the provided mode.
  void setMode(ThemeMode mode) => _onSetMode(mode);

  @override
  bool updateShouldNotify(InheritedTheme oldComponent) {
    return oldComponent.mode != mode ||
        oldComponent.tokens != tokens ||
        oldComponent.brightness != brightness ||
        oldComponent.systemBrightness != systemBrightness ||
        oldComponent.colorSeed != colorSeed ||
        !_sameThemes(oldComponent.configuration, configuration);
  }
}

/// Gives [child] an [OverlayHost] when nothing above it hosts overlays,
/// so `showSnackbar` and `showDialog` work in a `@client` component
/// without a `Navigator`.
///
/// The host renders inside the provider's own element, or beside it under
/// the same mode and seed classes, so overlays keep this provider's theme.
/// It leaves out the page's `OverlayRegion`, which a `Navigator` owns.
Component _withOverlayHost(BuildContext context, Component child) {
  final hasHost =
      OverlayHost.maybeOf(context) != null || AppScope.of(context) != null;
  return hasHost ? child : OverlayHost(region: false, child: child);
}

class _LocalThemeBuilder extends StatelessComponent {
  final ComponentBuilder builder;
  final ThemeMode mode;
  final ({String className, List<StyleRule> rules})? seedStyles;

  /// Whether the colors are fading to [mode].
  final bool isFading;

  const _LocalThemeBuilder({
    required this.builder,
    required this.mode,
    this.seedStyles,
    this.isFading = false,
  });

  @override
  Component build(BuildContext context) {
    final modeClass = switch (mode) {
      ThemeMode.light => 'naki-light-mode',
      ThemeMode.dark => 'naki-dark-mode',
      _ => 'naki-system-mode',
    };

    // Kept without a seed too, so setting one
    // doesn't remount the child
    return StyleScope(
      id: seedStyles?.className ?? 'naki-seed',
      rules: seedStyles?.rules ?? const [],
      child: NakiWrapElement(
        classes: joinClasses([
          modeClass,
          ?seedStyles?.className,
          if (isFading) 'naki-switching-theme',
        ]),
        styles: isFading
            ? Styles(raw: {'transition': themeColorTransition()})
            : null,
        child: builder(context),
      ),
    );
  }
}

class _ThemeBuilder extends StatelessComponent {
  final List<StyleRule> styles;
  final ComponentBuilder builder;
  final ThemeMode mode;
  final bool hasConfig;
  final ({String className, List<StyleRule> rules})? seedStyles;

  /// Whether the colors are fading to [mode].
  final bool isFading;

  _ThemeBuilder({
    required this.styles,
    required this.builder,
    required this.mode,
    this.hasConfig = false,
    this.seedStyles,
    this.isFading = false,
  });

  @override
  Component build(BuildContext context) {
    final child = hasConfig
        ? _withOverlayHost(context, builder(context))
        : _LocalThemeBuilder(
            builder: (context) => _withOverlayHost(context, builder(context)),
            mode: mode,
            seedStyles: seedStyles,
            isFading: isFading,
          );

    return styles.isEmpty
        ? child
        : NakiFragment([
            Document.head(children: [StyleRules(styles, id: 'naki-tokens')]),
            child,
          ]);
  }
}
