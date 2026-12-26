part of 'index.dart';

/// Wraps [styles] in the query for a breakpoint's bounds,
/// in pixels: a media query on the viewport, or with [measureParent]
/// a container query on the nearest breakpoint area.
StyleRule _breakPointQuery(
  bool measureParent, {
  required List<StyleRule> styles,
  double? minWidth,
  double? maxWidth,
  double? minHeight,
  double? maxHeight,
}) {
  if (measureParent) {
    return ContainerStyleRule(
      name: Rules.breakpointAreaName,
      query: [
        if (minWidth != null) 'width >= ${minWidth.toPx}',
        if (maxWidth != null) 'width <= ${maxWidth.toPx}',
        if (minHeight != null) 'height >= ${minHeight.toPx}',
        if (maxHeight != null) 'height <= ${maxHeight.toPx}',
      ].join(') and ('),
      styles: styles,
    );
  }

  return css.media(
    MediaQuery.screen(
      minWidth: minWidth?.px,
      maxWidth: maxWidth?.px,
      minHeight: minHeight?.px,
      maxHeight: maxHeight?.px,
    ),
    styles,
  );
}

/// Wraps [styles] in a query that holds while any of [ranges]
/// does, as [_breakPointQuery] does for one.
StyleRule _breakPointQueryAny(
  bool measureParent, {
  required List<BreakPointRange> ranges,
  required List<StyleRule> styles,
}) {
  // when a single range is provided, use the simpler query
  if (ranges case [final range]) {
    return _breakPointQuery(
      measureParent,
      styles: styles,
      minWidth: range.minWidth,
      maxWidth: range.maxWidth,
      minHeight: range.minHeight,
      maxHeight: range.maxHeight,
    );
  }

  if (measureParent) {
    // each range in brackets of its own, as `and` and `or` can't mix
    final groups = [
      for (final range in ranges)
        [
          if (range.minWidth case final value?) '(width >= ${value.toPx})',
          if (range.maxWidth case final value?) '(width <= ${value.toPx})',
          if (range.minHeight case final value?) '(height >= ${value.toPx})',
          if (range.maxHeight case final value?) '(height <= ${value.toPx})',
        ].join(' and '),
    ];

    return ContainerStyleRule(
      name: Rules.breakpointAreaName,
      query: groups.map((group) => '($group)').join(' or '),
      styles: styles,
    );
  }

  // a media query list holds while any of its queries does
  return css.media(
    MediaQuery.any([
      for (final range in ranges)
        MediaQuery.screen(
          minWidth: range.minWidth?.px,
          maxWidth: range.maxWidth?.px,
          minHeight: range.minHeight?.px,
          maxHeight: range.maxHeight?.px,
        ),
    ]),
    styles,
  );
}

/// The class that scopes [styles] to one breakpoint wrapper.
///
/// Its suffix is a hash of the rules' CSS. Dart's own `hashCode` differs
/// between the server and the browser, so this one is computed here, and the
/// server-rendered class still matches after hydration.
String _stylesClass(String base, List<StyleRule> styles) {
  var hash = 5381;

  for (final unit in styles.map((rule) => rule.toCss()).join().codeUnits) {
    // stays below 2^53, so the browser's doubles keep it exact
    hash = (hash * 33 + unit) & 0xffffffff;
  }

  return '$base-${hash.toRadixString(36)}';
}

/// Registers [styles] for the component with [className] and its
/// descendants, inside the rule [query] builds, at [priority].
Component _scopeStyles({
  required String className,
  required List<StyleRule> styles,
  required StyleRule Function(List<StyleRule> styles) query,
  required Component child,
  int priority = 0,
}) => StyleScope(
  id: 'naki.breakpoint.$className',
  priority: priority,
  rules: [
    query([
      for (final rule in styles)
        for (final resolved in rule.resolve('.$className'))
          _matchingScope(className, resolved),
    ]),
  ],
  child: child,
);

/// Adds to each selector of a [rule] resolved under [className] a copy
/// in which the component carrying the class can be its first part.
///
/// The class sits on the child's own element when no element is rendered
/// for it, so `.scope .moods .title` alone would miss a child that is
/// `.moods`. The copy, `.scope:is(.moods) .title`, keeps the specificity.
StyleRule _matchingScope(String className, StyleRule rule) => switch (rule) {
  BlockStyleRule() => BlockStyleRule(
    selector: Selector(_withScope(className, rule.selector.selector)),
    styles: rule.styles,
  ),
  MediaStyleRule() => MediaStyleRule(
    query: rule.query,
    styles: [
      for (final style in rule.styles) _matchingScope(className, style),
    ],
  ),
  _ => rule,
};

/// `.scope .moods .title` as `.scope .moods .title, .scope:is(.moods) .title`.
///
/// A selector that starts with `&` already names the scope element, so it
/// stays as it is. A pseudo-element can't sit inside `:is()`, so it follows it.
String _withScope(String className, String selector) {
  final scope = '.$className';

  if (!selector.startsWith(scope)) return selector;

  final rest = selector.substring(scope.length);

  // `&` joined the scope, or the rule is on the scope itself
  if (!rest.startsWith(' ')) return selector;

  final descendants = rest.trimLeft();
  var depth = 0;
  var end = descendants.length;

  // the first part ends at the first combinator outside brackets
  for (var i = 0; i < descendants.length; i++) {
    final char = descendants[i];

    if (char == '(' || char == '[') depth++;
    if (char == ')' || char == ']') depth--;

    if (depth == 0 && ' >+~'.contains(char)) {
      end = i;
      break;
    }
  }

  final first = descendants.substring(0, end);
  final pseudo = first.indexOf('::');
  final subject = pseudo < 0 ? first : first.substring(0, pseudo);

  if (subject.isEmpty) return selector;

  final element = pseudo < 0 ? '' : first.substring(pseudo);

  return '$selector, $scope:is($subject)$element${descendants.substring(end)}';
}
