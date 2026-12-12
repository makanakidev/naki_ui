import 'package:jaspr/dom.dart';

import '../../styles/rules.dart';

/// Pure CSS rules for selection components.
abstract final class SelectionStyles {
  /// Runtime rules for mounted radio button components.
  static List<StyleRule> get radioButton => [Rules.nakiRadioBtnRules];

  /// Runtime rules for mounted checkbox components.
  static List<StyleRule> get checkbox => [Rules.nakiCheckboxRules];

  /// Runtime rules for mounted dropdown components.
  static List<StyleRule> get dropdown => [...Rules.nakiDropdownRules];

  /// Runtime rules for mounted slider components.
  static List<StyleRule> get slider => [Rules.nakiSliderRules];

  /// Runtime rules for mounted switch components.
  static List<StyleRule> get nakiSwitch => [Rules.nakiSwitchRules];
}
