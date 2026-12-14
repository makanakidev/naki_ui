part of 'theme_data.dart';

// /////////////////////////////////////////////////////////////////////////////
// NAKI THEME MODE TOKENS
// /////////////////////////////////////////////////////////////////////////////

/// Default light theme mode tokens extending [Tokens].
class _LightModeTokens extends Tokens {
  final Map<String, String>? cssVariables;

  /// Creates a [_LightModeTokens] instance with
  /// optional custom CSS variable overrides.
  _LightModeTokens([this.cssVariables]);

  @override
  String get colorScheme => 'light';

  @override
  Map<String, String>? get customVariables => cssVariables;
}

/// Dark theme mode tokens extending [Tokens], overriding
/// color-related variables for dark theme.
class _DarkModeTokens extends Tokens {
  final Map<String, String>? cssVariables;

  /// Creates a [_DarkModeTokens] instance with
  /// optional custom CSS variable overrides.
  _DarkModeTokens([this.cssVariables]);

  @override
  String get colorScheme => 'dark';

  @override
  Map<String, String>? get customVariables => cssVariables;

  // Colour Role Overrides

  @override
  /// ground (dark: `mist-6`).
  String get groundValue => palette.mist.reference(6);

  @override
  /// pane (dark: `mist-10`).
  String get paneValue => palette.mist.reference(10);

  @override
  /// float (dark: `mist-12`).
  String get floatValue => palette.mist.reference(12);

  @override
  /// hollow (dark: `mist-4`).
  String get hollowValue => palette.mist.reference(4);

  @override
  /// shoal (dark: `mist-17`).
  String get shoalValue => palette.mist.reference(17);

  @override
  /// flip (dark: `mist-90`).
  String get flipValue => palette.mist.reference(90);

  @override
  /// glyph (dark: `mist-90`).
  String get glyphValue => palette.mist.reference(90);

  @override
  /// glyph-quiet (dark: `mist-80`).
  String get glyphQuietValue => palette.mist.reference(80);

  @override
  /// glyph-faint (dark: `mist-70`).
  String get glyphFaintValue => palette.mist.reference(70);

  @override
  /// glyph-flip (dark: `mist-17`).
  String get glyphFlipValue => palette.mist.reference(17);

  @override
  /// edge (dark: `mist-60`).
  String get edgeValue => palette.mist.reference(60);

  @override
  /// seam (dark: `mist-30`).
  String get seamValue => palette.mist.reference(30);

  @override
  /// tide (dark: `tide-80`).
  String get tideValue => palette.tide.reference(80);

  @override
  /// tide-glyph (dark: `tide-20`).
  String get tideGlyphValue => palette.tide.reference(20);

  @override
  /// tide-wash (dark: `tide-30`).
  String get tideWashValue => palette.tide.reference(30);

  @override
  /// tide-wash-glyph (dark: `tide-90`).
  String get tideWashGlyphValue => palette.tide.reference(90);

  @override
  /// ember (dark: `ember-80`).
  String get emberValue => palette.ember.reference(80);

  @override
  /// ember-glyph (dark: `ember-20`).
  String get emberGlyphValue => palette.ember.reference(20);

  @override
  /// ember-wash (dark: `ember-30`).
  String get emberWashValue => palette.ember.reference(30);

  @override
  /// ember-wash-glyph (dark: `ember-90`).
  String get emberWashGlyphValue => palette.ember.reference(90);

  @override
  /// moss (dark: `moss-80`).
  String get mossValue => palette.moss.reference(80);

  @override
  /// moss-glyph (dark: `moss-20`).
  String get mossGlyphValue => palette.moss.reference(20);

  @override
  /// moss-wash (dark: `moss-30`).
  String get mossWashValue => palette.moss.reference(30);

  @override
  /// moss-wash-glyph (dark: `moss-90`).
  String get mossWashGlyphValue => palette.moss.reference(90);

  @override
  /// honey (dark: `honey-80`).
  String get honeyValue => palette.honey.reference(80);

  @override
  /// honey-glyph (dark: `honey-20`).
  String get honeyGlyphValue => palette.honey.reference(20);

  @override
  /// honey-wash (dark: `honey-30`).
  String get honeyWashValue => palette.honey.reference(30);

  @override
  /// honey-wash-glyph (dark: `honey-90`).
  String get honeyWashGlyphValue => palette.honey.reference(90);

  @override
  /// veil (dark: black at 70%).
  String get veilValue => 'rgba(0, 0, 0, 0.7)';

  // Lift Overrides

  @override
  /// Card lift (dark: twice the light alpha).
  String get liftLowValue =>
      '0 1px 2px rgb(0 0 0 / 0.12), 0 1px 3px rgb(0 0 0 / 0.2)';

  @override
  /// Menu and popover lift (dark: twice the light alpha).
  String get liftMidValue =>
      '0 1px 2px rgb(0 0 0 / 0.16), 0 2px 6px 2px rgb(0 0 0 / 0.16)';

  @override
  /// Dialog, sheet and snackbar lift (dark: twice the light alpha).
  String get liftHighValue =>
      '0 1px 3px rgb(0 0 0 / 0.2), 0 4px 8px 3px rgb(0 0 0 / 0.2)';

  @override
  /// Dragged item lift (dark: twice the light alpha).
  String get liftPeakValue =>
      '0 2px 3px rgb(0 0 0 / 0.24), 0 6px 10px 4px rgb(0 0 0 / 0.24)';

  // Shadow Color Overrides

  @override
  /// Default shadow color (dark: `rgba(0, 0, 0, 0.4)`).
  String get shadowColorValue => 'rgba(0, 0, 0, 0.4)';

  @override
  /// Small shadow color (dark: `rgba(0, 0, 0, 0.3)`).
  String get smallShadowColorValue => 'rgba(0, 0, 0, 0.3)';

  @override
  /// Medium shadow color (dark: `rgba(0, 0, 0, 0.5)`).
  String get mediumShadowColorValue => 'rgba(0, 0, 0, 0.5)';

  @override
  /// Large shadow color (dark: `rgba(0, 0, 0, 0.6)`).
  String get largeShadowColorValue => 'rgba(0, 0, 0, 0.6)';

  // Selection Component Overrides

  @override
  /// Frosted glass bottom navbar tint (dark: `30%`).
  String get bottomNavbarGlassTintValue => '30%';

  @override
  /// Frosted glass bottom navbar rim strength (dark: `40%`).
  String get bottomNavbarGlassRimValue => '40%';

  @override
  /// Frosted glass bottom navbar droplet backplate (dark: `50%`).
  String get bottomNavbarGlassDropletValue => '50%';

  // Scrolling Component Overrides

  @override
  /// Table header background color (dark: `transparent`).
  String get tableHeaderBgValue => 'transparent';

  @override
  /// Table row hover background color (dark: `transparent`).
  String get tableRowHoverBgValue => 'transparent';

  // Spinner Component Overrides

  @override
  /// Spinner track color (dark: `rgba(255, 255, 255, 0.15)`).
  String get spinnerTrackColorValue => 'rgba(255, 255, 255, 0.15)';

  @override
  /// Card and dialog glass tint (dark: `30%`).
  String get glassTintValue => '30%';

  @override
  /// Card and dialog glass rim strength (dark: `40%`).
  String get glassRimValue => '40%';

  @override
  /// Spinner glass rim strength (dark: `40%`).
  String get spinnerGlassRimValue => '40%';

  // Overlay Component Overrides

  @override
  /// Popover box shadow
  /// (dark: `0 10px 15px -3px rgba(0, 0, 0, 0.4),
  /// 0 4px 6px -4px rgba(0, 0, 0, 0.4)`).
  String get popoverShadowValue =>
      '0 10px 15px -3px rgba(0, 0, 0, 0.4), 0 4px 6px -4px rgba(0, 0, 0, 0.4)';

  // BottomSheet Component Overrides

  @override
  /// BottomSheet drag handle color (dark: `rgba(148, 163, 184, 0.4)`).
  String get bottomSheetHandleColorValue => 'rgba(148, 163, 184, 0.4)';

  // CodeBlock Component Overrides

  @override
  /// CodeBlock background color (dark `#282c34`).
  String get codeBlockBgColorValue => '#282c34';

  @override
  /// CodeBlock tab group background color (dark `#21252b`).
  String get codeBlockTabGroupBgColorValue => '#21252b';

  @override
  /// CodeBlock selected tab background color (dark `#fafafa`).
  String get codeBlockSelectedTabBgColorValue => '#fafafa';

  @override
  /// CodeBlock selected tab text color (dark: `#24292e`).
  String get codeBlockSelectedTabFgColorValue => '#24292e';

  @override
  /// CodeBlock translucent highlighted line background color.
  String get codeBlockHighlightedLineBgColorValue => 'rgba(88,166,255,0.15)';
}
