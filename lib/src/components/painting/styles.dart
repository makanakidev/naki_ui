import 'package:jaspr/dom.dart';

import '../../styles/rules.dart';

/// Pure CSS rules for painting components.
abstract final class PaintingStyles {
  /// Runtime rules for mounted visibility components.
  static List<StyleRule> get visibility => [Rules.nakiHideRules];

  /// Runtime rules for mounted backdrop filter components.
  static List<StyleRule> get backdropFilter => [
    ...Rules.nakiBackdropFilterVars,
    Rules.nakiBackdropFilterRule,
  ];

  /// Runtime rules for mounted transform components.
  static List<StyleRule> get transform => [
    ...Rules.nakiTransformVars,
    Rules.nakiTransformRule,
  ];

  /// Runtime rules for mounted reveal components.
  static List<StyleRule> get reveal => [Rules.nakiRevealRules];

  /// Runtime rules for mounted opacity components.
  static List<StyleRule> get opacity => [
    ...Rules.nakiOpacityVars,
    Rules.nakiOpacityRule,
  ];

  /// Runtime rules for mounted colored box components.
  static List<StyleRule> get coloredBox => [
    ...Rules.nakiColoredBoxVars,
    Rules.nakiColoredBoxRule,
  ];

  /// Runtime rules for mounted rotated box components.
  static List<StyleRule> get rotatedBox => [
    ...Rules.nakiRotatedBoxVars,
    Rules.nakiRotatedBoxRule,
  ];

  /// Runtime rules for mounted clip oval components.
  static List<StyleRule> get clipOval => [
    ...Rules.nakiClipOvalVars,
    Rules.nakiClipOvalRule,
  ];

  /// Runtime rules for mounted clip rect components.
  static List<StyleRule> get clipRect => [
    ...Rules.nakiClipRectVars,
    Rules.nakiClipRectRule,
  ];
}
