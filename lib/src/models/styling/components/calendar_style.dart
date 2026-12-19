part of '../index.dart';

/// Overrides [Calendar]'s theme tokens for one Calendar
/// and its descendants.
///
/// Each value replaces the matching `ComponentScheme` token,
/// set as an inline CSS variable. A [Calendar] property
/// that sets the same value takes precedence.
class CalendarStyle implements NakiStylable {
  /// Day cell width and height.
  final Dim? cellSize;

  /// Day number font size.
  final Dim? dateFontSize;

  /// Weekday header font size.
  final Dim? weekdayFontSize;

  /// Spacing around weekday headers.
  final Dim? weekdayGap;

  /// Month / year title font size.
  final Dim? titleFontSize;

  /// Time stepper width.
  final Dim? stepperWidth;

  /// Time stepper input height.
  final Dim? stepperHeight;

  /// Time stepper font size.
  final Dim? stepperFontSize;

  /// Small-screen cap for [cellSize].
  final Dim? compactCellSize;

  /// Small-screen cap for [dateFontSize].
  final Dim? compactDateFontSize;

  /// Small-screen cap for [weekdayFontSize].
  final Dim? compactWeekdayFontSize;

  /// Small-screen cap for [weekdayGap].
  final Dim? compactWeekdayGap;

  /// Small-screen cap for [titleFontSize].
  final Dim? compactTitleFontSize;

  /// Small-screen cap for [stepperHeight].
  final Dim? compactStepperHeight;

  /// Small-screen cap for [stepperFontSize].
  final Dim? compactStepperFontSize;

  /// Gap between the calendar picker and its trigger.
  final Dim? pickerGap;

  /// Creates a [CalendarStyle].
  const CalendarStyle({
    this.cellSize,
    this.dateFontSize,
    this.weekdayFontSize,
    this.weekdayGap,
    this.titleFontSize,
    this.stepperWidth,
    this.stepperHeight,
    this.stepperFontSize,
    this.compactCellSize,
    this.compactDateFontSize,
    this.compactWeekdayFontSize,
    this.compactWeekdayGap,
    this.compactTitleFontSize,
    this.compactStepperHeight,
    this.compactStepperFontSize,
    this.pickerGap,
  });

  /// Creates a copy of this [CalendarStyle] with
  /// the given fields replaced.
  CalendarStyle copyWith({
    Dim? cellSize,
    Dim? dateFontSize,
    Dim? weekdayFontSize,
    Dim? weekdayGap,
    Dim? titleFontSize,
    Dim? stepperWidth,
    Dim? stepperHeight,
    Dim? stepperFontSize,
    Dim? compactCellSize,
    Dim? compactDateFontSize,
    Dim? compactWeekdayFontSize,
    Dim? compactWeekdayGap,
    Dim? compactTitleFontSize,
    Dim? compactStepperHeight,
    Dim? compactStepperFontSize,
    Dim? pickerGap,
  }) => CalendarStyle(
    cellSize: cellSize ?? this.cellSize,
    dateFontSize: dateFontSize ?? this.dateFontSize,
    weekdayFontSize: weekdayFontSize ?? this.weekdayFontSize,
    weekdayGap: weekdayGap ?? this.weekdayGap,
    titleFontSize: titleFontSize ?? this.titleFontSize,
    stepperWidth: stepperWidth ?? this.stepperWidth,
    stepperHeight: stepperHeight ?? this.stepperHeight,
    stepperFontSize: stepperFontSize ?? this.stepperFontSize,
    compactCellSize: compactCellSize ?? this.compactCellSize,
    compactDateFontSize: compactDateFontSize ?? this.compactDateFontSize,
    compactWeekdayFontSize:
        compactWeekdayFontSize ?? this.compactWeekdayFontSize,
    compactWeekdayGap: compactWeekdayGap ?? this.compactWeekdayGap,
    compactTitleFontSize: compactTitleFontSize ?? this.compactTitleFontSize,
    compactStepperHeight: compactStepperHeight ?? this.compactStepperHeight,
    compactStepperFontSize:
        compactStepperFontSize ?? this.compactStepperFontSize,
    pickerGap: pickerGap ?? this.pickerGap,
  );

  /// The CSS variables this style overrides.
  @override
  Map<String, String> get props => {
    Tokens.current.calendarCellSize.name: ?cellSize?.cssText,
    Tokens.current.calendarDateFontSize.name: ?dateFontSize?.cssText,
    Tokens.current.calendarWeekdayFontSize.name: ?weekdayFontSize?.cssText,
    Tokens.current.calendarWeekdayGap.name: ?weekdayGap?.cssText,
    Tokens.current.calendarTitleFontSize.name: ?titleFontSize?.cssText,
    Tokens.current.calendarStepperWidth.name: ?stepperWidth?.cssText,
    Tokens.current.calendarStepperHeight.name: ?stepperHeight?.cssText,
    Tokens.current.calendarStepperFontSize.name: ?stepperFontSize?.cssText,
    Tokens.current.calendarCompactCellSize.name: ?compactCellSize?.cssText,
    Tokens.current.calendarCompactDateFontSize.name:
        ?compactDateFontSize?.cssText,
    Tokens.current.calendarCompactWeekdayFontSize.name:
        ?compactWeekdayFontSize?.cssText,
    Tokens.current.calendarCompactWeekdayGap.name: ?compactWeekdayGap?.cssText,
    Tokens.current.calendarCompactTitleFontSize.name:
        ?compactTitleFontSize?.cssText,
    Tokens.current.calendarCompactStepperHeight.name:
        ?compactStepperHeight?.cssText,
    Tokens.current.calendarCompactStepperFontSize.name:
        ?compactStepperFontSize?.cssText,
    Tokens.current.calendarGap.name: ?pickerGap?.cssText,
  };

  @override
  String get cssText => props.cssText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CalendarStyle &&
          other.cellSize == cellSize &&
          other.dateFontSize == dateFontSize &&
          other.weekdayFontSize == weekdayFontSize &&
          other.weekdayGap == weekdayGap &&
          other.titleFontSize == titleFontSize &&
          other.stepperWidth == stepperWidth &&
          other.stepperHeight == stepperHeight &&
          other.stepperFontSize == stepperFontSize &&
          other.compactCellSize == compactCellSize &&
          other.compactDateFontSize == compactDateFontSize &&
          other.compactWeekdayFontSize == compactWeekdayFontSize &&
          other.compactWeekdayGap == compactWeekdayGap &&
          other.compactTitleFontSize == compactTitleFontSize &&
          other.compactStepperHeight == compactStepperHeight &&
          other.compactStepperFontSize == compactStepperFontSize &&
          other.pickerGap == pickerGap;

  @override
  int get hashCode => Object.hash(
    cellSize,
    dateFontSize,
    weekdayFontSize,
    weekdayGap,
    titleFontSize,
    stepperWidth,
    stepperHeight,
    stepperFontSize,
    compactCellSize,
    compactDateFontSize,
    compactWeekdayFontSize,
    compactWeekdayGap,
    compactTitleFontSize,
    compactStepperHeight,
    compactStepperFontSize,
    pickerGap,
  );
}
