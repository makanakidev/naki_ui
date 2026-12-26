import 'package:jaspr/dom.dart';

import '../../styles/rules.dart';

/// Pure CSS rules for basic UI components.
abstract final class BasicsStyles {
  /// Runtime rules for mounted text components.
  static List<StyleRule> get text => [Rules.nakiTextRules];

  /// Runtime rules registered by mounted Button components.
  static List<StyleRule> get button => [Rules.nakiButtonRules];

  /// Runtime icon rules, including the interactive hitbox.
  static List<StyleRule> get icon => [
    Rules.nakiIconRules,
    Rules.nakiHitboxRules,
  ];

  /// Runtime rules for mounted badge components.
  static List<StyleRule> get badge => [...Rules.nakiBadgeRules];

  /// Runtime rules for mounted image components.
  static List<StyleRule> get image => [...Rules.nakiImageRules];

  /// Runtime rules registered by mounted Row components.
  static List<StyleRule> get row => [Rules.nakiRowRules];

  /// Runtime rules for mounted banner components.
  static List<StyleRule> get banner => [
    Rules.nakiBannerRules,
    Rules.nakiBannerWideRule,
  ];

  /// Runtime rules registered by mounted Spinner components.
  static List<StyleRule> get spinner => Rules.nakiSpinnerRules;

  /// Runtime rules for mounted gesture detector components.
  static List<StyleRule> get gestureDetector => [Rules.nakiGestureDetectorRule];

  /// Runtime rules for mounted draggable components.
  static List<StyleRule> get draggable => [Rules.nakiDraggableRules];

  /// Runtime rules registered by mounted Column components.
  static List<StyleRule> get column => [Rules.nakiColumnRules];

  /// Runtime rules for mounted code block components.
  static List<StyleRule> get codeBlock => [Rules.nakiCodeBlockRules];
}
