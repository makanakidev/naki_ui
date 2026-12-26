part of 'index.dart';

/// {@template BreakPointWrapper}
/// A utility component for defining custom breakpoints.
///
/// It builds its descendant based on a [minWidth], [maxWidth],
/// [minHeight], [maxHeight] or any of them together.
///
/// ### Example:
/// ```dart
/// BreakPointWrapper(
///   minWidth: 100,
///   maxWidth: 200,
///   child: NakiText('Show when screen width >= 100px and width <= 200px'),
/// )
/// ```
///
/// ### Example: Styles within the breakpoint
/// ```dart
/// BreakPointWrapper(
///   maxHeight: 700,
///   styles: [
///     css('.hero-title').styles(fontSize: 32.px),
///   ],
///   child: NakiText('Welcome', classes: 'hero-title'),
/// )
/// ```
///
/// ### Example: The child always visible
/// ```dart
/// BreakPointWrapper(
///   maxWidth: 559,
///   hideChild: false,
///   styles: [
///     css('.hero-title').styles(fontSize: 28.px),
///   ],
///   child: NakiText('Welcome', classes: 'hero-title'),
/// )
/// ```
///
/// ### Example: Any of several ranges
/// ```dart
/// BreakPointWrapper.any(
///   ranges: const [
///     BreakPointRange(maxHeight: 760),
///     BreakPointRange(maxWidth: 899),
///   ],
///   styles: [
///     css('.hero-title').styles(fontSize: 32.px),
///   ],
///   child: NakiText('Welcome', classes: 'hero-title'),
/// )
/// ```
/// {@endtemplate}
class BreakPointWrapper extends StatelessComponent {
  /// Component to display within the breakpoint bounds.
  final Component child;

  /// Minimum width (in px) that [child] will be displayed at.
  final double? minWidth;

  /// Maximum width (in px) that [child] will be displayed at.
  final double? maxWidth;

  /// Minimum height (in px) that [child] will be displayed at.
  final double? minHeight;

  /// Maximum height (in px) that [child] will be displayed at.
  final double? maxHeight;

  /// The ranges [child] is displayed in, any of which may hold.
  final List<BreakPointRange>? ranges;

  /// Rules that apply within the breakpoint, scoped to [child].
  ///
  /// A selector matches [child] and its descendants.
  /// A style set on [child] wins over a rule, unless the rule's
  /// value is `!important`.
  final List<StyleRule>? styles;

  /// Whether [child] is hidden outside the bounds (default: `true`).
  ///
  /// When `false`, [child] is always shown, and only [styles]
  /// follow the bounds, as a media query in a stylesheet would.
  final bool hideChild;

  /// Cascade priority of [styles] (default: `0`).
  ///
  /// Rules of higher priority appear later in the style sheet, so where two
  /// wrappers' [styles] set the same property with the same specificity,
  /// the higher priority wins, as a later media query in a stylesheet would.
  final int priority;

  /// What the bounds measure (default: viewport).
  ///
  /// [BreakPointSource.parent] measures the parent component. With
  /// [minHeight] or [maxHeight], the parent needs a set height.
  final BreakPointSource source;

  /// The class of a wrapper that keeps its child shown.
  static const _shownClass = 'naki-br-show';

  /// {@macro BreakPointWrapper}
  const BreakPointWrapper({
    super.key,
    required this.child,
    this.source = BreakPointSource.viewport,
    this.hideChild = true,
    this.priority = 0,
    this.minWidth,
    this.maxWidth,
    this.minHeight,
    this.maxHeight,
    this.styles,
  }) : ranges = null,
       assert(
         minWidth != null ||
             maxWidth != null ||
             minHeight != null ||
             maxHeight != null,
         'Either provide a minWidth, maxWidth, minHeight or maxHeight',
       ),
       assert(
         minWidth == null || maxWidth == null || minWidth < maxWidth,
         'minWidth must be less than maxWidth',
       ),
       assert(
         minHeight == null || maxHeight == null || minHeight < maxHeight,
         'minHeight must be less than maxHeight',
       );

  /// Displays [child] while any of [ranges] holds,
  /// such as a short or a narrow screen.
  ///
  /// [styles] apply while any range holds too.
  const BreakPointWrapper.any({
    super.key,
    required List<BreakPointRange> this.ranges,
    required this.child,
    this.source = BreakPointSource.viewport,
    this.hideChild = true,
    this.priority = 0,
    this.styles,
  }) : minWidth = null,
       maxWidth = null,
       minHeight = null,
       maxHeight = null;

  /// The ranges that can hold; the bounds of the
  /// default constructor make one.
  List<BreakPointRange> get _ranges => [
    for (final range
        in ranges ??
            [
              BreakPointRange(
                minWidth: minWidth,
                maxWidth: maxWidth,
                minHeight: minHeight,
                maxHeight: maxHeight,
              ),
            ])
      if (range._isValid) range,
  ];

  @override
  Component build(BuildContext context) {
    final ranges = _ranges;
    final styles = this.styles ?? const [];

    // nothing follows the bounds when the child stays shown without styles
    if (ranges.isEmpty || (!hideChild && styles.isEmpty)) return child;

    final area = source == BreakPointSource.parent;

    // one class per set of bounds, shared by every wrapper with them
    final id = [
      if (area) 'a',
      ranges.map((range) => range._id).join('o'),
    ].join();

    // turns a list of style rules into a single style rule
    // that applies when any of the ranges holds.
    StyleRule within(List<StyleRule> rules) =>
        _breakPointQueryAny(area: area, ranges: ranges, styles: rules);

    // a wrapper that keeps its child shown is never hidden
    final rules = hideChild
        ? [
            css('.naki-br-$id').styles(raw: {'display': 'none'}),
            within([
              css('.naki-br-$id').styles(raw: {'display': 'contents'}),
            ]),
          ]
        : [
            css('.$_shownClass').styles(raw: {'display': 'contents'}),
          ];

    // a class of their own keeps these rules off other wrappers' children
    final stylesClass = styles.isEmpty
        ? null
        : _stylesClass(
            ['naki-br-$id', if (priority != 0) 'p$priority'].join(),
            styles,
          );

    Component content = span(
      classes: joinClasses([
        hideChild ? 'naki-br-$id' : _shownClass,
        ?stylesClass,
      ]),
      [child],
    );

    if (stylesClass != null) {
      content = _scopeStyles(
        className: stylesClass,
        styles: styles,
        query: within,
        priority: priority,
        child: content,
      );
    }

    return StyleScope(
      id: hideChild ? 'naki.breakpoint.$id' : 'naki.breakpoint.show',
      rules: rules,
      child: area
          ? _BreakPointArea(
              measuresHeight: ranges.any((range) => range._measuresHeight),
              child: content,
            )
          : content,
    );
  }
}
