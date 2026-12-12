import 'package:jaspr/dom.dart';

import '../../styles/rules.dart';

/// Pure CSS rules for form and input components.
abstract final class InputsStyles {
  /// Runtime rules for mounted segmented input components.
  static List<StyleRule> get segmentedInput => [
    ...Rules.nakiSegmentedInputRules,
    Rules.nakiFormFieldRules,
    Rules.nakiHelperRules,
    Rules.nakiErrorRules,
  ];

  /// Runtime rules for mounted label components.
  static List<StyleRule> get label => [Rules.nakiLabelRules];

  /// Runtime rules for mounted text field components.
  static List<StyleRule> get textField => [
    Rules.nakiInputRules,
    Rules.nakiFormFieldRules,
    Rules.nakiTextareaRules,
    Rules.nakiHelperRules,
    Rules.nakiErrorRules,
  ];

  /// Runtime rules for mounted calendar components.
  static List<StyleRule> get calendar => [
    ...Rules.nakiCalendarRules,
    Rules.nakiFormFieldRules,
    Rules.nakiHelperRules,
    Rules.nakiErrorRules,
  ];

  /// Runtime rules for mounted form builder components.
  static List<StyleRule> get formBuilder => [Rules.nakiFormRules];

  /// Runtime rules for mounted auto complete field components.
  static List<StyleRule> get autoCompleteField =>
      Rules.nakiAutoCompleteFieldRules;
}
