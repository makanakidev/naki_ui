import 'dart:math' show min;

import 'package:jaspr/dom.dart' show Color;
import 'package:material_color_utilities/material_color_utilities.dart'
    show Hct, TonalPalette;

import 'tokens.dart' show Token;

/// One colour family of a [NakiPalette]: a single hue at a ladder of
/// lightness steps.
///
/// A step's number is its lightness, from `0` (black) to `100` (white), so
/// steps with the same number are equally light in every family. Any `40` on
/// white reads about as strongly as any other `40`.
class NakiColorFamily {
  /// The family's name, used in its CSS custom properties, e.g. `--naki-<name>`.
  final String name;

  /// Hex colours by lightness step, such as `{10: '#ff0000', 20: '#00ff00'}`.
  final Map<int, String> steps;

  /// Creates a family named [name] with the colours in [steps].
  const NakiColorFamily({required this.name, required this.steps});

  /// Creates a family named [name] from [seed], keeping the seed's hue.
  ///
  /// [chroma] sets how colourful the family is; it defaults to the seed's
  /// own colourfulness, capped at [maxChroma].
  ///
  /// [seed] must be a hex colour, such as `#3182ce`.
  factory NakiColorFamily.fromSeed(
    String name,
    Color seed, {
    double? chroma,
    double maxChroma = 60,
    Iterable<int> lightness = NakiPalette.chromaticSteps,
  }) {
    final hct = Hct.fromInt(_argb(seed));
    final palette = TonalPalette.of(
      hct.hue,
      chroma ?? min(hct.chroma, maxChroma),
    );

    return NakiColorFamily(
      name: name,
      steps: {
        for (final step in lightness) step: _hex(palette.get(step)),
      },
    );
  }

  /// The CSS variable of [step] (e.g. `--naki-tide-40`).
  String variable(int step) => '--naki-$name-$step';

  /// The token of [step], whose value is the step's hex colour.
  ///
  /// Throws an [ArgumentError] when the family has no such step.
  Token operator [](int step) {
    final value = steps[step];
    if (value == null) {
      throw ArgumentError.value(step, 'step', 'Not a step of $name');
    }

    return Token(
      value: value,
      name: variable(step),
      color: Color('var(${variable(step)})'),
    );
  }

  /// `var(--naki-<name>-<step>, <hex>)`, for use in another token's value.
  String reference(int step) => 'var(${variable(step)}, ${this[step].value})';

  /// The CSS variables of every step.
  Map<String, String> get variables => {
    for (final MapEntry(key: step, value: hex) in steps.entries)
      variable(step): hex,
  };

  @override
  bool operator ==(Object other) =>
      other is NakiColorFamily &&
      other.name == name &&
      other.steps.length == steps.length &&
      steps.entries.every((entry) => other.steps[entry.key] == entry.value);

  @override
  int get hashCode =>
      Object.hash(name, Object.hashAllUnordered(steps.entries.map(_entry)));

  static int _entry(MapEntry<int, String> entry) =>
      Object.hash(entry.key, entry.value);

  /// Parses a `#rgb` or `#rrggbb` [color] into an opaque ARGB integer.
  static int _argb(Color color) {
    var hex = color.value.trim().replaceFirst('#', '');
    if (hex.length == 3) hex = hex.split('').map((c) => '$c$c').join();

    final rgb = hex.length == 6 ? int.tryParse(hex, radix: 16) : null;
    if (rgb == null) {
      throw ArgumentError.value(
        color.value,
        'seed',
        'A palette seed must be a #rgb or #rrggbb colour',
      );
    }

    return 0xFF000000 | rgb;
  }

  static String _hex(int argb) =>
      '#${(argb & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';
}

/// The five colour families every Naki colour role is drawn from.
///
/// - **tide**: the brand colour.
/// - **mist**: neutrals for planes, glyphs and edges, at tide's hue.
/// - **ember**: danger.
/// - **moss**: success.
/// - **honey**: warning.
///
/// [NakiPalette.standard] holds precomputed defaults; [NakiPalette.seeded]
/// builds the families from your own colours.
class NakiPalette {
  /// The brand family.
  final NakiColorFamily tide;

  /// The neutral family.
  final NakiColorFamily mist;

  /// The danger family.
  final NakiColorFamily ember;

  /// The success family.
  final NakiColorFamily moss;

  /// The warning family.
  final NakiColorFamily honey;

  /// Creates a palette from five families.
  const NakiPalette({
    required this.tide,
    required this.mist,
    required this.ember,
    required this.moss,
    required this.honey,
  });

  /// The lightness steps of tide, ember, moss and honey.
  static const chromaticSteps = [95, 90, 80, 70, 60, 50, 40, 30, 20, 10];

  /// The lightness steps of mist, finer at both ends where planes live.
  static const neutralSteps = [
    100, 98, 96, 92, 90, 80, 70, 60, 50, //
    40, 30, 20, 17, 12, 10, 6, 4, 0,
  ];

  /// How colourful mist is: just enough to carry tide's hue.
  static const neutralChroma = 6.0;

  /// The default tide seed.
  static const tideSeed = Color('#3182ce');

  /// The default ember seed.
  static const emberSeed = Color('#dc2626');

  /// The default moss seed.
  static const mossSeed = Color('#16a34a');

  /// The default honey seed.
  static const honeySeed = Color('#d97706');

  /// The default palette, precomputed from [tideSeed], [emberSeed],
  /// [mossSeed] and [honeySeed].
  static const standard = NakiPalette(
    tide: NakiColorFamily(name: 'tide', steps: _tide),
    mist: NakiColorFamily(name: 'mist', steps: _mist),
    ember: NakiColorFamily(name: 'ember', steps: _ember),
    moss: NakiColorFamily(name: 'moss', steps: _moss),
    honey: NakiColorFamily(name: 'honey', steps: _honey),
  );

  static final _cache = <(String, String, String, String), NakiPalette>{};

  /// Builds a palette from seed colours, using the defaults for the ones
  /// left out.
  ///
  /// [tide] sets the brand family at its own hue and colourfulness.
  /// Seeds must be `#rgb` or `#rrggbb` colours. Results are cached
  /// per set of seeds, so a theme built on every request costs
  /// nothing after the first.
  factory NakiPalette.seeded({
    Color? tide,
    Color? ember,
    Color? moss,
    Color? honey,
  }) {
    if (tide == null && ember == null && moss == null && honey == null) {
      return standard;
    }

    final seeds = (
      (tide ?? tideSeed).value.toLowerCase(),
      (ember ?? emberSeed).value.toLowerCase(),
      (moss ?? mossSeed).value.toLowerCase(),
      (honey ?? honeySeed).value.toLowerCase(),
    );

    return _cache[seeds] ??= NakiPalette(
      tide: tide == null
          ? standard.tide
          : NakiColorFamily.fromSeed('tide', tide, maxChroma: 120),
      mist: tide == null
          ? standard.mist
          : NakiColorFamily.fromSeed(
              'mist',
              tide,
              chroma: neutralChroma,
              lightness: neutralSteps,
            ),
      ember: ember == null
          ? standard.ember
          : NakiColorFamily.fromSeed('ember', ember),
      moss: moss == null
          ? standard.moss
          : NakiColorFamily.fromSeed('moss', moss),
      honey: honey == null
          ? standard.honey
          : NakiColorFamily.fromSeed('honey', honey),
    );
  }

  /// The five families, in order.
  List<NakiColorFamily> get families => [tide, mist, ember, moss, honey];

  /// The CSS variables of every step of every family.
  Map<String, String> get variables => {
    for (final family in families) ...family.variables,
  };

  @override
  bool operator ==(Object other) =>
      other is NakiPalette &&
      other.tide == tide &&
      other.mist == mist &&
      other.ember == ember &&
      other.moss == moss &&
      other.honey == honey;

  @override
  int get hashCode => Object.hash(tide, mist, ember, moss, honey);

  static const _tide = {
    95: '#EAF1FF',
    90: '#D2E4FF',
    80: '#9FCAFF',
    70: '#66AFFE',
    60: '#4894E2',
    50: '#257AC6',
    40: '#0061A5',
    30: '#00497E',
    20: '#003259',
    10: '#001D37',
  };

  static const _mist = {
    100: '#FFFFFF',
    98: '#F8F9FF',
    96: '#F2F3FA',
    92: '#E6E8EE',
    90: '#E1E2E8',
    80: '#C5C6CC',
    70: '#A9ABB1',
    60: '#8E9196',
    50: '#75777D',
    40: '#5C5E64',
    30: '#44474C',
    20: '#2E3135',
    17: '#272A2F',
    12: '#1D2024',
    10: '#191C20',
    6: '#111418',
    4: '#0B0E13',
    0: '#000000',
  };

  static const _ember = {
    95: '#FFEDEA',
    90: '#FFDAD6',
    80: '#FFB4AB',
    70: '#FF897E',
    60: '#E9685D',
    50: '#C85046',
    40: '#A73830',
    30: '#87201C',
    20: '#660508',
    10: '#410002',
  };

  static const _moss = {
    95: '#C5FFC8',
    90: '#89FA9C',
    80: '#6DDD83',
    70: '#50C16A',
    60: '#31A552',
    50: '#008A3B',
    40: '#006E2D',
    30: '#005320',
    20: '#003914',
    10: '#002109',
  };

  static const _honey = {
    95: '#FFEDE3',
    90: '#FFDCC3',
    80: '#FFB77D',
    70: '#FA9129',
    60: '#D97707',
    50: '#B56100',
    40: '#904D00',
    30: '#6E3900',
    20: '#4D2600',
    10: '#2F1500',
  };
}
