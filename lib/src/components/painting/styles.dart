import 'package:jaspr/dom.dart';

import '../../styles/rules.dart';

/// Pure CSS rules for painting components.
abstract final class PaintingStyles {
  @css
  static List<StyleRule> get visibility =>
      NakiStyleRegistry.once('Visibility', [Rules.nakiHideRules]);

  @css
  static List<StyleRule> get backdropFilter =>
      NakiStyleRegistry.once('BackdropFilter', [
        ...Rules.nakiBackdropFilterVars,
        Rules.nakiBackdropFilterRule,
      ]);

  @css
  static List<StyleRule> get transform => NakiStyleRegistry.once('Transform', [
    ...Rules.nakiTransformVars,
    Rules.nakiTransformRule,
  ]);

  @css
  static List<StyleRule> get opacity => NakiStyleRegistry.once('Opacity', [
    ...Rules.nakiOpacityVars,
    Rules.nakiOpacityRule,
  ]);

  @css
  static List<StyleRule> get coloredBox =>
      NakiStyleRegistry.once('ColoredBox', [
        ...Rules.nakiColoredBoxVars,
        Rules.nakiColoredBoxRule,
      ]);

  @css
  static List<StyleRule> get rotatedBox =>
      NakiStyleRegistry.once('RotatedBox', [
        ...Rules.nakiRotatedBoxVars,
        Rules.nakiRotatedBoxRule,
      ]);

  @css
  static List<StyleRule> get clipOval => NakiStyleRegistry.once('ClipOval', [
    ...Rules.nakiClipOvalVars,
    Rules.nakiClipOvalRule,
  ]);

  @css
  static List<StyleRule> get clipRect => NakiStyleRegistry.once('ClipRect', [
    ...Rules.nakiClipRectVars,
    Rules.nakiClipRectRule,
  ]);
}
