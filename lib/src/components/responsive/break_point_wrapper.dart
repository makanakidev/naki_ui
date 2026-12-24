part of 'index.dart';

/// {@template BreakPointWrapper}
/// A utility component for defining custom breakpoints. It builds its
/// descendant based on a [minWidth], [maxWidth] or both.
///
/// ### Example:
/// ```dart
/// BreakPointWrapper(
///   minWidth: 100,
///   maxWidth: 200,
///   child: NakiText('Show only when screen width >= 100px and width < 200px'),
/// )
/// ```
/// {@endtemplate}
class BreakPointWrapper extends StatelessComponent {
  /// Component to display when the breakpoint conditions are met.
  final Component child;

  /// Minimum width (in px) that [child] will be displayed at.
  final double? minWidth;

  /// Maximum width (in px) that [child] will be displayed at.
  final double? maxWidth;

  /// What [minWidth] and [maxWidth] measure (default: the viewport).
  ///
  /// [BreakPointSource.parent] measures the box this wrapper sits in.
  final BreakPointSource source;

  /// {@macro BreakPointWrapper}
  const BreakPointWrapper({
    super.key,
    required this.child,
    this.minWidth,
    this.maxWidth,
    this.source = BreakPointSource.viewport,
  }) : assert(
         minWidth != null || maxWidth != null,
         'Either provide a minWidth or maxWidth',
       ),
       assert(
         minWidth == null || maxWidth == null || minWidth < maxWidth,
         'minWidth must be less than maxWidth',
       );

  @override
  Component build(BuildContext context) {
    if ((minWidth == null && maxWidth == null) ||
        (minWidth != null && maxWidth != null && maxWidth! <= minWidth!)) {
      return child;
    }

    final area = source == BreakPointSource.parent;

    final String id;
    final MediaQuery query;

    if (minWidth != null && maxWidth != null) {
      id = '${area ? 'a' : ''}mn${minWidth!.roundDown}mx${maxWidth!.roundDown}';
      query = MediaQuery.screen(minWidth: minWidth!.px, maxWidth: maxWidth!.px);
    } else if (minWidth != null) {
      id = '${area ? 'a' : ''}mn${minWidth!.roundDown}';
      query = MediaQuery.screen(minWidth: minWidth!.px);
    } else {
      id = '${area ? 'a' : ''}mx${maxWidth!.roundDown}';
      query = MediaQuery.screen(maxWidth: maxWidth!.px);
    }

    final shown = [
      css('.naki-br-$id').styles(raw: {'display': 'contents'}),
    ];

    final styles = [
      css('.naki-br-$id').styles(raw: {'display': 'none'}),
      if (area)
        ContainerStyleRule(
          name: Rules.breakpointAreaName,
          query: [
            if (minWidth != null) 'width >= ${minWidth!.toPx}',
            if (maxWidth != null) 'width <= ${maxWidth!.toPx}',
          ].join(') and ('),
          styles: shown,
        )
      else
        css.media(query, shown),
    ];

    return StyleScope(
      id: 'naki.breakpoint.$id',
      rules: styles,
      child: area
          ? _BreakPointArea(child: span(classes: 'naki-br-$id', [child]))
          : span(classes: 'naki-br-$id', [child]),
    );
  }
}
