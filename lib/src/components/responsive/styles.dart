import 'package:jaspr/dom.dart';

import '../../styles/rules.dart';

/// Pure CSS rules for responsive layout components.
abstract final class ResponsiveStyles {
  /// Runtime rules registered by mounted ResponsiveLayout components
  /// that measure the viewport.
  static List<StyleRule> get responsiveLayout => Rules.nakiBreakpointRules;

  /// Runtime rules registered by mounted ResponsiveLayout and
  /// BreakPointWrapper components that measure their parent.
  static List<StyleRule> get breakpointArea => Rules.nakiBreakpointAreaRules;
}
