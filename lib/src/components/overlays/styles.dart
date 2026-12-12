import 'package:jaspr/dom.dart';

import '../../styles/rules.dart';

/// Pure CSS rules for overlay components.
abstract final class OverlaysStyles {
  /// Runtime rules for mounted dialog components.
  static List<StyleRule> get dialog => Rules.nakiDialogRules;

  /// Runtime rules for mounted calendar modal components.
  static List<StyleRule> get calendarModal => [
    ...Rules.nakiDialogRules,
    ...Rules.nakiCalendarRules,
  ];

  /// Runtime rules for mounted popover components.
  static List<StyleRule> get popover => Rules.nakiPopoverRules;

  /// Runtime rules for mounted tooltip components.
  static List<StyleRule> get tooltip => Rules.nakiTooltipRules;

  /// Runtime rules for mounted bottom sheet components.
  static List<StyleRule> get bottomSheet => Rules.nakiBottomSheetRules;

  /// Runtime rules for mounted drawer components.
  static List<StyleRule> get drawer => Rules.nakiDrawerRules;

  /// Runtime rules for mounted snackbar components.
  static List<StyleRule> get snackbar => [Rules.nakiSnackbarRules];

  /// Runtime rules for mounted sidebar components.
  static List<StyleRule> get sidebar => Rules.nakiSidebarRules;
}
