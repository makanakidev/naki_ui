import 'package:jaspr/dom.dart';

import '../../styles/rules.dart';

/// Pure CSS rules for navigation components.
abstract final class NavigatorStyles {
  /// Runtime rules that hide retained navigator pages while another is active.
  static List<StyleRule> get rules => [Rules.nakiHideRules];
}
