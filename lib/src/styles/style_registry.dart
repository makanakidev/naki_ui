part of 'rules.dart';

const _cssBlockInset = kDebugMode || kGenerateMode ? '  ' : '';
const _cssPropSpace = kDebugMode || kGenerateMode ? '\n' : ' ';

/// A @container rule registering a CSS container query.
class ContainerStyleRule implements StyleRule {
  /// Optional container name, e.g `naki-banner`, matching the
  /// `container-name` of the container to query. Without it, the query
  /// matches the nearest container of a fitting type.
  final String? name;

  /// Query function, e.g `scroll-state` or `anchored`. Empty for a size
  /// query, whose [query] is a plain condition in brackets.
  final String type;

  /// Query expression without its brackets, e.g `width >= 100px` or
  /// `scrollable: inline-start`.
  final String query;

  /// Rules that apply while the query matches.
  final List<StyleRule> styles;

  const ContainerStyleRule({
    this.name,
    this.type = '',
    required this.query,
    required this.styles,
  });

  /// The rule's prelude, e.g `@container naki-banner (width >= 560px)` or
  /// `@container scroll-state(scrollable: inline-start)`.
  ///
  /// The name is followed by a space, since a name touching `(` would read
  /// as a function.
  String get prelude =>
      '@container ${name.isNullOrEmpty ? '' : '$name '}$type($query)';

  @override
  String toCss([String indent = '']) {
    return '$indent$prelude {$_cssPropSpace'
        '${styles.map((r) => r.toCss('$indent$_cssBlockInset') + _cssPropSpace).join()}'
        '$indent}';
  }
}

/// An `@property` rule registering a CSS custom property.
///
/// Registering with [inherits] `false` keeps a variable set on one
/// element from flowing into descendants that read the same variable.
class PropertyStyleRule implements StyleRule {
  /// Custom property name, e.g `--naki-opacity`.
  final String name;

  /// Accepted value syntax, e.g `*`, `<length>` or `<color>`.
  final String syntax;

  /// Whether descendants inherit the value.
  final bool inherits;

  /// Value used when the property is not set (required unless [syntax] is `*`).
  final String? initialValue;

  const PropertyStyleRule({
    required this.name,
    this.syntax = '*',
    this.inherits = false,
    this.initialValue,
  });

  @override
  String toCss([String indent = '']) {
    final inner = '$indent$_cssBlockInset';
    return '$indent@property $name {$_cssPropSpace'
        "${inner}syntax: '$syntax';$_cssPropSpace"
        '${inner}inherits: $inherits;$_cssPropSpace'
        '${initialValue.isNotNullAndEmpty ? '${inner}initial-value: $initialValue;$_cssPropSpace' : ''}'
        '$indent}';
  }
}

/// A `@starting-style` block: the styles a [selector] match starts from when
/// it is first drawn, such as from `display: none`, so its transitions run as
/// it appears. Jaspr has no such rule, and this one can't be nested in a
/// `css()` rule: give it the full selector.
///
/// Inside the block, rules cascade as usual, so the selector must be at least
/// as specific as the one it starts.
class StartingStyleRule implements StyleRule {
  /// Creates a `@starting-style` block giving [selector] its [styles].
  const StartingStyleRule(this.selector, this.styles);

  /// The elements that start from [styles].
  final String selector;

  /// The styles they start from.
  final Map<String, String> styles;

  @override
  String toCss([String indent = '']) =>
      '$indent@starting-style {\n'
      '${css(selector).styles(raw: styles).toCss('$indent  ')}\n'
      '$indent}';
}

/// A component utility for rendering a list of [StyleRule] objects
/// into a `<style>` element.
class StyleRules extends StatelessComponent {
  /// The style rules to render.
  final List<StyleRule> rules;

  /// An optional id for the style element.
  final String? id;

  /// Optional attributes to set on the style element.
  final Map<String, String>? attributes;

  /// Creates a new instance of [StyleRules].
  const StyleRules(this.rules, {super.key, this.id, this.attributes});

  @override
  Component build(BuildContext context) {
    return .element(
      tag: 'style',
      id: id,
      attributes: attributes,
      children: [RawText(rules.render())],
    );
  }
}

/// Central registry to ensure style rules are emitted exactly once per
/// stylesheet.
///
/// Jaspr evaluates every `@css` getter synchronously each time it builds a
/// stylesheet; in the default inline-styles mode that happens on *every*
/// server request. Deduplication is therefore scoped to a single synchronous
/// pass and reset in a microtask, so later requests receive the full set of
/// rules again instead of an empty list.
final class NakiStyleRegistry {
  final Set<String> _registeredKeys = {};
  final Set<String> _generatedCss = {};
  bool _resetScheduled = false;

  /// Cache of rendered css per rule instance (rules are static finals).
  static final Expando<String> _cssCache = Expando('naki-css');

  /// Global static registry used for compile-time `@css` getters.
  static final NakiStyleRegistry global = NakiStyleRegistry();

  /// Static helper for `@css` getters
  static List<StyleRule> once(String key, List<StyleRule> rules) =>
      global.register(key, rules);

  /// Static helper to dedupe rules.
  static List<StyleRule> dedupe(List<StyleRule> rules) => global._dedupe(rules);

  /// Registers [rules] once per [key] within the current stylesheet pass.
  List<StyleRule> register(String key, List<StyleRule> rules) {
    _scheduleReset();
    if (_registeredKeys.contains(key)) return const [];
    _registeredKeys.add(key);
    return _dedupe(rules);
  }

  /// Deduplicate css rules and return unique rules
  List<StyleRule> _dedupe(List<StyleRule> rules) {
    _scheduleReset();
    final uniqueRules = <StyleRule>[];

    for (final rule in rules) {
      final css = _cssCache[rule] ??= rule.toCss();
      if (_generatedCss.contains(css)) continue;
      _generatedCss.add(css);
      uniqueRules.add(rule);
    }

    return uniqueRules;
  }

  /// Resets the registry once the current synchronous pass completes.
  void _scheduleReset() {
    if (_resetScheduled) return;
    _resetScheduled = true;
    scheduleMicrotask(clear);
  }

  /// Clears the registry.
  void clear() {
    _registeredKeys.clear();
    _generatedCss.clear();
    _resetScheduled = false;
  }
}
