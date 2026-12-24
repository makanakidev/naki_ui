part of 'index.dart';

/// The box a [BreakPointSource.parent] layout measures.
///
/// A container query matches an ancestor, never the element it styles,
/// so the layout's breakpoint elements sit inside this block, which takes
/// its parent's width.
class _BreakPointArea extends StatelessComponent {
  final Component child;

  const _BreakPointArea({required this.child});

  @override
  Component build(BuildContext context) => StyleScope(
    id: 'naki.breakpointArea',
    rules: ResponsiveStyles.breakpointArea,
    child: .element(tag: 'naki-breakpoint-area', children: [child]),
  );
}
