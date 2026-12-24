import 'package:jaspr/dom.dart';

import '../../styles/rules.dart';

/// Pure CSS rules for scaffold components.
abstract final class ScaffoldStyles {
  /// Runtime rules registered by mounted Scaffold components.
  static List<StyleRule> get scaffold => [Rules.nakiScaffoldRules];

  /// Runtime rules registered by mounted AppBar components.
  static List<StyleRule> get appBar => [Rules.nakiAppBarRules];

  /// Runtime rules registered by mounted BottomNavigationBar components.
  static List<StyleRule> get bottomNavigationBar => [
    Rules.nakiBottomNavBarRules,
  ];
}
