part of 'index.dart';

/// {@template ResponsiveLayout}
/// A component that builds its descendant based on a
/// [breakpoint] and [child], or breakpoint-specific components.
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

  /// Component to build when [breakpoint]
  /// condition is met.
  final Component? child;

  /// Rules scoped to [child], which apply
  /// when [breakpoint] condition is met.
  final List<StyleRule>? childStyles;

  /// Component to build at mobile breakpoint
  /// `width < 480px`.
  final Component? mobile;

  /// Rules scoped to [mobile], which apply
  /// at `mobile` breakpoint alone.
  final List<StyleRule>? mobileStyles;

  /// Component to build at larger mobile breakpoint
  /// `480px <= width < 576px`.
  final Component? largerMobile;

  /// Rules scoped to [largerMobile], which apply
  /// at `largerMobile` breakpoint alone.
  final List<StyleRule>? largerMobileStyles;

  /// Component to build at tablet breakpoint
  /// `576px <= width < 768px`.
  final Component? tablet;

  /// Rules scoped to [tablet], which apply
  /// at `tablet` breakpoint alone.
  final List<StyleRule>? tabletStyles;

  /// Component to build at laptop breakpoint
  /// `768px <= width < 1024px`.
  final Component? laptop;

  /// Rules scoped to [laptop], which apply
  /// at `laptop` breakpoint alone.
  final List<StyleRule>? laptopStyles;

  /// Component to build at desktop breakpoint
  /// `width >= 1024px`.
  final Component? desktop;

  /// Rules scoped to [desktop], which apply
  /// at `desktop` breakpoint alone.
  final List<StyleRule>? desktopStyles;

  /// What the breakpoints measure (default: viewport).
  ///
  /// [BreakPointSource.parent] measures the parent component.
  final BreakPointSource source;

  /// {@macro ResponsiveLayout}
  const ResponsiveLayout({
    super.key,
    this.source = BreakPointSource.viewport,
    this.breakpoint,
    this.mobile,
    this.largerMobile,
    this.tablet,
    this.laptop,
    this.desktop,
    this.child,
    this.childStyles,
    this.mobileStyles,
    this.largerMobileStyles,
    this.tabletStyles,
    this.laptopStyles,
    this.desktopStyles,
  }) : assert(
         (breakpoint != null && child != null) ||
             mobile != null ||
             largerMobile != null ||
             tablet != null ||
             laptop != null ||
             desktop != null,
         'Either provide a "breakpoint" with a "child" or provide one or'
         ' more breakpoint-specific components',
       );

  static List<StyleRule> get styles => ResponsiveStyles.responsiveLayout;

  /// Wraps [child] in the class that shows it at [breakpoint],
  /// and scopes [styles] to it within the same breakpoint.
  ///
  /// A style [child] sets inline wins over a rule,
  /// unless the rule's value is `!important`.
  Component _at(
    BreakPoint breakpoint,
    Component child, [
    List<StyleRule>? styles,
  ]) {
    final measuresParent = source == BreakPointSource.parent;
    final className = measuresParent
        ? '${breakpoint.className}-area'
        : breakpoint.className;

    if (styles == null || styles.isEmpty) {
      return span(classes: className, [child]);
    }

    // the same bounds as the breakpoint's own rules
    final index = BreakPoint.values.indexOf(breakpoint);
    final stylesClass = _stylesClass(className, styles);

    return _scopeStyles(
      className: stylesClass,
      styles: styles,
      query: (rules) => _breakPointQuery(
        measuresParent,
        minWidth: index == 0 ? null : BreakPoint.values[index - 1].value,
        maxWidth: breakpoint == BreakPoint.values.last
            ? null
            : breakpoint.value,
        styles: rules,
      ),
      child: span(classes: '$className $stylesClass', [child]),
    );
  }

  @override
  Component build(BuildContext context) {
    final responsiveComponents = <Component>[];

    if (breakpoint != null && child != null) {
      responsiveComponents.add(_at(breakpoint!, child!, childStyles));
    }

    if (mobile != null) {
      responsiveComponents.add(_at(BreakPoint.mobile, mobile!, mobileStyles));
    }

    if (largerMobile != null) {
      responsiveComponents.add(
        _at(BreakPoint.largerPhone, largerMobile!, largerMobileStyles),
      );
    }

    if (tablet != null) {
      responsiveComponents.add(_at(BreakPoint.tablet, tablet!, tabletStyles));
    }

    if (laptop != null) {
      responsiveComponents.add(_at(BreakPoint.laptop, laptop!, laptopStyles));
    }

    if (desktop != null) {
      responsiveComponents.add(
        _at(BreakPoint.desktop, desktop!, desktopStyles),
      );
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
