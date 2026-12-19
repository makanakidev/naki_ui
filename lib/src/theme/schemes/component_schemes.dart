part of '../theme_data.dart';

/// Groups customizable theme token overrides by component.
///
/// Set this on [NakiThemeData.components] to configure
/// individual components without flat top-level fields.
class ComponentSchemes {
  /// Text max lines.
  final int? textMaxLines;

  /// How much of its background color a glass card
  /// or dialog keeps, `in percent`.
  final double? glassTint;

  /// Strength of the light rim on a glass card
  /// or dialog, `in percent`.
  final double? glassRim;

  /// Backdrop blur of a glass card or dialog.
  final Dim? glassBlur;

  /// Gap between items in a `GridView` or `StaggeredView`.
  final Dim? gridGap;

  /// Backdrop blur of dialog, drawer, and bottom-sheet barriers.
  final Dim? barrierBlur;

  /// Opacity of disabled components.
  final double? disabledOpacity;

  /// Customizable tokens for `AppBar`.
  final AppBarScheme? appBar;

  /// Customizable tokens for `Banner`.
  final BannerScheme? banner;

  /// Customizable tokens for `BottomNavigationBar`.
  final BottomNavigationBarScheme? bottomNavigationBar;

  /// Customizable tokens for `BottomSheet`.
  final BottomSheetScheme? bottomSheet;

  /// Customizable tokens for `Button`.
  final ButtonScheme? button;

  /// Customizable tokens for `Calendar`.
  final CalendarScheme? calendar;

  /// Customizable tokens for `Card`.
  final CardScheme? card;

  /// Customizable tokens for `CarouselView`.
  final CarouselViewScheme? carouselView;

  /// Customizable tokens for `Checkbox`.
  final CheckboxScheme? checkbox;

  /// Customizable tokens for `CodeBlock`.
  final CodeBlockScheme? codeBlock;

  /// Customizable tokens for `Dialog`.
  final DialogScheme? dialog;

  /// Customizable tokens for `Drawer` and `SideBar`.
  final DrawerScheme? drawer;

  /// Customizable tokens for `Dropdown`.
  final DropdownScheme? dropdown;

  /// Customizable tokens shared by input components
  /// and `Dropdown`.
  final InputScheme? input;

  /// Customizable tokens for `ListView`.
  final ListViewScheme? listView;

  /// Customizable tokens for `Popover`.
  final PopoverScheme? popover;

  /// Customizable tokens for `RadioButton`.
  final RadioButtonScheme? radioButton;

  /// Customizable tokens for `Slider`.
  final SliderScheme? slider;

  /// Customizable tokens for `Snackbar`.
  final SnackbarScheme? snackbar;

  /// Customizable tokens for `Spinner`.
  final SpinnerScheme? spinner;

  /// Customizable tokens for `Switch`.
  final SwitchScheme? switchBox;

  /// Customizable tokens for `Table`.
  final TableScheme? table;

  /// Customizable tokens for `Tooltip`.
  final TooltipScheme? tooltip;

  /// Creates optional component token overrides.
  const ComponentSchemes({
    this.textMaxLines,
    this.glassTint,
    this.glassRim,
    this.glassBlur,
    this.gridGap,
    this.barrierBlur,
    this.disabledOpacity,
    this.appBar,
    this.banner,
    this.bottomNavigationBar,
    this.bottomSheet,
    this.button,
    this.calendar,
    this.card,
    this.carouselView,
    this.checkbox,
    this.codeBlock,
    this.dialog,
    this.drawer,
    this.dropdown,
    this.input,
    this.listView,
    this.popover,
    this.radioButton,
    this.slider,
    this.snackbar,
    this.spinner,
    this.switchBox,
    this.table,
    this.tooltip,
  });

  /// Returns a copy of these schemes with the
  /// given fields replaced.
  ComponentSchemes copyWith({
    int? textMaxLines,
    double? glassTint,
    double? glassRim,
    Dim? glassBlur,
    Dim? gridGap,
    Dim? barrierBlur,
    double? disabledOpacity,
    AppBarScheme? appBar,
    BannerScheme? banner,
    BottomNavigationBarScheme? bottomNavigationBar,
    BottomSheetScheme? bottomSheet,
    ButtonScheme? button,
    CalendarScheme? calendar,
    CardScheme? card,
    CarouselViewScheme? carouselView,
    CheckboxScheme? checkbox,
    CodeBlockScheme? codeBlock,
    DialogScheme? dialog,
    DrawerScheme? drawer,
    DropdownScheme? dropdown,
    InputScheme? input,
    ListViewScheme? listView,
    PopoverScheme? popover,
    RadioButtonScheme? radioButton,
    SliderScheme? slider,
    SnackbarScheme? snackbar,
    SpinnerScheme? spinner,
    SwitchScheme? switchBox,
    TableScheme? table,
    TooltipScheme? tooltip,
  }) => ComponentSchemes(
    textMaxLines: textMaxLines ?? this.textMaxLines,
    glassTint: glassTint ?? this.glassTint,
    glassRim: glassRim ?? this.glassRim,
    glassBlur: glassBlur ?? this.glassBlur,
    gridGap: gridGap ?? this.gridGap,
    barrierBlur: barrierBlur ?? this.barrierBlur,
    disabledOpacity: disabledOpacity ?? this.disabledOpacity,
    appBar: appBar ?? this.appBar,
    banner: banner ?? this.banner,
    bottomNavigationBar: bottomNavigationBar ?? this.bottomNavigationBar,
    bottomSheet: bottomSheet ?? this.bottomSheet,
    button: button ?? this.button,
    calendar: calendar ?? this.calendar,
    card: card ?? this.card,
    carouselView: carouselView ?? this.carouselView,
    checkbox: checkbox ?? this.checkbox,
    codeBlock: codeBlock ?? this.codeBlock,
    dialog: dialog ?? this.dialog,
    drawer: drawer ?? this.drawer,
    dropdown: dropdown ?? this.dropdown,
    input: input ?? this.input,
    listView: listView ?? this.listView,
    popover: popover ?? this.popover,
    radioButton: radioButton ?? this.radioButton,
    slider: slider ?? this.slider,
    snackbar: snackbar ?? this.snackbar,
    spinner: spinner ?? this.spinner,
    switchBox: switchBox ?? this.switchBox,
    table: table ?? this.table,
    tooltip: tooltip ?? this.tooltip,
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ComponentSchemes &&
        other.textMaxLines == textMaxLines &&
        other.glassTint == glassTint &&
        other.glassRim == glassRim &&
        other.glassBlur == glassBlur &&
        other.gridGap == gridGap &&
        other.barrierBlur == barrierBlur &&
        other.disabledOpacity == disabledOpacity &&
        other.appBar == appBar &&
        other.banner == banner &&
        other.bottomNavigationBar == bottomNavigationBar &&
        other.bottomSheet == bottomSheet &&
        other.button == button &&
        other.calendar == calendar &&
        other.card == card &&
        other.carouselView == carouselView &&
        other.checkbox == checkbox &&
        other.codeBlock == codeBlock &&
        other.dialog == dialog &&
        other.drawer == drawer &&
        other.dropdown == dropdown &&
        other.input == input &&
        other.listView == listView &&
        other.popover == popover &&
        other.radioButton == radioButton &&
        other.slider == slider &&
        other.snackbar == snackbar &&
        other.spinner == spinner &&
        other.switchBox == switchBox &&
        other.table == table &&
        other.tooltip == tooltip;
  }

  @override
  int get hashCode => Object.hashAll([
    textMaxLines,
    glassTint,
    glassRim,
    glassBlur,
    gridGap,
    barrierBlur,
    disabledOpacity,
    appBar,
    banner,
    bottomNavigationBar,
    bottomSheet,
    button,
    calendar,
    card,
    carouselView,
    checkbox,
    codeBlock,
    dialog,
    drawer,
    dropdown,
    input,
    listView,
    popover,
    radioButton,
    slider,
    snackbar,
    spinner,
    switchBox,
    table,
    tooltip,
  ]);
}
