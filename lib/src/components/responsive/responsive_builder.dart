part of 'index.dart';

/// {@template ResponsiveBuilder}
/// Deprecated alias for [ResponsiveLayout].
///
/// Use [ResponsiveLayout] instead. [ResponsiveBuilder]
/// will be removed in `v2.0.0`.
/// {@endtemplate}
@Deprecated('This will be removed in v2.0.0. Use ResponsiveLayout instead.')
class ResponsiveBuilder extends ResponsiveLayout {
  /// {@macro ResponsiveBuilder}
  const ResponsiveBuilder({
    super.key,
    super.source,
    super.breakpoint,
    super.child,
    super.childStyles,
    super.mobile,
    super.mobileStyles,
    super.largerMobile,
    super.largerMobileStyles,
    super.tablet,
    super.tabletStyles,
    super.laptop,
    super.laptopStyles,
    super.desktop,
    super.desktopStyles,
  });

  static List<StyleRule> get styles => ResponsiveLayout.styles;
}
