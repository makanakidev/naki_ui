part of 'index.dart';

/// {@template ResponsiveLayout}
/// A component that builds its descendant based on a [breakpoint]
/// and [child], or breakpoint-specific components.
///
/// You can either provide [breakpoint] and [child], or provide
/// one or more **breakpoint-specific** components (e.g. [mobile],
/// [largerMobile], [tablet], [laptop], or [desktop]).
///
/// ### Example: Using [breakpoint] and [child]
/// ```dart
/// ResponsiveLayout(
///   breakpoint: BreakPoint.xs,
///   child: NakiText('Show only when screen width < 480px'),
/// )
/// ```
///
/// ### Example: Using breakpoint-specific properties
/// ```dart
/// ResponsiveLayout(
///   mobile: NakiText('Show on mobile phones (width < 480px)'),
///   tablet: NakiText('Show on tablets (576px <= width < 768px)'),
/// )
/// ```
/// {@endtemplate}
class ResponsiveLayout extends StatelessComponent {
  /// The breakpoint to build [child] at.
  final BreakPoint? breakpoint;

  /// Component to build when [breakpoint] condition is met.
  final Component? child;

  /// Component to build at mobile breakpoint
  /// `width < 480px`.
  final Component? mobile;

  /// Component to build at larger than mobile breakpoint
  /// `480px <= width < 576px`.
  final Component? largerMobile;

  /// Component to build at tablet breakpoint
  /// `576px <= width < 768px`.
  final Component? tablet;

  /// Component to build at laptop breakpoint
  /// `768px <= width < 1024px`.
  final Component? laptop;

  /// Component to build at desktop breakpoint
  /// `width >= 1024px`.
  final Component? desktop;

  /// What the breakpoints measure (default: the viewport).
  ///
  /// [BreakPointSource.parent] measures the box this layout sits in.
  final BreakPointSource source;

  /// {@macro ResponsiveLayout}
  const ResponsiveLayout({
    super.key,
    this.breakpoint,
    this.mobile,
    this.largerMobile,
    this.tablet,
    this.laptop,
    this.desktop,
    this.child,
    this.source = BreakPointSource.viewport,
  }) : assert(
         (breakpoint != null && child != null) ||
             mobile != null ||
             largerMobile != null ||
             tablet != null ||
             laptop != null ||
             desktop != null,
         'Either provide a breakpoint with a child or provide one or'
         ' more breakpoint-specific components',
       );

  static List<StyleRule> get styles => ResponsiveStyles.responsiveLayout;

  /// Wraps [child] in the class that shows it at [breakpoint].
  Component _at(BreakPoint breakpoint, Component child) => span(
    classes: source == BreakPointSource.parent
        ? '${breakpoint.className}-area'
        : breakpoint.className,
    [child],
  );

  @override
  Component build(BuildContext context) {
    final responsiveComponents = <Component>[];

    if (breakpoint != null && child != null) {
      responsiveComponents.add(_at(breakpoint!, child!));
    }

    if (mobile != null) {
      responsiveComponents.add(_at(BreakPoint.mobile, mobile!));
    }

    if (largerMobile != null) {
      responsiveComponents.add(_at(BreakPoint.largerPhone, largerMobile!));
    }

    if (tablet != null) {
      responsiveComponents.add(_at(BreakPoint.tablet, tablet!));
    }

    if (laptop != null) {
      responsiveComponents.add(_at(BreakPoint.laptop, laptop!));
    }

    if (desktop != null) {
      responsiveComponents.add(_at(BreakPoint.desktop, desktop!));
    }

    if (responsiveComponents.isEmpty) return const SizedBox();

    final content = responsiveComponents.length == 1
        ? responsiveComponents.first
        : NakiFragment(responsiveComponents);

    // the parent-measured area scopes its own rules
    if (source == BreakPointSource.parent) {
      return _BreakPointArea(child: content);
    }

    return StyleScope(
      id: 'naki.responsiveLayout',
      rules: ResponsiveStyles.responsiveLayout,
      child: content,
    );
  }
}
