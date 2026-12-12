import 'package:jaspr/dom.dart';

import '../../styles/rules.dart';

/// Pure CSS rules for layout components.
abstract final class LayoutStyles {
  /// Runtime rules for mounted expansion panel list components.
  static List<StyleRule> get expansionPanelList =>
      Rules.nakiExpansionPanelRules;

  /// Runtime rules for mounted wrap components.
  static List<StyleRule> get wrap => [Rules.nakiWrapRules];

  /// Runtime rules for mounted card components.
  static List<StyleRule> get card => [Rules.nakiCardRules];

  /// Runtime rules for mounted container components.
  static List<StyleRule> get container => [Rules.nakiContainerRules];

  /// Runtime rules for mounted positioned components.
  static List<StyleRule> get positioned => [Rules.nakiPositionedRules];

  /// Runtime rules for mounted expansion tile components.
  static List<StyleRule> get expansionTile => Rules.nakiExpansionPanelRules;

  /// Runtime rules for mounted align components.
  static List<StyleRule> get align => [Rules.nakiAlignRules];

  /// Runtime rules for mounted flexible components.
  static List<StyleRule> get flexible => Rules.nakiFlexibleRules;

  /// Runtime rules for mounted sized box components.
  static List<StyleRule> get sizedBox => [Rules.nakiSizedBoxRules];

  /// Runtime rules for mounted aspect ratio components.
  static List<StyleRule> get aspectRatio => [Rules.nakiAspectRatioRules];

  /// Runtime rules for mounted stack components.
  static List<StyleRule> get stack => [Rules.nakiStackRules];
}
