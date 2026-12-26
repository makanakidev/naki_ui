part of 'index.dart';

/// Wraps [styles] in the query for a breakpoint's bounds, in pixels: a media
/// query on the viewport, or with [area] a container query on the nearest
/// breakpoint area.
StyleRule _breakPointQuery({
  required bool area,
  required List<StyleRule> styles,
  double? minWidth,
  double? maxWidth,
  double? minHeight,
  double? maxHeight,
}) {
  if (area) {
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

/// Registers [styles] for the descendants of the components
/// with [className], inside the rule [query] builds.
Component _scopeStyles({
  required String className,
  required List<StyleRule> styles,
  required StyleRule Function(List<StyleRule> styles) query,
  required Component child,
}) => StyleScope(
  id: 'naki.breakpoint.$className',
  rules: [
    query([css('.$className', styles)]),
  ],
  child: child,
);
