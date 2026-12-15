import 'package:jaspr/dom.dart';

import 'palette.dart';
import 'theme_data.dart' show LightThemeData;
import 'type_role.dart';

/// Represents an individual design token consisting of a fallback CSS value
/// and its corresponding CSS variable name (e.g. `--naki-green`).
class Token {
  /// The default fallback value of this token (e.g. `#15803d` or `12px`).
  final String value;

  /// The CSS variable name (e.g. `--naki-green`).
  final String name;

  /// The typed [Color] representation of this token if it represents
  /// a color variable, or `null` for non-color design tokens.
  final Color? color;

  /// Creates a constant [Token] definition.
  const Token({required this.value, required this.name, this.color});

  @override
  /// Returns the CSS variable name, allowing the token to
  /// be interpolated directly.
  ///
  /// Example:
  /// ```dart
  /// final color = 'var(${Tokens.current.green})'; // var(--naki-green)
  /// ```
  String toString() => name;
}

/// Abstract base class for Naki Design System tokens and
/// theme mode token collections.
///
/// Subclasses (e.g. `LightModeTokens`, `DarkModeTokens`) can
/// extend [Tokens] and override color-related token variables to
/// customize themes.
abstract class Tokens {
  /// Default tokens used for CSS variable names and fallback values.
  ///
  /// Active theme values are request-local and available from
  /// `NakiThemeProvider.tokensOf` or `context.themeTokens`.
  static Tokens current = LightThemeData();

  /// User-defined style properties applied on top of [current] theme
  /// tokens when [variables] is called.
  ///
  /// Set by `NakiThemeProvider` when `additionalStyles` is provided.
  /// Entries override matching token variables. Set to `null`
  /// to clear custom styles.
  Map<String, String>? get customVariables;

  /// The color scheme of the current theme mode.
  String get colorScheme;

  // ===========================================================================
  // Colour Families
  // ===========================================================================

  /// The colour families every colour role is drawn from.
  ///
  /// Theme data seeds them from `ColorSeed.tide`, `ember`, `moss` and
  /// `honey`; the defaults are precomputed.
  NakiPalette get palette => NakiPalette.standard;

  /// An alias of [role]: its variable, falling back to its value.
  String _alias(Token role) => 'var(${role.name}, ${role.value})';

  // ===========================================================================
  // Colour Roles
  // ===========================================================================

  /// Default value for [ground].
  String get groundValue => palette.mist.reference(98);

  /// Plane for the page (light: `mist-98`, dark: `mist-6`,
  /// CSS variable: `--naki-ground`).
  Token get ground => Token(
    value: groundValue,
    name: '--naki-ground',
    color: const Color('var(--naki-ground)'),
  );

  /// Default value for [pane].
  String get paneValue => palette.mist.reference(100);

  /// Plane for cards, fields and sheets (light: `mist-100`, dark: `mist-10`,
  /// CSS variable: `--naki-pane`).
  Token get pane => Token(
    value: paneValue,
    name: '--naki-pane',
    color: const Color('var(--naki-pane)'),
  );

  /// Default value for [float].
  String get floatValue => palette.mist.reference(100);

  /// Plane for menus, popovers and dialogs, which sit on
  /// a lift (light: `mist-100`, dark: `mist-12`,
  /// CSS variable: `--naki-float`).
  Token get float => Token(
    value: floatValue,
    name: '--naki-float',
    color: const Color('var(--naki-float)'),
  );

  /// Default value for [hollow].
  String get hollowValue => palette.mist.reference(96);

  /// Plane for recessed areas: code, tab strips, table
  /// headers and filled cards (light: `mist-96`, dark: `mist-4`,
  /// CSS variable: `--naki-hollow`).
  Token get hollow => Token(
    value: hollowValue,
    name: '--naki-hollow',
    color: const Color('var(--naki-hollow)'),
  );

  /// Default value for [shoal].
  String get shoalValue => palette.mist.reference(92);

  /// Plane that stands out from [ground] and [pane] more than [hollow]:
  /// filled cards and strong tinted areas (light: `mist-92`, dark: `mist-17`,
  /// CSS variable: `--naki-shoal`).
  Token get shoal => Token(
    value: shoalValue,
    name: '--naki-shoal',
    color: const Color('var(--naki-shoal)'),
  );

  /// Default value for [flip].
  String get flipValue => palette.mist.reference(17);

  /// Plane for the opposite-mode plane under tooltips
  /// and snackbars (light: `mist-17`, dark: `mist-90`,
  /// CSS variable: `--naki-flip`).
  Token get flip => Token(
    value: flipValue,
    name: '--naki-flip',
    color: const Color('var(--naki-flip)'),
  );

  /// Default value for [glyph].
  String get glyphValue => palette.mist.reference(12);

  /// Glyph colour for body text and headings
  /// (light: `mist-12`, dark: `mist-90`,
  /// CSS variable: `--naki-glyph`).
  Token get glyph => Token(
    value: glyphValue,
    name: '--naki-glyph',
    color: const Color('var(--naki-glyph)'),
  );

  /// Default value for [glyphQuiet].
  String get glyphQuietValue => palette.mist.reference(30);

  /// Glyph colour for supporting text, labels and
  /// icons (light: `mist-30`, dark: `mist-80`,
  /// CSS variable: `--naki-glyph-quiet`).
  Token get glyphQuiet => Token(
    value: glyphQuietValue,
    name: '--naki-glyph-quiet',
    color: const Color('var(--naki-glyph-quiet)'),
  );

  /// Default value for [glyphFaint].
  String get glyphFaintValue => palette.mist.reference(40);

  /// Glyph colour for placeholders and line numbers
  /// (light: `mist-40`, dark: `mist-70`,
  /// CSS variable: `--naki-glyph-faint`).
  Token get glyphFaint => Token(
    value: glyphFaintValue,
    name: '--naki-glyph-faint',
    color: const Color('var(--naki-glyph-faint)'),
  );

  /// Default value for [glyphFlip].
  String get glyphFlipValue => palette.mist.reference(96);

  /// Glyph colour for text and icons on [flip]
  /// (light: `mist-96`, dark: `mist-17`,
  /// CSS variable: `--naki-glyph-flip`).
  Token get glyphFlip => Token(
    value: glyphFlipValue,
    name: '--naki-glyph-flip',
    color: const Color('var(--naki-glyph-flip)'),
  );

  /// Default value for [edge].
  String get edgeValue => palette.mist.reference(50);

  /// Edge colour for outlines that must be seen,
  /// such as fields and checkboxes (light: `mist-50`, dark: `mist-60`,
  /// CSS variable: `--naki-edge`).
  Token get edge => Token(
    value: edgeValue,
    name: '--naki-edge',
    color: const Color('var(--naki-edge)'),
  );

  /// Default value for [seam].
  String get seamValue => palette.mist.reference(80);

  /// Edge colour for dividers, card borders and
  /// table lines (light: `mist-80`, dark: `mist-30`,
  /// CSS variable: `--naki-seam`).
  Token get seam => Token(
    value: seamValue,
    name: '--naki-seam',
    color: const Color('var(--naki-seam)'),
  );

  /// Default value for [tide].
  String get tideValue => palette.tide.reference(40);

  /// Solid colour of the brand: filled buttons,
  /// links and selection (light: `tide-40`, dark: `tide-80`,
  /// CSS variable: `--naki-tide`).
  Token get tide => Token(
    value: tideValue,
    name: '--naki-tide',
    color: const Color('var(--naki-tide)'),
  );

  /// Default value for [tideGlyph].
  String get tideGlyphValue => palette.mist.reference(100);

  /// Text and icons on [tide] (light: `mist-100`, dark: `tide-20`,
  /// CSS variable: `--naki-tide-glyph`).
  Token get tideGlyph => Token(
    value: tideGlyphValue,
    name: '--naki-tide-glyph',
    color: const Color('var(--naki-tide-glyph)'),
  );

  /// Default value for [tideWash].
  String get tideWashValue => palette.tide.reference(90);

  /// Soft tint of [tide] for tonal backgrounds
  /// (light: `tide-90`, dark: `tide-30`,
  /// CSS variable: `--naki-tide-wash`).
  Token get tideWash => Token(
    value: tideWashValue,
    name: '--naki-tide-wash',
    color: const Color('var(--naki-tide-wash)'),
  );

  /// Default value for [tideWashGlyph].
  String get tideWashGlyphValue => palette.tide.reference(20);

  /// Text and icons on [tideWash] (light: `tide-20`, dark: `tide-90`,
  /// CSS variable: `--naki-tide-wash-glyph`).
  Token get tideWashGlyph => Token(
    value: tideWashGlyphValue,
    name: '--naki-tide-wash-glyph',
    color: const Color('var(--naki-tide-wash-glyph)'),
  );

  /// Default value for [ember].
  String get emberValue => palette.ember.reference(40);

  /// Solid colour of danger: errors and
  /// destructive actions (light: `ember-40`, dark: `ember-80`,
  /// CSS variable: `--naki-ember`).
  Token get ember => Token(
    value: emberValue,
    name: '--naki-ember',
    color: const Color('var(--naki-ember)'),
  );

  /// Default value for [emberGlyph].
  String get emberGlyphValue => palette.mist.reference(100);

  /// Text and icons on [ember] (light: `mist-100`, dark: `ember-20`,
  /// CSS variable: `--naki-ember-glyph`).
  Token get emberGlyph => Token(
    value: emberGlyphValue,
    name: '--naki-ember-glyph',
    color: const Color('var(--naki-ember-glyph)'),
  );

  /// Default value for [emberWash].
  String get emberWashValue => palette.ember.reference(90);

  /// Soft tint of [ember] for tonal backgrounds
  /// (light: `ember-90`, dark: `ember-30`,
  /// CSS variable: `--naki-ember-wash`).
  Token get emberWash => Token(
    value: emberWashValue,
    name: '--naki-ember-wash',
    color: const Color('var(--naki-ember-wash)'),
  );

  /// Default value for [emberWashGlyph].
  String get emberWashGlyphValue => palette.ember.reference(20);

  /// Text and icons on [emberWash] (light: `ember-20`, dark: `ember-90`,
  /// CSS variable: `--naki-ember-wash-glyph`).
  Token get emberWashGlyph => Token(
    value: emberWashGlyphValue,
    name: '--naki-ember-wash-glyph',
    color: const Color('var(--naki-ember-wash-glyph)'),
  );

  /// Default value for [moss].
  String get mossValue => palette.moss.reference(40);

  /// Solid colour of success (light: `moss-40`, dark: `moss-80`,
  /// CSS variable: `--naki-moss`).
  Token get moss => Token(
    value: mossValue,
    name: '--naki-moss',
    color: const Color('var(--naki-moss)'),
  );

  /// Default value for [mossGlyph].
  String get mossGlyphValue => palette.mist.reference(100);

  /// Text and icons on [moss] (light: `mist-100`, dark: `moss-20`,
  /// CSS variable: `--naki-moss-glyph`).
  Token get mossGlyph => Token(
    value: mossGlyphValue,
    name: '--naki-moss-glyph',
    color: const Color('var(--naki-moss-glyph)'),
  );

  /// Default value for [mossWash].
  String get mossWashValue => palette.moss.reference(90);

  /// Soft tint of [moss] for tonal backgrounds
  /// (light: `moss-90`, dark: `moss-30`,
  /// CSS variable: `--naki-moss-wash`).
  Token get mossWash => Token(
    value: mossWashValue,
    name: '--naki-moss-wash',
    color: const Color('var(--naki-moss-wash)'),
  );

  /// Default value for [mossWashGlyph].
  String get mossWashGlyphValue => palette.moss.reference(20);

  /// Text and icons on [mossWash] (light: `moss-20`, dark: `moss-90`,
  /// CSS variable: `--naki-moss-wash-glyph`).
  Token get mossWashGlyph => Token(
    value: mossWashGlyphValue,
    name: '--naki-moss-wash-glyph',
    color: const Color('var(--naki-moss-wash-glyph)'),
  );

  /// Default value for [honey].
  String get honeyValue => palette.honey.reference(40);

  /// Solid colour of warning (light: `honey-40`, dark: `honey-80`,
  /// CSS variable: `--naki-honey`).
  Token get honey => Token(
    value: honeyValue,
    name: '--naki-honey',
    color: const Color('var(--naki-honey)'),
  );

  /// Default value for [honeyGlyph].
  String get honeyGlyphValue => palette.mist.reference(100);

  /// Text and icons on [honey] (light: `mist-100`, dark: `honey-20`,
  /// CSS variable: `--naki-honey-glyph`).
  Token get honeyGlyph => Token(
    value: honeyGlyphValue,
    name: '--naki-honey-glyph',
    color: const Color('var(--naki-honey-glyph)'),
  );

  /// Default value for [honeyWash].
  String get honeyWashValue => palette.honey.reference(90);

  /// Soft tint of [honey] for tonal backgrounds
  /// (light: `honey-90`, dark: `honey-30`,
  /// CSS variable: `--naki-honey-wash`).
  Token get honeyWash => Token(
    value: honeyWashValue,
    name: '--naki-honey-wash',
    color: const Color('var(--naki-honey-wash)'),
  );

  /// Default value for [honeyWashGlyph].
  String get honeyWashGlyphValue => palette.honey.reference(20);

  /// Text and icons on [honeyWash] (light: `honey-20`, dark: `honey-90`,
  /// CSS variable: `--naki-honey-wash-glyph`).
  Token get honeyWashGlyph => Token(
    value: honeyWashGlyphValue,
    name: '--naki-honey-wash-glyph',
    color: const Color('var(--naki-honey-wash-glyph)'),
  );

  /// Default value for [beacon].
  String get beaconValue => _alias(tide);

  /// Focus border colour; focus stays opt-in (default: the [tide] role),
  /// CSS variable: `--naki-beacon`.
  Token get beacon => Token(
    value: beaconValue,
    name: '--naki-beacon',
    color: const Color('var(--naki-beacon)'),
  );

  /// Default value for [veil].
  String get veilValue => 'rgba(0, 0, 0, 0.5)';

  /// Modal barrier colour (light: black at 50%, dark: black at 70%),
  /// CSS variable: `--naki-veil`.
  Token get veil => Token(
    value: veilValue,
    name: '--naki-veil',
    color: const Color('var(--naki-veil)'),
  );

  /// Default value for [dormant].
  String get dormantValue => _glyphAt(38);

  /// Glyph colour of disabled components
  /// (default: [glyph] at 38%), CSS variable: `--naki-dormant`.
  Token get dormant => Token(
    value: dormantValue,
    name: '--naki-dormant',
    color: const Color('var(--naki-dormant)'),
  );

  /// Default value for [dormantPlane].
  String get dormantPlaneValue => _glyphAt(12);

  /// Container colour of disabled components
  /// (default: [glyph] at 12%), CSS variable: `--naki-dormant-plane`.
  Token get dormantPlane => Token(
    value: dormantPlaneValue,
    name: '--naki-dormant-plane',
    color: const Color('var(--naki-dormant-plane)'),
  );

  /// [glyph] mixed with transparent space at [percent].
  String _glyphAt(int percent) =>
      'color-mix(in srgb, ${_alias(glyph)} $percent%, transparent)';

  // ===========================================================================
  // Pace (Spacing)
  // ===========================================================================

  /// The spacing steps, in pixels, on a 4px rhythm.
  static const paceSteps = [
    0, 2, 4, 6, 8, 12, //
    16, 20, 24, 32, 40, //
    48, 64, 80, 96,
  ];

  /// Spacing of [px] pixels, one of [paceSteps]
  /// (CSS variable: `--naki-pace-<px>`, e.g. `--naki-pace-16` is 16px).
  ///
  /// Throws an [ArgumentError] when [px] isn't one of [paceSteps].
  Token pace(int px) {
    if (!paceSteps.contains(px)) {
      throw ArgumentError.value(px, 'px', 'Not one of Tokens.paceSteps');
    }

    return Token(value: '${px}px', name: '--naki-pace-$px');
  }

  // ===========================================================================
  // Round (Corner Radius)
  // ===========================================================================

  /// No rounding, for tables and full-width bars (default: `0`,
  /// CSS variable: `--naki-round-square`).
  Token get roundSquare => const Token(value: '0', name: '--naki-round-square');

  /// Slight rounding, for tooltips and snackbars (default: `4px`,
  /// CSS variable: `--naki-round-crisp`).
  Token get roundCrisp => const Token(value: '4px', name: '--naki-round-crisp');

  /// Rounding for fields, menus, code blocks and chips (default: `8px`,
  /// CSS variable: `--naki-round-soft`).
  Token get roundSoft => const Token(value: '8px', name: '--naki-round-soft');

  /// Rounding for cards and popovers (default: `12px`,
  /// CSS variable: `--naki-round-gentle`).
  Token get roundGentle =>
      const Token(value: '12px', name: '--naki-round-gentle');

  /// Rounding for large cards and a drawer's trailing edge (default: `16px`,
  /// CSS variable: `--naki-round-plush`).
  Token get roundPlush =>
      const Token(value: '16px', name: '--naki-round-plush');

  /// Rounding for large panels (default: `24px`,
  /// CSS variable: `--naki-round-cushion`).
  Token get roundCushion =>
      const Token(value: '24px', name: '--naki-round-cushion');

  /// Rounding for dialogs and the top of bottom sheets (default: `28px`,
  /// CSS variable: `--naki-round-pebble`).
  Token get roundPebble =>
      const Token(value: '28px', name: '--naki-round-pebble');

  /// Fully round ends, for buttons, switches, badges and the nav pill
  /// (default: `9999px`, CSS variable: `--naki-round-pill`).
  Token get roundPill =>
      const Token(value: '9999px', name: '--naki-round-pill');

  // ===========================================================================
  // Lift (Shadows)
  // ===========================================================================

  /// No shadow, for bars that change plane instead (default: `none`,
  /// CSS variable: `--naki-lift-rest`).
  Token get liftRest => const Token(value: 'none', name: '--naki-lift-rest');

  /// Default value for [liftLow].
  String get liftLowValue =>
      '0 1px 2px rgb(0 0 0 / 0.06), 0 1px 3px rgb(0 0 0 / 0.1)';

  /// Shadow for cards: a tight key layer over a soft ambient one
  /// (CSS variable: `--naki-lift-low`).
  Token get liftLow => Token(value: liftLowValue, name: '--naki-lift-low');

  /// Default value for [liftMid].
  String get liftMidValue =>
      '0 1px 2px rgb(0 0 0 / 0.08), 0 2px 6px 2px rgb(0 0 0 / 0.08)';

  /// Shadow for menus, popovers and hovered cards
  /// (CSS variable: `--naki-lift-mid`).
  Token get liftMid => Token(value: liftMidValue, name: '--naki-lift-mid');

  /// Default value for [liftHigh].
  String get liftHighValue =>
      '0 1px 3px rgb(0 0 0 / 0.1), 0 4px 8px 3px rgb(0 0 0 / 0.1)';

  /// Shadow for dialogs, sheets, drawers and snackbars
  /// (CSS variable: `--naki-lift-high`).
  Token get liftHigh => Token(value: liftHighValue, name: '--naki-lift-high');

  /// Default value for [liftPeak].
  String get liftPeakValue =>
      '0 2px 3px rgb(0 0 0 / 0.12), 0 6px 10px 4px rgb(0 0 0 / 0.12)';

  /// Shadow for items being dragged (CSS variable: `--naki-lift-peak`).
  Token get liftPeak => Token(value: liftPeakValue, name: '--naki-lift-peak');

  // ===========================================================================
  // Motion
  // ===========================================================================

  /// Easing for state changes and slides
  /// (default: `cubic-bezier(0.2, 0, 0, 1)`, CSS variable: `--naki-glide`).
  Token get glide =>
      const Token(value: 'cubic-bezier(0.2, 0, 0, 1)', name: '--naki-glide');

  /// Easing for sheets, drawers and menus coming in
  /// (default: `cubic-bezier(0.05, 0.7, 0.1, 1)`,
  /// CSS variable: `--naki-arrive`).
  Token get arrive => const Token(
    value: 'cubic-bezier(0.05, 0.7, 0.1, 1)',
    name: '--naki-arrive',
  );

  /// Easing for things leaving
  /// (default: `cubic-bezier(0.3, 0, 0.8, 0.15)`,
  /// CSS variable: `--naki-depart`).
  Token get depart => const Token(
    value: 'cubic-bezier(0.3, 0, 0.8, 0.15)',
    name: '--naki-depart',
  );

  /// Duration of a press (default: `100ms`,
  /// CSS variable: `--naki-tempo-blink`).
  Token get tempoBlink =>
      const Token(value: '100ms', name: '--naki-tempo-blink');

  /// Duration of tooltips and hover fades (default: `200ms`,
  /// CSS variable: `--naki-tempo-quick`).
  Token get tempoQuick =>
      const Token(value: '200ms', name: '--naki-tempo-quick');

  /// Duration of menus and popovers (default: `300ms`,
  /// CSS variable: `--naki-tempo-calm`).
  Token get tempoCalm => const Token(value: '300ms', name: '--naki-tempo-calm');

  /// Duration of sheets and dialogs (default: `500ms`,
  /// CSS variable: `--naki-tempo-slow`).
  Token get tempoSlow => const Token(value: '500ms', name: '--naki-tempo-slow');

  /// Default value for [touchHover].
  String get touchHoverValue => _glyphAt(8);

  /// Overlay for components that opt in to a hover state
  /// (default: [glyph] at 8%), CSS variable: `--naki-touch-hover`.
  Token get touchHover => Token(
    value: touchHoverValue,
    name: '--naki-touch-hover',
    color: const Color('var(--naki-touch-hover)'),
  );

  /// Default value for [touchPress].
  String get touchPressValue => _glyphAt(12);

  /// Overlay for components that opt in to a pressed state
  /// (default: [glyph] at 12%), CSS variable: `--naki-touch-press`.
  Token get touchPress => Token(
    value: touchPressValue,
    name: '--naki-touch-press',
    color: const Color('var(--naki-touch-press)'),
  );

  // ===========================================================================
  // Type
  // ===========================================================================

  /// Font family for text: the system interface font
  /// (CSS variable: `--naki-face-text`).
  Token get faceText => const Token(
    value:
        'system-ui, -apple-system, "Segoe UI", Roboto, "Helvetica Neue", '
        'Arial, sans-serif',
    name: '--naki-face-text',
  );

  /// Font family for code: the system monospace font
  /// (CSS variable: `--naki-face-code`).
  Token get faceCode => const Token(
    value:
        'ui-monospace, SFMono-Regular, Menlo, Consolas, "Liberation Mono", '
        'monospace',
    name: '--naki-face-code',
  );

  /// The font size steps, in pixels.
  static const fontSteps = [12, 14, 16, 18, 20, 24, 30, 36, 48];

  /// The line height steps, in pixels.
  static const lineSteps = [16, 20, 21, 24, 28, 32, 36, 44, 56];

  /// Font size of [px] pixels, one of [fontSteps]
  /// (CSS variable: `--naki-font-<px>`).
  ///
  /// Throws an [ArgumentError] when [px] isn't one of [fontSteps].
  Token font(int px) {
    if (!fontSteps.contains(px)) {
      throw ArgumentError.value(px, 'px', 'Not one of Tokens.fontSteps');
    }

    return Token(value: '${px}px', name: '--naki-font-$px');
  }

  /// Line height of [px] pixels, one of [lineSteps]
  /// (CSS variable: `--naki-line-<px>`).
  ///
  /// Throws an [ArgumentError] when [px] isn't one of [lineSteps].
  Token line(int px) {
    if (!lineSteps.contains(px)) {
      throw ArgumentError.value(px, 'px', 'Not one of Tokens.lineSteps');
    }

    return Token(value: '${px}px', name: '--naki-line-$px');
  }

  /// A type role named [name] at [size] over [height], with [weight],
  /// [tracking] and, when set, its own [face].
  NakiTypeRole _typeRole(
    String name, {
    required int size,
    required int height,
    int weight = 400,
    String tracking = '0',
    Token? face,
  }) => NakiTypeRole(
    name: name,
    size: Token(value: _alias(font(size)), name: '--naki-type-$name-size'),
    line: Token(value: _alias(line(height)), name: '--naki-type-$name-line'),
    weight: Token(value: '$weight', name: '--naki-type-$name-weight'),
    tracking: Token(value: tracking, name: '--naki-type-$name-tracking'),
    face: face == null
        ? null
        : Token(value: _alias(face), name: '--naki-type-$name-face'),
  );

  /// Hero lines (48/56, 600, −0.02em).
  NakiTypeRole get typeMarquee => _typeRole(
    'marquee',
    size: 48,
    height: 56,
    weight: 600,
    tracking: '-0.02em',
  );

  /// Page titles (30/36, 600, −0.01em).
  NakiTypeRole get typeChapter => _typeRole(
    'chapter',
    size: 30,
    height: 36,
    weight: 600,
    tracking: '-0.01em',
  );

  /// Section and dialog titles (24/32, 600, −0.01em).
  NakiTypeRole get typeSection => _typeRole(
    'section',
    size: 24,
    height: 32,
    weight: 600,
    tracking: '-0.01em',
  );

  /// Sub-sections and the app bar title (20/28, 600).
  NakiTypeRole get typeClause =>
      _typeRole('clause', size: 20, height: 28, weight: 600);

  /// Card titles and list headers (16/24, 600).
  NakiTypeRole get typeLead =>
      _typeRole('lead', size: 16, height: 24, weight: 600);

  /// Default text (14/20, 400).
  NakiTypeRole get typeProse => _typeRole('prose', size: 14, height: 20);

  /// Text fields and reading text (16/24, 400).
  NakiTypeRole get typeProseRoomy =>
      _typeRole('prose-roomy', size: 16, height: 24);

  /// Helper and error text and captions (12/16, 400).
  NakiTypeRole get typeFine => _typeRole('fine', size: 12, height: 16);

  /// Buttons, tabs and menu items (14/20, 500, +0.01em).
  NakiTypeRole get typeControl => _typeRole(
    'control',
    size: 14,
    height: 20,
    weight: 500,
    tracking: '0.01em',
  );

  /// Navigation labels and badges (12/16, 500, +0.01em).
  NakiTypeRole get typeControlFine => _typeRole(
    'control-fine',
    size: 12,
    height: 16,
    weight: 500,
    tracking: '0.01em',
  );

  /// Code (14/21, 400, [faceCode]).
  NakiTypeRole get typeScript =>
      _typeRole('script', size: 14, height: 21, face: faceCode);

  /// Every type role, in emission order.
  List<NakiTypeRole> get typeRoles => [
    typeMarquee,
    typeChapter,
    typeSection,
    typeClause,
    typeLead,
    typeProse,
    typeProseRoomy,
    typeFine,
    typeControl,
    typeControlFine,
    typeScript,
  ];

  // ===========================================================================
  // Base Color Tokens
  // ===========================================================================

  /// Default value for [green]: the [moss] role.
  String get greenValue => _alias(moss);

  /// Green accent color (default: the [moss] role,
  /// CSS variable: `--naki-green`).
  Token get green => Token(
    value: greenValue,
    name: '--naki-green',
    color: const Color('var(--naki-green)'),
  );

  /// Default value for [yellow]: the [honey] role.
  String get yellowValue => _alias(honey);

  /// Yellow accent color (default: the [honey] role,
  /// CSS variable: `--naki-yellow`).
  Token get yellow => Token(
    value: yellowValue,
    name: '--naki-yellow',
    color: const Color('var(--naki-yellow)'),
  );

  /// Default value for [red]: the [ember] role.
  String get redValue => _alias(ember);

  /// Red accent/danger color (default: the [ember] role,
  /// CSS variable: `--naki-red`).
  Token get red => Token(
    value: redValue,
    name: '--naki-red',
    color: const Color('var(--naki-red)'),
  );

  /// Default value for [primaryColor]: the [tide] role.
  String get primaryColorValue => _alias(tide);

  /// Primary color (default: the [tide] role,
  /// CSS variable: `--naki-primary-color`).
  Token get primaryColor => Token(
    value: primaryColorValue,
    name: '--naki-primary-color',
    color: const Color('var(--naki-primary-color)'),
  );

  /// Default value for [secondaryColor]: the [glyphQuiet] role.
  String get secondaryColorValue => _alias(glyphQuiet);

  /// Secondary color (default: the [glyphQuiet] role,
  /// CSS variable: `--naki-secondary-color`).
  Token get secondaryColor => Token(
    value: secondaryColorValue,
    name: '--naki-secondary-color',
    color: const Color('var(--naki-secondary-color)'),
  );

  /// Default value for [accentColor]: the [tide] role.
  String get accentColorValue => _alias(tide);

  /// Accent color (default: the [tide] role,
  /// CSS variable: `--naki-accent-color`).
  Token get accentColor => Token(
    value: accentColorValue,
    name: '--naki-accent-color',
    color: const Color('var(--naki-accent-color)'),
  );

  /// Default value for [placeholderColor]: the [glyphFaint] role.
  String get placeholderColorValue => _alias(glyphFaint);

  /// Default text placeholder color (default: the [glyphFaint] role,
  /// CSS variable: `--naki-placeholder-color`).
  Token get placeholderColor => Token(
    value: placeholderColorValue,
    name: '--naki-placeholder-color',
    color: const Color('var(--naki-placeholder-color)'),
  );

  /// Default value for [mutedColor]: the [glyphQuiet] role.
  String get mutedColorValue => _alias(glyphQuiet);

  /// Muted background/foreground color
  /// (default: the [glyphQuiet] role, CSS variable: `--naki-muted-color`).
  Token get mutedColor => Token(
    value: mutedColorValue,
    name: '--naki-muted-color',
    color: const Color('var(--naki-muted-color)'),
  );

  /// Default value for [subtitleColor]: the [glyphQuiet] role.
  String get subtitleColorValue => _alias(glyphQuiet);

  /// Subtitle or secondary text color
  /// (default: the [glyphQuiet] role, CSS variable: `--naki-subtitle-color`).
  Token get subtitleColor => Token(
    value: subtitleColorValue,
    name: '--naki-subtitle-color',
    color: const Color('var(--naki-subtitle-color)'),
  );

  /// Default value for [selectedItemColor]: the [tideWashGlyph] role.
  String get selectedItemColorValue => _alias(tideWashGlyph);

  /// Selected item color for dropdowns and list items
  /// (default: the [tideWashGlyph] role,
  /// CSS variable: `--naki-selected-item-color`).
  Token get selectedItemColor => Token(
    value: selectedItemColorValue,
    name: '--naki-selected-item-color',
    color: const Color('var(--naki-selected-item-color)'),
  );

  /// Default value for [selectedTextBgColor]: the [tideWash] role.
  String get selectedTextBgColorValue => _alias(tideWash);

  /// Selected text background color (default: the [tideWash] role,
  /// CSS variable: `--naki-selected-text-background-color`).
  Token get selectedTextBgColor => Token(
    value: selectedTextBgColorValue,
    name: '--naki-selected-text-background-color',
    color: const Color('var(--naki-selected-text-background-color)'),
  );

  /// Default value for [selectedTextColor]: the [tideWashGlyph] role.
  String get selectedTextColorValue => _alias(tideWashGlyph);

  /// Selected text color (default: the [tideWashGlyph] role,
  /// CSS variable: `--naki-selected-text-color`).
  Token get selectedTextColor => Token(
    value: selectedTextColorValue,
    name: '--naki-selected-text-color',
    color: const Color('var(--naki-selected-text-color)'),
  );

  /// Default value for [selectedItemBgColor]: the [tideWash] role.
  String get selectedItemBgColorValue => _alias(tideWash);

  /// Selected item background color for dropdowns and list items
  /// (default: the [tideWash] role, CSS variable: `--naki-selected-item-bg-color`).
  Token get selectedItemBgColor => Token(
    value: selectedItemBgColorValue,
    name: '--naki-selected-item-bg-color',
    color: const Color('var(--naki-selected-item-bg-color)'),
  );

  /// Default value for [backgroundColor]: the [ground] role.
  String get backgroundColorValue => _alias(ground);

  /// Root background color (default: the [ground] role,
  /// CSS variable: `--naki-bg-color`).
  Token get backgroundColor => Token(
    value: backgroundColorValue,
    name: '--naki-bg-color',
    color: const Color('var(--naki-bg-color)'),
  );

  /// Default value for [borderColor]: the [edge] role.
  String get borderColorValue => _alias(edge);

  /// Default border color (default: the [edge] role,
  /// CSS variable: `--naki-border-color`).
  Token get borderColor => Token(
    value: borderColorValue,
    name: '--naki-border-color',
    color: const Color('var(--naki-border-color)'),
  );

  /// Default value for [errorColor]: the [ember] role.
  String get errorColorValue => _alias(ember);

  /// Error state color (default: the [ember] role,
  /// CSS variable: `--naki-error-color`).
  Token get errorColor => Token(
    value: errorColorValue,
    name: '--naki-error-color',
    color: const Color('var(--naki-error-color)'),
  );

  /// Default value for [successColor]: the [moss] role.
  String get successColorValue => _alias(moss);

  /// Success state color (default: the [moss] role,
  /// CSS variable: `--naki-success-color`).
  Token get successColor => Token(
    value: successColorValue,
    name: '--naki-success-color',
    color: const Color('var(--naki-success-color)'),
  );

  /// Default value for [warningColor]: the [honey] role.
  String get warningColorValue => _alias(honey);

  /// Warning state color (default: the [honey] role,
  /// CSS variable: `--naki-warning-color`).
  Token get warningColor => Token(
    value: warningColorValue,
    name: '--naki-warning-color',
    color: const Color('var(--naki-warning-color)'),
  );

  /// Default value for [infoColor]: the [tide] role.
  String get infoColorValue => _alias(tide);

  /// Info state color (default: the [tide] role,
  /// CSS variable: `--naki-info-color`).
  Token get infoColor => Token(
    value: infoColorValue,
    name: '--naki-info-color',
    color: const Color('var(--naki-info-color)'),
  );

  /// Default value for [errorWeakColor]: the [emberWash] role.
  String get errorWeakColorValue => _alias(emberWash);

  /// Weak background color for error/alert callouts
  /// (default: the [emberWash] role,
  /// CSS variable: `--naki-error-weak-color`).
  Token get errorWeakColor => Token(
    value: errorWeakColorValue,
    name: '--naki-error-weak-color',
    color: const Color('var(--naki-error-weak-color)'),
  );

  /// Default value for [successWeakColor]: the [mossWash] role.
  String get successWeakColorValue => _alias(mossWash);

  /// Weak background color for success callouts
  /// (default: the [mossWash] role,
  /// CSS variable: `--naki-success-weak-color`).
  Token get successWeakColor => Token(
    value: successWeakColorValue,
    name: '--naki-success-weak-color',
    color: const Color('var(--naki-success-weak-color)'),
  );

  /// Default value for [warningWeakColor]: the [honeyWash] role.
  String get warningWeakColorValue => _alias(honeyWash);

  /// Weak background color for warning callouts
  /// (default: the [honeyWash] role,
  /// CSS variable: `--naki-warning-weak-color`).
  Token get warningWeakColor => Token(
    value: warningWeakColorValue,
    name: '--naki-warning-weak-color',
    color: const Color('var(--naki-warning-weak-color)'),
  );

  /// Default value for [infoWeakColor]: the [tideWash] role.
  String get infoWeakColorValue => _alias(tideWash);

  /// Weak background color for info callouts
  /// (default: the [tideWash] role,
  /// CSS variable: `--naki-info-weak-color`).
  Token get infoWeakColor => Token(
    value: infoWeakColorValue,
    name: '--naki-info-weak-color',
    color: const Color('var(--naki-info-weak-color)'),
  );

  /// Default value for [surfaceVariantColor]: the [shoal] role.
  String get surfaceVariantColorValue => _alias(shoal);

  /// Secondary surface background color variation
  /// (default: the [shoal] role,
  /// CSS variable: `--naki-surface-variant-color`).
  Token get surfaceVariantColor => Token(
    value: surfaceVariantColorValue,
    name: '--naki-surface-variant-color',
    color: const Color('var(--naki-surface-variant-color)'),
  );

  /// Default value for [surfaceMutedColor]: the [hollow] role.
  String get surfaceMutedColorValue => _alias(hollow);

  /// Muted background color for container surfaces
  /// (default: the [hollow] role,
  /// CSS variable: `--naki-surface-muted-color`).
  Token get surfaceMutedColor => Token(
    value: surfaceMutedColorValue,
    name: '--naki-surface-muted-color',
    color: const Color('var(--naki-surface-muted-color)'),
  );

  // ===========================================================================
  // Shadow Color Tokens
  // ===========================================================================

  /// Default value for [shadowColor].
  String get shadowColorValue => 'rgba(0, 0, 0, 0.2)';

  /// Default shadow color overlay (default: `rgba(0, 0, 0, 0.2)`,
  /// CSS variable: `--naki-shadow-color`).
  Token get shadowColor => Token(
    value: shadowColorValue,
    name: '--naki-shadow-color',
    color: const Color('var(--naki-shadow-color)'),
  );

  /// Default value for [smallShadowColor].
  String get smallShadowColorValue => 'rgba(15, 23, 42, 0.02)';

  /// Small shadow color overlay (default: `rgba(15, 23, 42, 0.02)`,
  /// CSS variable: `--naki-small-shadow-color`).
  Token get smallShadowColor => Token(
    value: smallShadowColorValue,
    name: '--naki-small-shadow-color',
    color: const Color('var(--naki-small-shadow-color)'),
  );

  /// Default value for [mediumShadowColor].
  String get mediumShadowColorValue => 'rgba(15, 23, 42, 0.08)';

  /// Medium shadow color overlay (default: `rgba(15, 23, 42, 0.08)`,
  /// CSS variable: `--naki-medium-shadow-color`).
  Token get mediumShadowColor => Token(
    value: mediumShadowColorValue,
    name: '--naki-medium-shadow-color',
    color: const Color('var(--naki-medium-shadow-color)'),
  );

  /// Default value for [largeShadowColor].
  String get largeShadowColorValue => 'rgba(15, 23, 42, 0.12)';

  /// Large shadow color overlay (default: `rgba(15, 23, 42, 0.12)`,
  /// CSS variable: `--naki-large-shadow-color`).
  Token get largeShadowColor => Token(
    value: largeShadowColorValue,
    name: '--naki-large-shadow-color',
    color: const Color('var(--naki-large-shadow-color)'),
  );

  // ===========================================================================
  // State Color Tokens
  // ===========================================================================

  /// Default value for [buttonHoverBgColor]: the [hollow] role.
  String get buttonHoverBgColorValue => _alias(hollow);

  /// Hover background color for buttons (default: the [hollow] role,
  /// CSS variable: `--naki-button-hover-bg-color`).
  Token get buttonHoverBgColor => Token(
    value: buttonHoverBgColorValue,
    name: '--naki-button-hover-bg-color',
    color: const Color('var(--naki-button-hover-bg-color)'),
  );

  /// Default value for [hoverColor]: the [glyphQuiet] role.
  String get hoverColorValue => _alias(glyphQuiet);

  /// Color for hovered components (default: the [glyphQuiet] role,
  /// CSS variable: `--naki-hover-color`).
  Token get hoverColor => Token(
    value: hoverColorValue,
    name: '--naki-hover-color',
    color: const Color('var(--naki-hover-color)'),
  );

  /// Default value for [focusBorderColor]: the [beacon] role.
  String get focusBorderColorValue => _alias(beacon);

  /// Border color for focused components (default: the [beacon] role,
  /// CSS variable: `--naki-focus-border-color`).
  Token get focusBorderColor => Token(
    value: focusBorderColorValue,
    name: '--naki-focus-border-color',
    color: const Color('var(--naki-focus-border-color)'),
  );

  /// Default value for [fieldHoverColor]: the [glyphQuiet] role.
  String get fieldHoverColorValue => _alias(glyphQuiet);

  /// Color for hovered form fields (default: the [glyphQuiet] role,
  /// CSS variable: `--naki-field-hover-color`).
  Token get fieldHoverColor => Token(
    value: fieldHoverColorValue,
    name: '--naki-field-hover-color',
    color: const Color('var(--naki-field-hover-color)'),
  );

  /// Default value for [disabledBgColor]: the [dormantPlane] role.
  String get disabledBgColorValue => _alias(dormantPlane);

  /// Container color for disabled components (default: the [dormantPlane] role,
  /// CSS variable: `--naki-disabled-bg-color`).
  Token get disabledBgColor => Token(
    value: disabledBgColorValue,
    name: '--naki-disabled-bg-color',
    color: const Color('var(--naki-disabled-bg-color)'),
  );

  /// Default value for [disabledColor]: the [dormant] role.
  String get disabledColorValue => _alias(dormant);

  /// Content color (text, icons, outlines, handles) for disabled components
  /// (default: the [dormant] role, CSS variable: `--naki-disabled-color`).
  Token get disabledColor => Token(
    value: disabledColorValue,
    name: '--naki-disabled-color',
    color: const Color('var(--naki-disabled-color)'),
  );

  /// Default value for [disabledOpacity].
  String get disabledOpacityValue => '1';

  /// Opacity for disabled components (default: `1`,
  /// CSS variable: `--naki-disabled-opacity`).
  ///
  /// Disabled components are dimmed through [disabledColor] and
  /// [disabledBgColor] rather than fading it, so this stays at `1`;
  /// lower it to also fade content that sets its own color.
  Token get disabledOpacity =>
      Token(value: disabledOpacityValue, name: '--naki-disabled-opacity');

  /// Default value for [placeholderOpacity].
  String get placeholderOpacityValue => '0.6';

  /// Opacity for input placeholder text (default: `0.6`,
  /// CSS variable: `--naki-placeholder-opacity`).
  Token get placeholderOpacity =>
      Token(value: placeholderOpacityValue, name: '--naki-placeholder-opacity');

  // ===========================================================================
  // Border Tokens
  // ===========================================================================

  /// Default border styling (default: `1px solid var(--naki-border-color)`,
  /// CSS variable: `--naki-border`).
  Token get border => Token(
    value: '1px solid var(${borderColor.name}, ${borderColor.value})',
    name: '--naki-border',
  );

  /// Input hover border styling
  /// (default: `1px solid var(--naki-field-hover-color)`,
  /// CSS variable: `--naki-field-hover-border`).
  Token get fieldHoverBorder => Token(
    value: '1px solid var(${fieldHoverColor.name}, ${fieldHoverColor.value})',
    name: '--naki-field-hover-border',
  );

  /// Input focus border styling
  /// (default: `2px solid var(--naki-focus-border-color)`,
  /// CSS variable: `--naki-focus-border`).
  Token get focusBorder => Token(
    value: '2px solid var(${focusBorderColor.name}, ${focusBorderColor.value})',
    name: '--naki-focus-border',
  );

  /// Input error border styling
  /// (default: `1px solid var(--naki-error-color)`,
  /// CSS variable: `--naki-error-border`).
  Token get errorBorder => Token(
    value: '1px solid var(${errorColor.name}, ${errorColor.value})',
    name: '--naki-error-border',
  );

  // ===========================================================================
  // Typography Tokens
  // ===========================================================================

  /// Default font family stack
  /// (default: [faceText], CSS variable: `--naki-font-family`).
  Token get fontFamily =>
      Token(value: _alias(faceText), name: '--naki-font-family');

  /// Small font size (default: `font-12`, CSS variable: `--naki-font-size-sm`).
  Token get fontSizeSm =>
      Token(value: _alias(font(12)), name: '--naki-font-size-sm');

  /// Medium font size (default: `font-14`, CSS variable: `--naki-font-size-md`).
  Token get fontSizeMd =>
      Token(value: _alias(font(14)), name: '--naki-font-size-md');

  /// Large font size (default: `font-16`, CSS variable: `--naki-font-size-lg`).
  Token get fontSizeLg =>
      Token(value: _alias(font(16)), name: '--naki-font-size-lg');

  /// Extra large font size (default: `font-18`,
  /// CSS variable: `--naki-font-size-xl`).
  Token get fontSizeXl =>
      Token(value: _alias(font(18)), name: '--naki-font-size-xl');

  /// 2X large title font size (default: `font-20`,
  /// CSS variable: `--naki-font-size-2xl`).
  Token get fontSize2xl =>
      Token(value: _alias(font(20)), name: '--naki-font-size-2xl');

  /// 3X large title font size (default: `font-24`,
  /// CSS variable: `--naki-font-size-3xl`).
  Token get fontSize3xl =>
      Token(value: _alias(font(24)), name: '--naki-font-size-3xl');

  /// 4X large title font size (default: `font-30`,
  /// CSS variable: `--naki-font-size-4xl`).
  Token get fontSize4xl =>
      Token(value: _alias(font(30)), name: '--naki-font-size-4xl');

  /// 5X large title font size (default: `font-36`,
  /// CSS variable: `--naki-font-size-5xl`).
  Token get fontSize5xl =>
      Token(value: _alias(font(36)), name: '--naki-font-size-5xl');

  /// Section header font size (default: `font-16`,
  /// CSS variable: `--naki-font-size-section-header`).
  Token get fontSizeSectionHeader =>
      Token(value: _alias(font(16)), name: '--naki-font-size-section-header');

  /// Default input text font size
  /// (default: the [typeProseRoomy] size, CSS variable: `--naki-font-size-input`).
  Token get fontSizeInput =>
      Token(value: _alias(typeProseRoomy.size), name: '--naki-font-size-input');

  /// Default validation error text font size
  /// (default: the [typeFine] size, CSS variable: `--naki-font-size-error`).
  Token get fontSizeError =>
      Token(value: _alias(typeFine.size), name: '--naki-font-size-error');

  /// Default helper/hint text font size
  /// (default: the [typeFine] size, CSS variable: `--naki-font-size-hint`).
  Token get fontSizeHint =>
      Token(value: _alias(typeFine.size), name: '--naki-font-size-hint');

  /// Default label text font size
  /// (default: `font-14`, CSS variable: `--naki-font-size-label`).
  Token get fontSizeLabel =>
      Token(value: _alias(font(14)), name: '--naki-font-size-label');

  /// Font size for dropdown option label
  /// (default: `font-14`, CSS variable: `--naki-font-size-dropdown-option`).
  Token get fontSizeDropdownOption =>
      Token(value: _alias(font(14)), name: '--naki-font-size-dropdown-option');

  // ===========================================================================
  // Font Weight Tokens
  // ===========================================================================

  /// Normal font weight (default: `400`,
  /// CSS variable: `--naki-font-weight-normal`).
  Token get fontWeightNormal =>
      const Token(value: '400', name: '--naki-font-weight-normal');

  /// Medium font weight (default: `500`,
  /// CSS variable: `--naki-font-weight-medium`).
  Token get fontWeightMedium =>
      const Token(value: '500', name: '--naki-font-weight-medium');

  /// Semi-bold font weight (default: `600`,
  /// CSS variable: `--naki-font-weight-semibold`).
  Token get fontWeightSemiBold =>
      const Token(value: '600', name: '--naki-font-weight-semibold');

  /// Bold font weight
  /// (default: `700`, CSS variable: `--naki-font-weight-bold`).
  Token get fontWeightBold =>
      const Token(value: '700', name: '--naki-font-weight-bold');

  /// Font weight for section headers (default: `600`,
  /// CSS variable: `--naki-font-weight-section-header`).
  Token get fontWeightSectionHeader =>
      const Token(value: '600', name: '--naki-font-weight-section-header');

  // ===========================================================================
  // Spinner Tokens
  // ===========================================================================

  /// Default spinner size (default: `24px`,
  /// CSS variable: `--naki-spinner-size`).
  Token get spinnerSize =>
      const Token(value: '24px', name: '--naki-spinner-size');

  /// Default spinner border width (default: `2px`,
  /// CSS variable: `--naki-spinner-border-width`).
  Token get spinnerBorderWidth =>
      const Token(value: '2px', name: '--naki-spinner-border-width');

  /// Default value for [spinnerTrackColor].
  String get spinnerTrackColorValue => 'rgba(0, 0, 0, 0.15)';

  /// Default spinner track color
  /// (default: `rgba(0, 0, 0, 0.15)`,
  /// CSS variable: `--naki-spinner-track-color`).
  Token get spinnerTrackColor => Token(
    value: spinnerTrackColorValue,
    name: '--naki-spinner-track-color',
    color: const Color('var(--naki-spinner-track-color)'),
  );

  /// Default spinner color (default: `currentcolor`,
  /// CSS variable: `--naki-spinner-color`).
  Token get spinnerColor => const Token(
    value: 'currentcolor',
    name: '--naki-spinner-color',
    color: Color('var(--naki-spinner-color)'),
  );

  /// Default ios spinner blade color
  /// (default: `#8e8e93`,
  /// CSS variable: `--naki-spinner-blade-color`).
  Token get spinnerBladeColor => const Token(
    value: '#8e8e93',
    name: '--naki-spinner-blade-color',
    color: Color('var(--naki-spinner-blade-color)'),
  );

  /// Default spinner border
  /// (default: `var(--naki-spinner-border-width)
  /// solid var(--naki-spinner-track-color)`,
  /// CSS variable: `--naki-spinner-border`).
  Token get spinnerBorder => Token(
    value:
        'var(${spinnerBorderWidth.name}, ${spinnerBorderWidth.value}) solid var(${spinnerTrackColor.name}, ${spinnerTrackColor.value})',
    name: '--naki-spinner-border',
  );

  /// Default backdrop blur of a glass spinner
  /// (default: `8px`, CSS variable: `--naki-spinner-glass-blur`).
  Token get spinnerGlassBlur =>
      const Token(value: '8px', name: '--naki-spinner-glass-blur');

  /// Default value for [glassTint].
  String get glassTintValue => '15%';

  /// How much of its background color a glass card or dialog keeps
  /// (default: `15%`, dark: `30%`, CSS variable: `--naki-glass-tint`).
  Token get glassTint =>
      Token(value: glassTintValue, name: '--naki-glass-tint');

  /// Default value for [glassRim].
  String get glassRimValue => '100%';

  /// Strength of the light rim on a glass card or dialog
  /// (default: `100%`, CSS variable: `--naki-glass-rim`).
  Token get glassRim => Token(value: glassRimValue, name: '--naki-glass-rim');

  /// Backdrop blur of a glass card or dialog
  /// (default: `16px`, CSS variable: `--naki-glass-blur`).
  Token get glassBlur => const Token(value: '16px', name: '--naki-glass-blur');

  /// Default value for [spinnerSurfaceColor]: the [hollow] role.
  String get spinnerSurfaceColorValue => _alias(hollow);

  /// Default spinner surface color
  /// (default: the [hollow] role,
  /// CSS variable: `--naki-spinner-surface-color`).
  Token get spinnerSurfaceColor => Token(
    value: spinnerSurfaceColorValue,
    name: '--naki-spinner-surface-color',
    color: const Color('var(--naki-spinner-surface-color)'),
  );

  /// Default value for [spinnerGlassRim].
  String get spinnerGlassRimValue => '100%';

  /// Strength of the light rim on a glass spinner
  /// (default: `100%`, CSS variable: `--naki-spinner-glass-rim`).
  Token get spinnerGlassRim =>
      Token(value: spinnerGlassRimValue, name: '--naki-spinner-glass-rim');

  // ===========================================================================
  // Spacing Tokens
  // ===========================================================================

  /// Extra small padding spacer (default: `pace-8`,
  /// CSS variable: `--naki-padding-xs`).
  Token get paddingXs =>
      Token(value: _alias(pace(8)), name: '--naki-padding-xs');

  /// Small padding/margin spacer (default: `pace-12`,
  /// CSS variable: `--naki-padding-sm`).
  Token get paddingSm =>
      Token(value: _alias(pace(12)), name: '--naki-padding-sm');

  /// Medium padding/margin spacer (default: `pace-20`,
  /// CSS variable: `--naki-padding-md`).
  Token get paddingMd =>
      Token(value: _alias(pace(20)), name: '--naki-padding-md');

  /// Large padding/margin spacer (default: `pace-40`,
  /// CSS variable: `--naki-padding-lg`).
  Token get paddingLg =>
      Token(value: _alias(pace(40)), name: '--naki-padding-lg');

  /// Extra small margin spacer (default: `pace-8`,
  /// CSS variable: `--naki-margin-xs`).
  Token get marginXs => Token(value: _alias(pace(8)), name: '--naki-margin-xs');

  /// Small margin spacer (default: `pace-12`,
  /// CSS variable: `--naki-margin-sm`).
  Token get marginSm =>
      Token(value: _alias(pace(12)), name: '--naki-margin-sm');

  /// Medium margin spacer (default: `pace-20`,
  /// CSS variable: `--naki-margin-md`).
  Token get marginMd =>
      Token(value: _alias(pace(20)), name: '--naki-margin-md');

  /// Large margin spacer (default: `pace-40`,
  /// CSS variable: `--naki-margin-lg`).
  Token get marginLg =>
      Token(value: _alias(pace(40)), name: '--naki-margin-lg');

  // ===========================================================================
  // Shadow Tokens
  // ===========================================================================

  /// Default value for [boxShadow].
  String get boxShadowValue => _alias(liftLow);

  /// Default elevation box shadow rule (default: [liftLow],
  /// CSS variable: `--naki-box-shadow`).
  Token get boxShadow =>
      Token(value: boxShadowValue, name: '--naki-box-shadow');

  /// Default value for [smallShadow].
  String get smallShadowValue => _alias(liftLow);

  /// Small elevation shadow rule (default: [liftLow],
  /// CSS variable: `--naki-small-shadow`).
  Token get smallShadow =>
      Token(value: smallShadowValue, name: '--naki-small-shadow');

  /// Default value for [mediumShadow].
  String get mediumShadowValue => _alias(liftMid);

  /// Medium elevation shadow rule (default: [liftMid],
  /// CSS variable: `--naki-medium-shadow`).
  Token get mediumShadow =>
      Token(value: mediumShadowValue, name: '--naki-medium-shadow');

  /// Default value for [largeShadow].
  String get largeShadowValue => _alias(liftHigh);

  /// Large elevation shadow rule (default: [liftHigh],
  /// CSS variable: `--naki-large-shadow`).
  Token get largeShadow =>
      Token(value: largeShadowValue, name: '--naki-large-shadow');

  /// A soft glow of [blur] in [color], the shadow style used
  /// before the lifts; theme data keeps it when a shadow colour is set.
  String glowShadow(String blur, Token color) =>
      '0 0 $blur var(${color.name}, ${color.value})';

  /// Default value for [cardShadow].
  String get cardShadowValue => _alias(liftLow);

  /// Elevated card box-shadow rule (default: [liftLow],
  /// CSS variable: `--naki-card-shadow`).
  Token get cardShadow =>
      Token(value: cardShadowValue, name: '--naki-card-shadow');

  /// Default value for [appbarShadow].
  String get appbarShadowValue => '0 1px 0 ${_alias(seam)}';

  /// AppBar box-shadow rule: no lift, only a [seam] hairline below
  /// (default: `0 1px 0 seam`,
  /// CSS variable: `--naki-appbar-shadow`).
  Token get appbarShadow =>
      Token(value: appbarShadowValue, name: '--naki-appbar-shadow');

  /// Default value for [bottomNavbarShadow].
  String get bottomNavbarShadowValue => '0 -1px 0 ${_alias(seam)}';

  /// Fixed bottom navigation bar box-shadow rule: no lift, only a [seam]
  /// hairline above (default: `0 -1px 0 seam`,
  /// CSS variable: `--naki-bottom-navbar-shadow`).
  Token get bottomNavbarShadow => Token(
    value: bottomNavbarShadowValue,
    name: '--naki-bottom-navbar-shadow',
  );

  /// Default value for [bottomNavbarFloatingShadow].
  String get bottomNavbarFloatingShadowValue =>
      '0px 8px 24px rgba(0, 0, 0, 0.12), 0 1px 3px rgba(0, 0, 0, 0.08)';

  /// Floating bottom navigation bar box-shadow rule
  /// (CSS variable: `--naki-bottom-navbar-floating-shadow`).
  Token get bottomNavbarFloatingShadow => Token(
    value: bottomNavbarFloatingShadowValue,
    name: '--naki-bottom-navbar-floating-shadow',
  );

  /// Default value for [glassShadow].
  String get glassShadowValue =>
      '0 8px 28px rgba(0, 0, 0, 0.14), 0 1px 3px rgba(0, 0, 0, 0.08)';

  /// Glassmorphism surface box-shadow rule
  /// (CSS variable: `--naki-glass-shadow`).
  Token get glassShadow =>
      Token(value: glassShadowValue, name: '--naki-glass-shadow');

  /// Default value for [cardGlassHoverShadow].
  String get cardGlassHoverShadowValue =>
      '0 12px 36px rgba(0, 0, 0, 0.18), 0 2px 6px rgba(0, 0, 0, 0.1)';

  /// Hover box-shadow rule for glass cards
  /// (CSS variable: `--naki-card-glass-hover-shadow`).
  Token get cardGlassHoverShadow => Token(
    value: cardGlassHoverShadowValue,
    name: '--naki-card-glass-hover-shadow',
  );

  // ===========================================================================
  // Border Radius Tokens
  // ===========================================================================

  /// Extra small border radius (default: [roundCrisp], 4px,
  /// CSS variable: `--naki-radius-xs`).
  Token get radiusXs =>
      Token(value: _alias(roundCrisp), name: '--naki-radius-xs');

  /// Small border radius (default: [roundSoft], 8px,
  /// CSS variable: `--naki-radius-sm`).
  Token get radiusSm =>
      Token(value: _alias(roundSoft), name: '--naki-radius-sm');

  /// Medium border radius (default: [roundGentle], 12px,
  /// CSS variable: `--naki-radius-md`).
  Token get radiusMd =>
      Token(value: _alias(roundGentle), name: '--naki-radius-md');

  /// Large border radius (default: [roundCushion], 24px,
  /// CSS variable: `--naki-radius-lg`).
  Token get radiusLg =>
      Token(value: _alias(roundCushion), name: '--naki-radius-lg');

  /// Pill / circular border radius (default: [roundPill],
  /// CSS variable: `--naki-radius-full`).
  Token get radiusFull =>
      Token(value: _alias(roundPill), name: '--naki-radius-full');

  // ===========================================================================
  // Component Tokens
  // ===========================================================================

  /// Text maximum lines (default: `1`,
  /// CSS variable: `--naki-text-max-lines`).
  Token get textMaxLines =>
      const Token(value: '1', name: '--naki-text-max-lines');

  /// Default form field / input element height
  /// (default: `45px`, CSS variable: `--naki-input-height`).
  Token get inputHeight =>
      const Token(value: '45px', name: '--naki-input-height');

  /// Default dropdown trigger container height
  /// (default: `45px`, CSS variable: `--naki-dropdown-height`).
  Token get dropdownHeight =>
      const Token(value: '45px', name: '--naki-dropdown-height');

  /// Default dropdown trigger container width
  /// (default: `100%`, CSS variable: `--naki-dropdown-width`).
  Token get dropdownWidth =>
      const Token(value: '100%', name: '--naki-dropdown-width');

  /// Default height for dropdown menu
  /// (default: `200px`, CSS variable: `--naki-dropdown-menu-height`).
  Token get dropdownMenuHeight =>
      const Token(value: '200px', name: '--naki-dropdown-menu-height');

  /// Default value for [dropdownMenuBgColor]: the [float] role.
  String get dropdownMenuBgColorValue => _alias(float);

  /// Background color for dropdown menu
  /// (default: the [float] role, CSS variable: `--naki-dropdown-menu-bg-color`).
  Token get dropdownMenuBgColor => Token(
    value: dropdownMenuBgColorValue,
    name: '--naki-dropdown-menu-bg-color',
    color: const Color('var(--naki-dropdown-menu-bg-color)'),
  );

  /// Font size of dropdown menu options
  /// (default: `14px`, CSS variable: `--naki-dropdown-option-font-size`).
  Token get dropdownOptionFontSize =>
      const Token(value: '14px', name: '--naki-dropdown-option-font-size');

  /// Padding for dropdown options
  /// (default: `pace-12`, CSS variable: `--naki-dropdown-option-padding`).
  Token get dropdownOptionPadding =>
      Token(value: _alias(pace(12)), name: '--naki-dropdown-option-padding');

  /// Default value for [inputTextColor]: the [glyph] role.
  String get inputTextColorValue => _alias(glyph);

  /// Text color inside input fields
  /// (default: the [glyph] role, CSS variable: `--naki-input-text-color`).
  Token get inputTextColor => Token(
    value: inputTextColorValue,
    name: '--naki-input-text-color',
    color: const Color('var(--naki-input-text-color)'),
  );

  /// Default value for [labelColor]: the [glyphQuiet] role.
  String get labelColorValue => _alias(glyphQuiet);

  /// Form field label color
  /// (default: the [glyphQuiet] role, CSS variable: `--naki-label-color`).
  Token get labelColor => Token(
    value: labelColorValue,
    name: '--naki-label-color',
    color: const Color('var(--naki-label-color)'),
  );

  /// Default value for [baseTextColor]: the [glyph] role.
  String get baseTextColorValue => _alias(glyph);

  /// Base text color
  /// (default: the [glyph] role, CSS variable: `--naki-base-text-color`).
  Token get baseTextColor => Token(
    value: baseTextColorValue,
    name: '--naki-base-text-color',
    color: const Color('var(--naki-base-text-color)'),
  );

  /// Default value for [buttonBackgroundColor]: the [tide] role.
  String get buttonBackgroundColorValue => _alias(tide);

  /// Button background color
  /// (default: the [tide] role, CSS variable: `--naki-button-bg-color`).
  Token get buttonBackgroundColor => Token(
    value: buttonBackgroundColorValue,
    name: '--naki-button-bg-color',
    color: const Color('var(--naki-button-bg-color)'),
  );

  /// Default value for [buttonForegroundColor]: the [tideGlyph] role.
  String get buttonForegroundColorValue => _alias(tideGlyph);

  /// Button foreground color (default: the [tideGlyph] role,
  /// CSS variable: `--naki-button-foreground-color`).
  Token get buttonForegroundColor => Token(
    value: buttonForegroundColorValue,
    name: '--naki-button-foreground-color',
    color: const Color('var(--naki-button-foreground-color)'),
  );

  // ///////////////////////////////////////////////////////////////////////////
  // BUTTON TOKENS
  // ///////////////////////////////////////////////////////////////////////////

  /// Button height
  /// (default: `auto`, CSS variable: `--naki-button-height`).
  Token get buttonHeight =>
      const Token(value: 'auto', name: '--naki-button-height');

  /// Button width
  /// (default: `auto`, CSS variable: `--naki-button-width`).
  Token get buttonWidth =>
      const Token(value: 'auto', name: '--naki-button-width');

  /// Default value for [fieldBackgroundColor]: the [pane] role.
  String get fieldBackgroundColorValue => _alias(pane);

  /// Form field background color
  /// (default: the [pane] role, CSS variable: `--naki-field-bg-color`).
  Token get fieldBackgroundColor => Token(
    value: fieldBackgroundColorValue,
    name: '--naki-field-bg-color',
    color: const Color('var(--naki-field-bg-color)'),
  );

  /// Default value for [sliderThumbColor]: the [tide] role.
  String get sliderThumbColorValue => _alias(tide);

  /// Slider thumb color
  /// (default: the [tide] role,
  /// CSS variable: `--naki-slider-thumb-color`).
  Token get sliderThumbColor => Token(
    value: sliderThumbColorValue,
    name: '--naki-slider-thumb-color',
    color: const Color('var(--naki-slider-thumb-color)'),
  );

  /// Default value for [sliderTrackColor]: the [glyphQuiet] role.
  String get sliderTrackColorValue => _alias(glyphQuiet);

  /// Slider track color
  /// (default: the [glyphQuiet] role,
  /// CSS variable: `--naki-slider-track-color`).
  Token get sliderTrackColor => Token(
    value: sliderTrackColorValue,
    name: '--naki-slider-track-color',
    color: const Color('var(--naki-slider-track-color)'),
  );

  /// Slider thumb size (default: `20px`,
  /// CSS variable: `--naki-slider-thumb-size`).
  Token get sliderThumbSize =>
      const Token(value: '20px', name: '--naki-slider-thumb-size');

  /// Default value for [switchThumbColor]: the [tide] role.
  String get switchThumbColorValue => _alias(tide);

  /// Switch thumb color (default: the [tide] role,
  /// CSS variable: `--naki-switch-thumb-color`).
  Token get switchThumbColor => Token(
    value: switchThumbColorValue,
    name: '--naki-switch-thumb-color',
    color: const Color('var(--naki-switch-thumb-color)'),
  );

  /// Radio button radius
  /// (default: `24px`, CSS variable: `--naki-radio-btn-radius`).
  Token get radioBtnRadius =>
      const Token(value: '24px', name: '--naki-radio-btn-radius');

  /// Default value for [radioBtnColor]: the [tide] role.
  String get radioBtnColorValue => _alias(tide);

  /// Radio button color (default: the [tide] role,
  /// CSS variable: `--naki-radio-btn-color`).
  Token get radioBtnColor => Token(
    value: radioBtnColorValue,
    name: '--naki-radio-btn-color',
    color: const Color('var(--naki-radio-btn-color)'),
  );

  /// Default value for [appbarBgColor]: the [hollow] role.
  String get appbarBgColorValue => _alias(hollow);

  /// Appbar background color (default: the [hollow] role,
  /// CSS variable: `--naki-appbar-bg-color`).
  Token get appbarBgColor => Token(
    value: appbarBgColorValue,
    name: '--naki-appbar-bg-color',
    color: const Color('var(--naki-appbar-bg-color)'),
  );

  /// Default appbar height
  /// (default: `64px`, CSS variable: `--naki-appbar-height`).
  Token get appbarHeight =>
      const Token(value: '64px', name: '--naki-appbar-height');

  /// Backdrop blur of a blurred appbar
  /// (default: `10px`, CSS variable: `--naki-appbar-glass-blur`).
  Token get appbarGlassBlur =>
      const Token(value: '10px', name: '--naki-appbar-glass-blur');

  /// Default value for [bottomNavbarBgColor]: the [hollow] role.
  String get bottomNavbarBgColorValue => _alias(hollow);

  /// Bottom navbar background color (default: the [hollow] role,
  /// CSS variable: `--naki-bottom-navbar-bg-color`).
  Token get bottomNavbarBgColor => Token(
    value: bottomNavbarBgColorValue,
    name: '--naki-bottom-navbar-bg-color',
    color: const Color('var(--naki-bottom-navbar-bg-color)'),
  );

  /// Default bottom navbar height
  /// (default: `64px`, CSS variable: `--naki-bottom-navbar-height`).
  Token get bottomNavbarHeight =>
      const Token(value: '64px', name: '--naki-bottom-navbar-height');

  /// Default value for [bottomNavbarGlassTint]
  String get bottomNavbarGlassTintValue => '15%';

  /// How much of the bottom navbar background color a frosted glass bar keeps
  /// (default: `15%`, CSS variable: `--naki-bottom-navbar-glass-tint`).
  Token get bottomNavbarGlassTint => Token(
    value: bottomNavbarGlassTintValue,
    name: '--naki-bottom-navbar-glass-tint',
  );

  /// Default value for [bottomNavbarGlassRim]
  String get bottomNavbarGlassRimValue => '100%';

  /// Strength of the light rim on a frosted glass bar and its droplet
  /// (default: `100%`, CSS variable: `--naki-bottom-navbar-glass-rim`).
  Token get bottomNavbarGlassRim => Token(
    value: bottomNavbarGlassRimValue,
    name: '--naki-bottom-navbar-glass-rim',
  );

  /// Default value for [bottomNavbarGlassDroplet]
  String get bottomNavbarGlassDropletValue => '0%';

  /// How strongly a frosted/liquid glass droplet darkens and tints the content
  /// behind it, which keeps the selected label readable
  /// (default: `0%`, CSS variable: `--naki-bottom-navbar-glass-droplet`).
  Token get bottomNavbarGlassDroplet => Token(
    value: bottomNavbarGlassDropletValue,
    name: '--naki-bottom-navbar-glass-droplet',
  );

  /// Default value for bottomNavbarGlassRefraction, in percent.
  ///
  /// This has no CSS variable because an SVG filter cannot read one: `100` is
  /// the default displacement, and `0` leaves the bar frosted.
  double get bottomNavbarGlassRefractionValue => 100;

  /// Backdrop blur of a frosted/liquid glass bottom navbar
  /// (default: `5px`, CSS variable: `--naki-bottom-navbar-glass-blur`).
  Token get bottomNavbarGlassBlur =>
      const Token(value: '5px', name: '--naki-bottom-navbar-glass-blur');

  /// Height of the viewport area covered by the bottom navigation bar,
  /// including a floating bar's bottom gap
  /// (CSS variable: `--naki-bottom-navbar-offset`).
  Token get bottomNavbarOffset =>
      const Token(value: '64px', name: '--naki-bottom-navbar-offset');

  /// Default appbar offset
  /// (default: `0px`, CSS variable: `--naki-appbar-offset`).
  Token get appbarOffset =>
      const Token(value: '0px', name: '--naki-appbar-offset');

  /// Height of the `Scaffold` body covered by a floating bottom navigation
  /// bar; `0px` when the bar is laid out below the body
  /// (CSS variable: `--naki-bottom-navbar-inset`).
  Token get bottomNavbarInset =>
      const Token(value: '0px', name: '--naki-bottom-navbar-inset');

  // ===========================================================================
  // CodeBlock Tokens
  // ===========================================================================

  /// Default value for [codeBlockBgColor].
  String get codeBlockBgColorValue => _alias(hollow);

  /// CodeBlock background color (default: the [hollow] role,
  /// CSS variable: `--naki-codeblock-bg-color`).
  Token get codeBlockBgColor =>
      Token(value: codeBlockBgColorValue, name: '--naki-codeblock-bg-color');

  /// Default value for [codeBlockBorderRadius].
  String get codeBlockBorderRadiusValue => _alias(roundSoft);

  /// CodeBlock border radius (default: [roundSoft],
  /// CSS variable: `--naki-codeblock-border-radius`).
  Token get codeBlockBorderRadius => Token(
    value: codeBlockBorderRadiusValue,
    name: '--naki-codeblock-border-radius',
  );

  /// Default value for [codeBlockTabGroupBackgroundColor].
  String get codeBlockTabGroupBgColorValue => _alias(shoal);

  /// CodeBlock tab group background color (default: the [shoal] role,
  /// CSS variable: `--naki-codeblock-tab-group-bg-color`).
  Token get codeBlockTabGroupBackgroundColor => Token(
    value: codeBlockTabGroupBgColorValue,
    name: '--naki-codeblock-tab-group-bg-color',
  );

  /// Default value for [codeBlockTabGroupTopRadius].
  String get codeBlockTabGroupTopRadiusValue => _alias(roundSoft);

  /// CodeBlock tab group top-left and top-right border radius
  /// (default: [roundSoft],
  /// CSS variable: `--naki-codeblock-tab-group-top-radius`).
  Token get codeBlockTabGroupTopRadius => Token(
    value: codeBlockTabGroupTopRadiusValue,
    name: '--naki-codeblock-tab-group-top-radius',
  );

  /// Default value for [codeBlockSelectedTabBackgroundColor].
  String get codeBlockSelectedTabBgColorValue => _alias(tide);

  /// CodeBlock selected tab background color (default: the [tide] role,
  /// CSS variable: `--naki-codeblock-selected-tab-bg-color`).
  Token get codeBlockSelectedTabBackgroundColor => Token(
    value: codeBlockSelectedTabBgColorValue,
    name: '--naki-codeblock-selected-tab-bg-color',
  );

  /// Default value for [codeBlockSelectedTabForegroundColor].
  String get codeBlockSelectedTabFgColorValue => _alias(tideGlyph);

  /// CodeBlock selected tab text color (default: the [tideGlyph] role,
  /// CSS variable: `--naki-codeblock-selected-tab-fg-color`).
  Token get codeBlockSelectedTabForegroundColor => Token(
    value: codeBlockSelectedTabFgColorValue,
    name: '--naki-codeblock-selected-tab-fg-color',
  );

  /// Default value for [codeBlockHighlightedLineBackgroundColor].
  String get codeBlockHighlightedLineBgColorValue =>
      'color-mix(in srgb, ${_alias(tide)} 12%, transparent)';

  /// CodeBlock highlighted line background color
  /// (default: the [tide] role at 12%,
  /// CSS variable: `--naki-codeblock-highlighted-line-bg-color`).
  Token get codeBlockHighlightedLineBackgroundColor => Token(
    value: codeBlockHighlightedLineBgColorValue,
    name: '--naki-codeblock-highlighted-line-bg-color',
  );

  /// Default value for [codeBlockHighlightedLineBorderColor]: the [tide] role.
  String get codeBlockHighlightedLineBorderColorValue => _alias(tide);

  /// CodeBlock highlighted line left border color (default: the [tide] role,
  /// CSS variable: `--naki-codeblock-highlighted-line-border-color`).
  Token get codeBlockHighlightedLineBorderColor => Token(
    value: codeBlockHighlightedLineBorderColorValue,
    name: '--naki-codeblock-highlighted-line-border-color',
  );

  // ===========================================================================
  // Scrolling Component Tokens
  // ===========================================================================

  /// Carousel item extent (default: `280px`,
  /// CSS variable: `--naki-carousel-item-extent`).
  Token get carouselItemExtent =>
      const Token(value: '280px', name: '--naki-carousel-item-extent');

  /// Carousel gap (default: `0px`, CSS variable: `--naki-carousel-gap`).
  Token get carouselGap =>
      const Token(value: '0px', name: '--naki-carousel-gap');

  /// Default value for [tableHeaderBg].
  String get tableHeaderBgValue => 'transparent';

  /// Table header background color (default: `transparent`,
  /// CSS variable: `--naki-table-header-bg`).
  Token get tableHeaderBg => Token(
    value: tableHeaderBgValue,
    name: '--naki-table-header-bg',
    color: const Color('var(--naki-table-header-bg)'),
  );

  /// Default value for [tableHeaderBorderColor]: the [edge] role.
  String get tableHeaderBorderColorValue => _alias(edge);

  /// Table header border color (default: the [edge] role,
  /// CSS variable: `--naki-table-header-border-color`).
  Token get tableHeaderBorderColor => Token(
    value: tableHeaderBorderColorValue,
    name: '--naki-table-header-border-color',
    color: const Color('var(--naki-table-header-border-color)'),
  );

  /// Default value for [tableRowHoverBg].
  String get tableRowHoverBgValue => 'transparent';

  /// Table row hover background color (default: `transparent`,
  /// CSS variable: `--naki-table-row-hover-bg`).
  Token get tableRowHoverBg => Token(
    value: tableRowHoverBgValue,
    name: '--naki-table-row-hover-bg',
    color: const Color('var(--naki-table-row-hover-bg)'),
  );

  /// Grid gap (default: `16px`, CSS variable: `--naki-grid-gap`).
  Token get gridGap => const Token(value: '16px', name: '--naki-grid-gap');

  // ===========================================================================
  // Overlay Component Tokens
  // ===========================================================================

  /// Default value for [snackbarBgColor]: the [flip] role.
  String get snackbarBgColorValue => _alias(flip);

  /// Snackbar background color
  /// (default: the [flip] role, CSS variable: `--naki-snackbar-bg`).
  Token get snackbarBgColor => Token(
    value: snackbarBgColorValue,
    name: '--naki-snackbar-bg',
    color: const Color('var(--naki-snackbar-bg)'),
  );

  /// Default value for [snackbarForegroundColor]: the [glyphFlip] role.
  String get snackbarForegroundColorValue => _alias(glyphFlip);

  /// Snackbar foreground color (default: the [glyphFlip] role,
  /// CSS variable: `--naki-snackbar-foreground-color`).
  Token get snackbarForegroundColor => Token(
    value: snackbarForegroundColorValue,
    name: '--naki-snackbar-foreground-color',
    color: const Color('var(--naki-snackbar-foreground-color)'),
  );

  /// Snackbar border radius
  /// (default: [roundCrisp], CSS variable: `--naki-snackbar-border-radius`).
  Token get snackbarBorderRadius =>
      Token(value: _alias(roundCrisp), name: '--naki-snackbar-border-radius');

  /// Snackbar padding: compact, so a one-line snackbar is 36px tall
  /// (default: `pace-8 pace-12`, CSS variable: `--naki-snackbar-padding`).
  Token get snackbarPadding => Token(
    value: '${_alias(pace(8))} ${_alias(pace(12))}',
    name: '--naki-snackbar-padding',
  );

  /// Snackbar vertical offset
  /// (default: `10px`, CSS variable: `--naki-snackbar-offset-y`).
  Token get snackbarOffset =>
      const Token(value: '10px', name: '--naki-snackbar-offset-y');

  /// Default value for [bannerBgColor]: the [hollow] role.
  String get bannerBgColorValue => _alias(hollow);

  /// Banner background color
  /// (default: the [hollow] role, CSS variable: `--naki-banner-bg`).
  Token get bannerBgColor => Token(
    value: bannerBgColorValue,
    name: '--naki-banner-bg',
    color: const Color('var(--naki-banner-bg)'),
  );

  /// Default value for [bannerForegroundColor]: the [glyph] role.
  String get bannerForegroundColorValue => _alias(glyph);

  /// Banner foreground color (default: the [glyph] role,
  /// CSS variable: `--naki-banner-foreground-color`).
  Token get bannerForegroundColor => Token(
    value: bannerForegroundColorValue,
    name: '--naki-banner-foreground-color',
    color: const Color('var(--naki-banner-foreground-color)'),
  );

  /// Banner border radius
  /// (default: `12px`, CSS variable: `--naki-banner-border-radius`).
  Token get bannerBorderRadius =>
      const Token(value: '12px', name: '--naki-banner-border-radius');

  /// Banner padding
  /// (default: `10px`, CSS variable: `--naki-banner-padding`).
  Token get bannerPadding =>
      const Token(value: '10px', name: '--naki-banner-padding');

  /// Default value for [bannerBorderColor]: the [seam] role.
  String get bannerBorderColorValue => _alias(seam);

  /// Banner border color (default: the [seam] role,
  /// CSS variable: `--naki-banner-border-color`).
  Token get bannerBorderColor => Token(
    value: bannerBorderColorValue,
    name: '--naki-banner-border-color',
    color: const Color('var(--naki-banner-border-color)'),
  );

  /// Default value for [tooltipBgColor]: the [flip] role.
  String get tooltipBgColorValue => _alias(flip);

  /// Tooltip background color (default: the [flip] role,
  /// CSS variable: `--naki-tooltip-bg`).
  Token get tooltipBgColor => Token(
    value: tooltipBgColorValue,
    name: '--naki-tooltip-bg',
    color: const Color('var(--naki-tooltip-bg)'),
  );

  /// Default value for [tooltipTextColor]: the [glyphFlip] role.
  String get tooltipTextColorValue => _alias(glyphFlip);

  /// Tooltip text color (default: the [glyphFlip] role,
  /// CSS variable: `--naki-tooltip-color`).
  Token get tooltipTextColor => Token(
    value: tooltipTextColorValue,
    name: '--naki-tooltip-color',
    color: const Color('var(--naki-tooltip-color)'),
  );

  /// Tooltip border radius (default: [roundCrisp],
  /// CSS variable: `--naki-tooltip-border-radius`).
  Token get tooltipBorderRadius =>
      Token(value: _alias(roundCrisp), name: '--naki-tooltip-border-radius');

  /// Tooltip padding
  /// (default: `pace-4 pace-8`, CSS variable: `--naki-tooltip-padding`).
  Token get tooltipPadding => Token(
    value: '${_alias(pace(4))} ${_alias(pace(8))}',
    name: '--naki-tooltip-padding',
  );

  /// Tooltip font size
  /// (default: the [typeFine] size, CSS variable: `--naki-tooltip-font-size`).
  Token get tooltipFontSize =>
      Token(value: _alias(typeFine.size), name: '--naki-tooltip-font-size');

  /// Default value for [popoverBgColor]: the [float] role.
  String get popoverBgColorValue => _alias(float);

  /// Popover background color
  /// (default: the [float] role, CSS variable: `--naki-popover-bg`).
  Token get popoverBgColor => Token(
    value: popoverBgColorValue,
    name: '--naki-popover-bg',
    color: const Color('var(--naki-popover-bg)'),
  );

  /// Default value for [popoverTextColor]: the [glyph] role.
  String get popoverTextColorValue => _alias(glyph);

  /// Popover text color
  /// (default: the [glyph] role, CSS variable: `--naki-popover-color`).
  Token get popoverTextColor => Token(
    value: popoverTextColorValue,
    name: '--naki-popover-color',
    color: const Color('var(--naki-popover-color)'),
  );

  /// Default value for [popoverBorderColor]: the [seam] role, which keeps an
  /// edge where the lift barely shows, as on dark planes.
  String get popoverBorderColorValue => _alias(seam);

  /// Popover border color (default: the [seam] role,
  /// CSS variable: `--naki-popover-border-color`).
  Token get popoverBorderColor => Token(
    value: popoverBorderColorValue,
    name: '--naki-popover-border-color',
    color: const Color('var(--naki-popover-border-color)'),
  );

  /// Popover border radius
  /// (default: [roundGentle], CSS variable: `--naki-popover-border-radius`).
  Token get popoverBorderRadius =>
      Token(value: _alias(roundGentle), name: '--naki-popover-border-radius');

  /// Popover padding
  /// (default: `pace-12`, CSS variable: `--naki-popover-padding`).
  Token get popoverPadding =>
      Token(value: _alias(pace(12)), name: '--naki-popover-padding');

  /// Default value for [popoverShadow].
  String get popoverShadowValue => _alias(liftMid);

  /// Popover box shadow (default: [liftMid],
  /// CSS variable: `--naki-popover-shadow`).
  Token get popoverShadow =>
      Token(value: popoverShadowValue, name: '--naki-popover-shadow');

  /// Default value for [dialogBgColor]: the [float] role.
  String get dialogBgColorValue => _alias(float);

  /// Dialog background color
  /// (default: the [float] role, CSS variable: `--naki-dialog-bg`).
  Token get dialogBgColor => Token(
    value: dialogBgColorValue,
    name: '--naki-dialog-bg',
    color: const Color('var(--naki-dialog-bg)'),
  );

  /// Dialog border radius
  /// (default: [roundPebble], CSS variable: `--naki-dialog-border-radius`).
  Token get dialogBorderRadius =>
      Token(value: _alias(roundPebble), name: '--naki-dialog-border-radius');

  /// Dialog padding (default: `24px`,
  /// CSS variable: `--naki-dialog-padding`).
  Token get dialogPadding =>
      const Token(value: '24px', name: '--naki-dialog-padding');

  /// Default value for [dialogBarrierBg]: the [veil] role.
  String get dialogBarrierBgValue => _alias(veil);

  /// Dialog barrier backdrop color
  /// (default: the [veil] role,
  /// CSS variable: `--naki-dialog-barrier-bg`).
  Token get dialogBarrierBg => Token(
    value: dialogBarrierBgValue,
    name: '--naki-dialog-barrier-bg',
    color: const Color('var(--naki-dialog-barrier-bg)'),
  );

  /// Default value for [drawerBgColor]: the [float] role.
  String get drawerBgColorValue => _alias(float);

  /// Drawer background color
  /// (default: the [float] role, CSS variable: `--naki-drawer-bg`).
  Token get drawerBgColor => Token(
    value: drawerBgColorValue,
    name: '--naki-drawer-bg',
    color: const Color('var(--naki-drawer-bg)'),
  );

  /// Drawer width: 360px, leaving 56px of the screen uncovered on narrow
  /// screens (CSS variable: `--naki-drawer-width`).
  Token get drawerWidth => const Token(
    value: 'min(360px, calc(100dvw - 56px))',
    name: '--naki-drawer-width',
  );

  /// Default value for [drawerBarrierBg]: the [veil] role.
  String get drawerBarrierBgValue => _alias(veil);

  /// Drawer barrier backdrop color
  /// (default: the [veil] role,
  /// CSS variable: `--naki-drawer-barrier-bg`).
  Token get drawerBarrierBg => Token(
    value: drawerBarrierBgValue,
    name: '--naki-drawer-barrier-bg',
    color: const Color('var(--naki-drawer-barrier-bg)'),
  );

  /// Default value for [bottomSheetBgColor]: the [float] role.
  String get bottomSheetBgColorValue => _alias(float);

  /// BottomSheet background color
  /// (default: the [float] role, CSS variable: `--naki-bottom-sheet-bg`).
  Token get bottomSheetBgColor => Token(
    value: bottomSheetBgColorValue,
    name: '--naki-bottom-sheet-bg',
    color: const Color('var(--naki-bottom-sheet-bg)'),
  );

  /// BottomSheet maximum height once expanded; the sheet first opens at
  /// no more than half the screen (default: `calc(100% - 72px)`, the
  /// full height less Material 3's top margin, CSS variable:
  /// `--naki-bottom-sheet-max-height`).
  Token get bottomSheetMaxHeight => const Token(
    value: 'calc(100% - 72px)',
    name: '--naki-bottom-sheet-max-height',
  );

  /// BottomSheet border radius
  /// (default: [roundPebble] on the top corners,
  /// CSS variable: `--naki-bottom-sheet-border-radius`).
  Token get bottomSheetBorderRadius => Token(
    value: '${_alias(roundPebble)} ${_alias(roundPebble)} 0 0',
    name: '--naki-bottom-sheet-border-radius',
  );

  /// Default value for [bottomSheetBarrierBg]: the [veil] role.
  String get bottomSheetBarrierBgValue => _alias(veil);

  /// BottomSheet barrier backdrop color
  /// (default: the [veil] role,
  /// CSS variable: `--naki-bottom-sheet-barrier-bg`).
  Token get bottomSheetBarrierBg => Token(
    value: bottomSheetBarrierBgValue,
    name: '--naki-bottom-sheet-barrier-bg',
    color: const Color('var(--naki-bottom-sheet-barrier-bg)'),
  );

  /// Default value for [bottomSheetHandleColor].
  String get bottomSheetHandleColorValue =>
      'color-mix(in srgb, ${_alias(glyphQuiet)} 40%, transparent)';

  /// BottomSheet drag handle color
  /// (default: the [glyphQuiet] role at 40%,
  /// CSS variable: `--naki-bottom-sheet-handle-color`).
  Token get bottomSheetHandleColor => Token(
    value: bottomSheetHandleColorValue,
    name: '--naki-bottom-sheet-handle-color',
    color: const Color('var(--naki-bottom-sheet-handle-color)'),
  );

  /// Overlay barrier backdrop blur
  /// (default: `5px`, CSS variable: `--naki-barrier-blur`).
  Token get barrierBlur =>
      const Token(value: '5px', name: '--naki-barrier-blur');

  /// Calendar day cell width and height
  /// (default: `42px`, CSS variable: `--naki-calendar-cell-size`).
  Token get calendarCellSize =>
      const Token(value: '42px', name: '--naki-calendar-cell-size');

  /// Calendar day number font size
  /// (default: `14px`, CSS variable: `--naki-calendar-date-font-size`).
  Token get calendarDateFontSize =>
      const Token(value: '14px', name: '--naki-calendar-date-font-size');

  /// Calendar weekday header font size
  /// (default: `13px`, CSS variable: `--naki-calendar-weekday-font-size`).
  Token get calendarWeekdayFontSize =>
      const Token(value: '13px', name: '--naki-calendar-weekday-font-size');

  /// Calendar spacing around weekday headers
  /// (default: `5px`, CSS variable: `--naki-calendar-weekday-gap`).
  Token get calendarWeekdayGap =>
      const Token(value: '5px', name: '--naki-calendar-weekday-gap');

  /// Calendar month / year title font size
  /// (default: `15px`, CSS variable: `--naki-calendar-title-font-size`).
  Token get calendarTitleFontSize =>
      const Token(value: '15px', name: '--naki-calendar-title-font-size');

  /// Calendar time stepper width
  /// (default: `100px`, CSS variable: `--naki-calendar-stepper-width`).
  Token get calendarStepperWidth =>
      const Token(value: '100px', name: '--naki-calendar-stepper-width');

  /// Calendar time stepper input height
  /// (default: `50px`, CSS variable: `--naki-calendar-stepper-height`).
  Token get calendarStepperHeight =>
      const Token(value: '50px', name: '--naki-calendar-stepper-height');

  /// Calendar time stepper font size
  /// (default: `18px`, CSS variable: `--naki-calendar-stepper-font-size`).
  Token get calendarStepperFontSize =>
      const Token(value: '18px', name: '--naki-calendar-stepper-font-size');

  /// Calendar picker top offset, set at runtime when the picker flips above its trigger
  /// (default: `85%`, CSS variable: `--naki-calendar-top`).
  Token get calendarTop =>
      const Token(value: '85%', name: '--naki-calendar-top');

  /// Calendar picker bottom offset, set at runtime when the picker flips above its trigger
  /// (default: `auto`, CSS variable: `--naki-calendar-bottom`).
  Token get calendarBottom =>
      const Token(value: 'auto', name: '--naki-calendar-bottom');

  /// Calendar picker gap from its trigger (negative when placed above)
  /// (default: `10px`, CSS variable: `--naki-calendar-gap`).
  Token get calendarGap =>
      const Token(value: '10px', name: '--naki-calendar-gap');

  /// Calendar picker horizontal shift, set at runtime to keep it inside the viewport
  /// (default: `0px`, CSS variable: `--naki-calendar-shift-x`).
  Token get calendarShiftX =>
      const Token(value: '0px', name: '--naki-calendar-shift-x');

  /// Calendar picker maximum height, capped at runtime to the available space
  /// (default: `calc(100dvh - 16px)`, CSS variable: `--naki-calendar-max-height`).
  Token get calendarMaxHeight => const Token(
    value: 'calc(100dvh - 16px)',
    name: '--naki-calendar-max-height',
  );

  /// ListView item height for vertical lists with `itemExtent`
  /// (default: `auto`, CSS variable: `--naki-listview-item-extent-h`).
  Token get listViewItemExtentHeight =>
      const Token(value: 'auto', name: '--naki-listview-item-extent-h');

  /// ListView item width for horizontal lists with `itemExtent`
  /// (default: `auto`, CSS variable: `--naki-listview-item-extent-w`).
  Token get listViewItemExtentWidth =>
      const Token(value: 'auto', name: '--naki-listview-item-extent-w');

  /// Small-screen cap for [calendarCellSize]: day cell size:
  /// (viewport - screen margins - modal padding) / 7 days minus cell padding
  /// (cap: `max(28px, calc((100dvw - 26px) / 7 - 6px))`,
  /// CSS variable: `--naki-calendar-compact-cell-size`)
  Token get calendarCompactCellSize => const Token(
    value: 'max(28px, calc((100dvw - 26px) / 7 - 6px))',
    name: '--naki-calendar-compact-cell-size',
  );

  /// Small-screen cap for [calendarDateFontSize]: day number font size
  /// (cap: `13px`, CSS variable: `--naki-calendar-compact-date-font-size`).
  Token get calendarCompactDateFontSize => const Token(
    value: '13px',
    name: '--naki-calendar-compact-date-font-size',
  );

  /// Small-screen cap for [calendarWeekdayFontSize]: weekday header font size
  /// (cap: `12px`, CSS variable: `--naki-calendar-compact-weekday-font-size`).
  Token get calendarCompactWeekdayFontSize => const Token(
    value: '12px',
    name: '--naki-calendar-compact-weekday-font-size',
  );

  /// Small-screen cap for [calendarWeekdayGap]: weekday header spacing
  /// (cap: `2px`, CSS variable: `--naki-calendar-compact-weekday-gap`).
  Token get calendarCompactWeekdayGap =>
      const Token(value: '2px', name: '--naki-calendar-compact-weekday-gap');

  /// Small-screen cap for [calendarTitleFontSize]: title font size
  /// (cap: `15px`, CSS variable: `--naki-calendar-compact-title-font-size`).
  Token get calendarCompactTitleFontSize => const Token(
    value: '15px',
    name: '--naki-calendar-compact-title-font-size',
  );

  /// Small-screen cap for [calendarStepperHeight]: time stepper input height
  /// (cap: `40px`, CSS variable: `--naki-calendar-compact-stepper-height`).
  Token get calendarCompactStepperHeight => const Token(
    value: '40px',
    name: '--naki-calendar-compact-stepper-height',
  );

  /// Small-screen cap for [calendarStepperFontSize]: time stepper font size
  /// (cap: `15px`, CSS variable: `--naki-calendar-compact-stepper-font-size`).
  Token get calendarCompactStepperFontSize => const Token(
    value: '15px',
    name: '--naki-calendar-compact-stepper-font-size',
  );

  /// Marker variable on the first default style rule
  /// (CSS variable: `--naki-default-styles`).
  Token get defaultStylesMarker =>
      const Token(value: '""', name: '--naki-default-styles');

  /// Returns a map of all CSS variable names to their values.
  Map<String, String> get variables => {
    // Color scheme
    'color-scheme': colorScheme,

    // Colour families
    ...palette.variables,

    // Colour roles
    ground.name: ground.value,
    pane.name: pane.value,
    float.name: float.value,
    hollow.name: hollow.value,
    shoal.name: shoal.value,
    flip.name: flip.value,
    glyph.name: glyph.value,
    glyphQuiet.name: glyphQuiet.value,
    glyphFaint.name: glyphFaint.value,
    glyphFlip.name: glyphFlip.value,
    edge.name: edge.value,
    seam.name: seam.value,
    tide.name: tide.value,
    tideGlyph.name: tideGlyph.value,
    tideWash.name: tideWash.value,
    tideWashGlyph.name: tideWashGlyph.value,
    ember.name: ember.value,
    emberGlyph.name: emberGlyph.value,
    emberWash.name: emberWash.value,
    emberWashGlyph.name: emberWashGlyph.value,
    moss.name: moss.value,
    mossGlyph.name: mossGlyph.value,
    mossWash.name: mossWash.value,
    mossWashGlyph.name: mossWashGlyph.value,
    honey.name: honey.value,
    honeyGlyph.name: honeyGlyph.value,
    honeyWash.name: honeyWash.value,
    honeyWashGlyph.name: honeyWashGlyph.value,
    beacon.name: beacon.value,
    veil.name: veil.value,
    dormant.name: dormant.value,
    dormantPlane.name: dormantPlane.value,

    // Pace
    for (final px in paceSteps) pace(px).name: pace(px).value,

    // Round
    roundSquare.name: roundSquare.value,
    roundCrisp.name: roundCrisp.value,
    roundSoft.name: roundSoft.value,
    roundGentle.name: roundGentle.value,
    roundPlush.name: roundPlush.value,
    roundCushion.name: roundCushion.value,
    roundPebble.name: roundPebble.value,
    roundPill.name: roundPill.value,

    // Lift
    liftRest.name: liftRest.value,
    liftLow.name: liftLow.value,
    liftMid.name: liftMid.value,
    liftHigh.name: liftHigh.value,
    liftPeak.name: liftPeak.value,

    // Motion
    glide.name: glide.value,
    arrive.name: arrive.value,
    depart.name: depart.value,
    tempoBlink.name: tempoBlink.value,
    tempoQuick.name: tempoQuick.value,
    tempoCalm.name: tempoCalm.value,
    tempoSlow.name: tempoSlow.value,
    touchHover.name: touchHover.value,
    touchPress.name: touchPress.value,

    // Type
    faceText.name: faceText.value,
    faceCode.name: faceCode.value,
    for (final px in fontSteps) font(px).name: font(px).value,
    for (final px in lineSteps) line(px).name: line(px).value,
    for (final role in typeRoles) ...role.variables,

    // Brand color tokens
    primaryColor.name: primaryColor.value,
    secondaryColor.name: secondaryColor.value,
    accentColor.name: accentColor.value,

    // Primary color tokens
    green.name: green.value,
    yellow.name: yellow.value,
    red.name: red.value,

    // Text color tokens
    placeholderColor.name: placeholderColor.value,
    mutedColor.name: mutedColor.value,
    subtitleColor.name: subtitleColor.value,

    // Selected color tokens
    selectedItemColor.name: selectedItemColor.value,
    selectedTextBgColor.name: selectedTextBgColor.value,
    selectedTextColor.name: selectedTextColor.value,
    selectedItemBgColor.name: selectedItemBgColor.value,

    // Background color tokens
    backgroundColor.name: backgroundColor.value,

    // Error color tokens
    errorColor.name: errorColor.value,
    errorWeakColor.name: errorWeakColor.value,

    // Success color tokens
    successColor.name: successColor.value,
    successWeakColor.name: successWeakColor.value,

    // Warning color tokens
    warningColor.name: warningColor.value,
    warningWeakColor.name: warningWeakColor.value,

    // Info color tokens
    infoColor.name: infoColor.value,
    infoWeakColor.name: infoWeakColor.value,

    // Surface tokens
    surfaceVariantColor.name: surfaceVariantColor.value,
    surfaceMutedColor.name: surfaceMutedColor.value,

    // Shadow tokens
    shadowColor.name: shadowColor.value,
    smallShadowColor.name: smallShadowColor.value,
    mediumShadowColor.name: mediumShadowColor.value,
    largeShadowColor.name: largeShadowColor.value,

    // State color tokens
    buttonHoverBgColor.name: buttonHoverBgColor.value,
    hoverColor.name: hoverColor.value,
    focusBorderColor.name: focusBorderColor.value,
    fieldHoverColor.name: fieldHoverColor.value,
    disabledBgColor.name: disabledBgColor.value,
    disabledColor.name: disabledColor.value,
    disabledOpacity.name: disabledOpacity.value,
    placeholderOpacity.name: placeholderOpacity.value,

    // Border tokens
    border.name: border.value,
    borderColor.name: borderColor.value,
    fieldHoverBorder.name: fieldHoverBorder.value,
    focusBorder.name: focusBorder.value,
    errorBorder.name: errorBorder.value,

    // FontFamily tokens
    fontFamily.name: fontFamily.value,

    // FontSize tokens
    fontSizeSm.name: fontSizeSm.value,
    fontSizeMd.name: fontSizeMd.value,
    fontSizeLg.name: fontSizeLg.value,
    fontSizeXl.name: fontSizeXl.value,
    fontSize2xl.name: fontSize2xl.value,
    fontSize3xl.name: fontSize3xl.value,
    fontSize4xl.name: fontSize4xl.value,
    fontSize5xl.name: fontSize5xl.value,
    fontSizeSectionHeader.name: fontSizeSectionHeader.value,
    fontSizeInput.name: fontSizeInput.value,
    fontSizeError.name: fontSizeError.value,
    fontSizeHint.name: fontSizeHint.value,
    fontSizeLabel.name: fontSizeLabel.value,
    fontSizeDropdownOption.name: fontSizeDropdownOption.value,

    // FontWeight tokens
    fontWeightNormal.name: fontWeightNormal.value,
    fontWeightMedium.name: fontWeightMedium.value,
    fontWeightSemiBold.name: fontWeightSemiBold.value,
    fontWeightBold.name: fontWeightBold.value,
    fontWeightSectionHeader.name: fontWeightSectionHeader.value,

    // Spinner tokens
    spinnerSize.name: spinnerSize.value,
    spinnerBorderWidth.name: spinnerBorderWidth.value,
    spinnerTrackColor.name: spinnerTrackColor.value,
    spinnerColor.name: spinnerColor.value,
    spinnerSurfaceColor.name: spinnerSurfaceColor.value,
    spinnerGlassRim.name: spinnerGlassRim.value,
    spinnerGlassBlur.name: spinnerGlassBlur.value,
    spinnerBladeColor.name: spinnerBladeColor.value,

    // Spacing tokens
    paddingXs.name: paddingXs.value,
    paddingSm.name: paddingSm.value,
    paddingMd.name: paddingMd.value,
    paddingLg.name: paddingLg.value,
    marginXs.name: marginXs.value,
    marginSm.name: marginSm.value,
    marginMd.name: marginMd.value,
    marginLg.name: marginLg.value,

    // Shadow tokens
    boxShadow.name: boxShadow.value,
    smallShadow.name: smallShadow.value,
    mediumShadow.name: mediumShadow.value,
    largeShadow.name: largeShadow.value,
    cardShadow.name: cardShadow.value,
    appbarShadow.name: appbarShadow.value,
    bottomNavbarShadow.name: bottomNavbarShadow.value,
    bottomNavbarFloatingShadow.name: bottomNavbarFloatingShadow.value,
    glassShadow.name: glassShadow.value,
    cardGlassHoverShadow.name: cardGlassHoverShadow.value,

    // Radius tokens
    radiusXs.name: radiusXs.value,
    radiusSm.name: radiusSm.value,
    radiusMd.name: radiusMd.value,
    radiusLg.name: radiusLg.value,
    radiusFull.name: radiusFull.value,

    // Input tokens
    inputHeight.name: inputHeight.value,
    inputTextColor.name: inputTextColor.value,

    // Dropdown tokens
    dropdownHeight.name: dropdownHeight.value,
    dropdownWidth.name: dropdownWidth.value,
    dropdownMenuHeight.name: dropdownMenuHeight.value,
    dropdownMenuBgColor.name: dropdownMenuBgColor.value,
    dropdownOptionFontSize.name: dropdownOptionFontSize.value,
    dropdownOptionPadding.name: dropdownOptionPadding.value,

    // Text tokens
    textMaxLines.name: textMaxLines.value,
    labelColor.name: labelColor.value,
    baseTextColor.name: baseTextColor.value,

    // Button tokens
    buttonBackgroundColor.name: buttonBackgroundColor.value,
    buttonForegroundColor.name: buttonForegroundColor.value,
    buttonHeight.name: buttonHeight.value,
    buttonWidth.name: buttonWidth.value,

    // Field tokens
    fieldBackgroundColor.name: fieldBackgroundColor.value,

    // Slider tokens
    sliderThumbColor.name: sliderThumbColor.value,
    sliderTrackColor.name: sliderTrackColor.value,
    sliderThumbSize.name: sliderThumbSize.value,

    // Switch tokens
    switchThumbColor.name: switchThumbColor.value,
    radioBtnRadius.name: radioBtnRadius.value,
    radioBtnColor.name: radioBtnColor.value,

    // Appbar tokens
    appbarBgColor.name: appbarBgColor.value,
    appbarHeight.name: appbarHeight.value,
    appbarGlassBlur.name: appbarGlassBlur.value,

    // Bottom navbar tokens
    bottomNavbarBgColor.name: bottomNavbarBgColor.value,
    bottomNavbarHeight.name: bottomNavbarHeight.value,
    bottomNavbarGlassTint.name: bottomNavbarGlassTint.value,
    bottomNavbarGlassRim.name: bottomNavbarGlassRim.value,
    bottomNavbarGlassDroplet.name: bottomNavbarGlassDroplet.value,
    bottomNavbarGlassBlur.name: bottomNavbarGlassBlur.value,
    glassTint.name: glassTint.value,
    glassRim.name: glassRim.value,
    glassBlur.name: glassBlur.value,

    // Carousel tokens
    carouselItemExtent.name: carouselItemExtent.value,
    carouselGap.name: carouselGap.value,

    // Table tokens
    tableHeaderBg.name: tableHeaderBg.value,
    tableRowHoverBg.name: tableRowHoverBg.value,
    tableHeaderBorderColor.name: tableHeaderBorderColor.value,

    // Grid tokens
    gridGap.name: gridGap.value,

    // Snackbar tokens
    snackbarBgColor.name: snackbarBgColor.value,
    snackbarForegroundColor.name: snackbarForegroundColor.value,
    snackbarBorderRadius.name: snackbarBorderRadius.value,
    snackbarPadding.name: snackbarPadding.value,
    snackbarOffset.name: snackbarOffset.value,

    // Banner tokens
    bannerBgColor.name: bannerBgColor.value,
    bannerForegroundColor.name: bannerForegroundColor.value,
    bannerBorderRadius.name: bannerBorderRadius.value,
    bannerPadding.name: bannerPadding.value,
    bannerBorderColor.name: bannerBorderColor.value,

    // Tooltip tokens
    tooltipBgColor.name: tooltipBgColor.value,
    tooltipTextColor.name: tooltipTextColor.value,
    tooltipBorderRadius.name: tooltipBorderRadius.value,
    tooltipPadding.name: tooltipPadding.value,
    tooltipFontSize.name: tooltipFontSize.value,

    // Popover tokens
    popoverBgColor.name: popoverBgColor.value,
    popoverTextColor.name: popoverTextColor.value,
    popoverBorderColor.name: popoverBorderColor.value,
    popoverBorderRadius.name: popoverBorderRadius.value,
    popoverPadding.name: popoverPadding.value,
    popoverShadow.name: popoverShadow.value,

    // Dialog tokens
    dialogBgColor.name: dialogBgColor.value,
    dialogBorderRadius.name: dialogBorderRadius.value,
    dialogPadding.name: dialogPadding.value,
    dialogBarrierBg.name: dialogBarrierBg.value,

    // Drawer tokens
    drawerBgColor.name: drawerBgColor.value,
    drawerWidth.name: drawerWidth.value,
    drawerBarrierBg.name: drawerBarrierBg.value,

    // BottomSheet tokens
    bottomSheetBgColor.name: bottomSheetBgColor.value,
    bottomSheetMaxHeight.name: bottomSheetMaxHeight.value,
    bottomSheetBorderRadius.name: bottomSheetBorderRadius.value,
    bottomSheetBarrierBg.name: bottomSheetBarrierBg.value,
    bottomSheetHandleColor.name: bottomSheetHandleColor.value,
    barrierBlur.name: barrierBlur.value,

    // ListView tokens
    listViewItemExtentHeight.name: listViewItemExtentHeight.value,
    listViewItemExtentWidth.name: listViewItemExtentWidth.value,

    // Calendar tokens
    calendarCellSize.name: calendarCellSize.value,
    calendarDateFontSize.name: calendarDateFontSize.value,
    calendarWeekdayFontSize.name: calendarWeekdayFontSize.value,
    calendarWeekdayGap.name: calendarWeekdayGap.value,
    calendarTitleFontSize.name: calendarTitleFontSize.value,
    calendarStepperWidth.name: calendarStepperWidth.value,
    calendarStepperHeight.name: calendarStepperHeight.value,
    calendarStepperFontSize.name: calendarStepperFontSize.value,
    calendarCompactCellSize.name: calendarCompactCellSize.value,
    calendarCompactDateFontSize.name: calendarCompactDateFontSize.value,
    calendarCompactWeekdayFontSize.name: calendarCompactWeekdayFontSize.value,
    calendarCompactWeekdayGap.name: calendarCompactWeekdayGap.value,
    calendarCompactTitleFontSize.name: calendarCompactTitleFontSize.value,
    calendarCompactStepperHeight.name: calendarCompactStepperHeight.value,
    calendarCompactStepperFontSize.name: calendarCompactStepperFontSize.value,
    calendarTop.name: calendarTop.value,
    calendarBottom.name: calendarBottom.value,
    calendarGap.name: calendarGap.value,
    calendarShiftX.name: calendarShiftX.value,
    calendarMaxHeight.name: calendarMaxHeight.value,

    // CodeBlock tokens
    codeBlockBgColor.name: codeBlockBgColor.value,
    codeBlockBorderRadius.name: codeBlockBorderRadius.value,
    codeBlockTabGroupBackgroundColor.name:
        codeBlockTabGroupBackgroundColor.value,
    codeBlockTabGroupTopRadius.name: codeBlockTabGroupTopRadius.value,
    codeBlockSelectedTabBackgroundColor.name:
        codeBlockSelectedTabBackgroundColor.value,
    codeBlockSelectedTabForegroundColor.name:
        codeBlockSelectedTabForegroundColor.value,
    codeBlockHighlightedLineBackgroundColor.name:
        codeBlockHighlightedLineBackgroundColor.value,
    codeBlockHighlightedLineBorderColor.name:
        codeBlockHighlightedLineBorderColor.value,

    // Custom styles
    ...?customVariables,
  };
}
