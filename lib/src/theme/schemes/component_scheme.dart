part of '../theme_data.dart';

/// Represents customizable variables for Naki components.
class ComponentScheme {
  /// Text max lines.
  final int? textMaxLines;

  /// Height of input components.
  final Dim? inputHeight;

  /// Color of text in input components.
  final Color? inputTextColor;

  /// Border radius of input components and `Dropdown`.
  final BorderRadiusData? inputBorderRadius;

  /// Border of input components and `Dropdown`.
  final BorderData? inputBorder;

  /// Label color.
  final Color? labelColor;

  /// Font size of input components and `Dropdown`.
  final Dim? fontSizeInput;

  /// Background color of input components and `Dropdown`.
  final Color? fieldBackgroundColor;

  /// Has no effect: hover is opt-in.
  @Deprecated(
    'Set InputDecoration.hoverBorderColor instead. '
    'Will be removed in v2.0.0.',
  )
  final Color? fieldHoverColor;

  /// Button background color.
  final Color? buttonBackgroundColor;

  /// Button text color.
  final Color? buttonColor;

  /// Has no effect: buttons have no theme hover color.
  @Deprecated(
    'Set Button.hoverColor instead. Will be removed in v2.0.0.',
  )
  final Color? buttonHoverBgColor;

  /// Button height.
  final Dim? buttonHeight;

  /// Button width.
  final Dim? buttonWidth;

  /// Button border radius.
  final BorderRadiusData? buttonBorderRadius;

  /// Button border.
  final BorderData? buttonBorder;

  /// Dropdown default trigger height.
  final Dim? dropdownHeight;

  /// Dropdown default trigger width.
  final Dim? dropdownWidth;

  /// Dropdown menu height.
  final Dim? dropdownMenuHeight;

  /// Dropdown menu background color.
  final Color? dropdownMenuBackgroundColor;

  /// Dropdown menu option font size.
  final Dim? dropdownOptionFontSize;

  /// Dropdown menu option padding.
  final Dim? dropdownOptionPadding;

  /// Spinner size.
  final Dim? spinnerSize;

  /// Spinner border width.
  final Dim? spinnerBorderWidth;

  /// Spinner track color.
  final Color? spinnerTrackColor;

  /// Spinner color.
  final Color? spinnerColor;

  /// Spinner blade color (for iOS spinner style).
  final Color? spinnerBladeColor;

  /// Spinner surface color (for glassmorphism spinner style).
  final Color? spinnerSurfaceColor;

  /// Strength of the light rim on a glass spinner `in percent`.
  final double? spinnerGlassRim;

  /// Slider thumb color.
  final Color? sliderThumbColor;

  /// Slider track color.
  final Color? sliderTrackColor;

  /// Slider thumb size.
  final Dim? sliderThumbSize;

  /// Checkbox tick color.
  final Color? checkboxColor;

  /// Checkbox width and height.
  final Dim? checkboxSize;

  /// Checkbox border radius.
  final Dim? checkboxBorderRadius;

  /// Color of an active switch's thumb, border and track tint.
  final Color? switchActiveColor;

  /// Color of an inactive switch's thumb and border.
  final Color? switchInactiveColor;

  /// Switch thumb color (default: the switch's active
  /// or inactive color).
  final Color? switchThumbColor;

  /// Radio button radius.
  final Dim? radioButtonRadius;

  /// Radio button color.
  final Color? radioButtonColor;

  /// Appbar background color.
  final Color? appbarBackgroundColor;

  /// Appbar height.
  final Dim? appbarHeight;

  /// Bottom navbar background color.
  final Color? bottomNavbarBackgroundColor;

  /// Bottom navbar height.
  final Dim? bottomNavbarHeight;

  /// How much of the bottom navbar background color
  /// a frosted glass bar keeps `in percent`.
  final double? bottomNavbarGlassTint;

  /// Strength of the light rim on a frosted glass bar
  /// and its droplet `in percent`.
  final double? bottomNavbarGlassRim;

  /// How strongly the droplet of a frosted glass bar darkens
  /// and tints the content behind it `in percent`.
  final double? bottomNavbarGlassDroplet;

  /// Displacement of a liquid glass bottom navbar `in percent`,
  /// where `0` leaves the bar frosted.
  final double? bottomNavbarGlassRefraction;

  /// How much of its background color a glass card
  /// or dialog keeps `in percent`.
  final double? glassTint;

  /// Strength of the light rim on a glass card
  /// or dialog `in percent`.
  final double? glassRim;

  /// Backdrop blur of a glass card or dialog.
  final Dim? glassBlur;

  /// Backdrop blur of a frosted glass bottom navbar,
  /// for example `Dim.px(20)`.
  final Dim? bottomNavbarGlassBlur;

  /// Carousel item extent.
  final Dim? carouselItemExtent;

  /// Carousel gap.
  final Dim? carouselGap;

  /// Table header background color.
  final Color? tableHeaderBackgroundColor;

  /// Has no effect: hover is opt-in.
  @Deprecated(
    'Set Table.rowHoverColor instead. Will be removed in v2.0.0.',
  )
  final Color? tableRowHoverColor;

  /// Table header border color.
  final Color? tableHeaderBorderColor;

  /// ListView item height for vertical lists with `itemExtent`.
  final Dim? listViewItemExtentHeight;

  /// ListView item width for horizontal lists with `itemExtent`.
  final Dim? listViewItemExtentWidth;

  /// Grid gap.
  final Dim? gridGap;

  /// Snackbar background color.
  final Color? snackbarBackgroundColor;

  /// Snackbar foreground color.
  final Color? snackbarForegroundColor;

  /// Snackbar border radius.
  final Dim? snackbarBorderRadius;

  /// Snackbar padding.
  final EdgeInsets? snackbarPadding;

  /// Snackbar distance from the screen edge.
  final Dim? snackbarOffset;

  /// Banner background color.
  final Color? bannerBackgroundColor;

  /// Banner foreground color.
  final Color? bannerForegroundColor;

  /// Banner border radius.
  final Dim? bannerBorderRadius;

  /// Banner border color.
  final Color? bannerBorderColor;

  /// Banner padding.
  final EdgeInsets? bannerPadding;

  /// Tooltip background color.
  final Color? tooltipBackgroundColor;

  /// Tooltip text color.
  final Color? tooltipTextColor;

  /// Tooltip border radius.
  final Dim? tooltipBorderRadius;

  /// Tooltip font size.
  final Dim? tooltipFontSize;

  /// Tooltip padding.
  final EdgeInsets? tooltipPadding;

  /// Popover background color.
  final Color? popoverBackgroundColor;

  /// Popover text color.
  final Color? popoverTextColor;

  /// Popover border color.
  final Color? popoverBorderColor;

  /// Popover border radius.
  final Dim? popoverBorderRadius;

  /// Popover padding.
  final EdgeInsets? popoverPadding;

  /// Card background color.
  final Color? cardBackgroundColor;

  /// Border color of an outlined card.
  final Color? cardBorderColor;

  /// Card border radius.
  final Dim? cardBorderRadius;

  /// Backdrop blur for glass cards.
  final Dim? cardGlassBlur;

  /// Dialog background color.
  final Color? dialogBackgroundColor;

  /// Dialog border radius.
  final Dim? dialogBorderRadius;

  /// Dialog padding.
  final EdgeInsets? dialogPadding;

  /// Dialog barrier backdrop color.
  final Color? dialogBarrierBackgroundColor;

  /// Backdrop blur for glass dialogs.
  final Dim? dialogGlassBlur;

  /// Drawer background color.
  final Color? drawerBackgroundColor;

  /// Drawer width.
  final Dim? drawerWidth;

  /// Drawer barrier backdrop color.
  final Color? drawerBarrierBackgroundColor;

  /// Bottom sheet background color.
  final Color? bottomSheetBackgroundColor;

  /// Bottom sheet max height.
  final Dim? bottomSheetMaxHeight;

  /// Bottom sheet corner radius.
  final BorderRadiusData? bottomSheetBorderRadius;

  /// Bottom sheet barrier backdrop color.
  final Color? bottomSheetBarrierBackgroundColor;

  /// Bottom sheet drag handle color.
  final Color? bottomSheetHandleColor;

  /// Backdrop blur for dialog, drawer, and bottom-sheet barriers.
  final Dim? barrierBlur;

  /// Backdrop blur for blurred app bars.
  final Dim? appbarGlassBlur;

  /// Backdrop blur for glass spinners.
  final Dim? spinnerGlassBlur;

  /// Opacity for disabled components.
  final double? disabledOpacity;

  /// Opacity of input placeholder text, from 0 to 1.
  final double? placeholderOpacity;

  /// Calendar picker sizes.
  final CalendarScheme? calendar;

  /// Code block colors and styles.
  final CodeBlockScheme? codeBlock;

  const ComponentScheme({
    this.textMaxLines,
    this.inputHeight,
    this.inputTextColor,
    this.inputBorderRadius,
    this.inputBorder,
    this.labelColor,
    this.fontSizeInput,
    this.fieldBackgroundColor,
    @Deprecated(
      'Set InputDecoration.hoverBorderColor instead. '
      'Will be removed in v2.0.0.',
    )
    this.fieldHoverColor,
    this.buttonBackgroundColor,
    this.buttonColor,
    this.buttonHeight,
    this.buttonWidth,
    this.buttonBorder,
    this.buttonBorderRadius,
    this.dropdownHeight,
    this.dropdownWidth,
    this.dropdownMenuHeight,
    this.dropdownMenuBackgroundColor,
    this.dropdownOptionFontSize,
    this.dropdownOptionPadding,
    this.spinnerSize,
    this.spinnerBorderWidth,
    this.spinnerTrackColor,
    this.spinnerColor,
    this.spinnerBladeColor,
    this.spinnerSurfaceColor,
    this.spinnerGlassRim,
    this.spinnerGlassBlur,
    this.sliderThumbColor,
    this.sliderTrackColor,
    this.sliderThumbSize,
    this.checkboxColor,
    this.checkboxSize,
    this.checkboxBorderRadius,
    this.switchActiveColor,
    this.switchInactiveColor,
    this.switchThumbColor,
    this.radioButtonRadius,
    this.radioButtonColor,
    this.appbarBackgroundColor,
    this.appbarHeight,
    this.appbarGlassBlur,
    this.bottomNavbarBackgroundColor,
    this.bottomNavbarHeight,
    this.bottomNavbarGlassTint,
    this.bottomNavbarGlassRim,
    this.bottomNavbarGlassDroplet,
    this.bottomNavbarGlassBlur,
    this.bottomNavbarGlassRefraction,
    this.glassTint,
    this.glassRim,
    this.glassBlur,
    this.carouselItemExtent,
    this.carouselGap,
    this.tableHeaderBackgroundColor,
    this.tableHeaderBorderColor,
    this.listViewItemExtentHeight,
    this.listViewItemExtentWidth,
    @Deprecated(
      'Set Table.rowHoverColor instead. Will be removed in v2.0.0.',
    )
    this.tableRowHoverColor,
    this.gridGap,
    this.snackbarBackgroundColor,
    this.snackbarForegroundColor,
    this.snackbarBorderRadius,
    this.snackbarPadding,
    this.snackbarOffset,
    this.bannerBackgroundColor,
    this.bannerForegroundColor,
    this.bannerBorderRadius,
    this.bannerBorderColor,
    this.bannerPadding,
    this.tooltipBackgroundColor,
    this.tooltipTextColor,
    this.tooltipBorderRadius,
    this.tooltipFontSize,
    this.tooltipPadding,
    this.popoverBackgroundColor,
    this.popoverTextColor,
    this.popoverBorderColor,
    this.popoverBorderRadius,
    this.popoverPadding,
    this.cardBackgroundColor,
    this.cardBorderColor,
    this.cardBorderRadius,
    this.cardGlassBlur,
    this.dialogBackgroundColor,
    this.dialogBorderRadius,
    this.dialogPadding,
    this.dialogBarrierBackgroundColor,
    this.dialogGlassBlur,
    this.drawerBackgroundColor,
    this.drawerWidth,
    this.drawerBarrierBackgroundColor,
    this.bottomSheetBackgroundColor,
    this.bottomSheetMaxHeight,
    this.bottomSheetBorderRadius,
    this.bottomSheetBarrierBackgroundColor,
    this.bottomSheetHandleColor,
    this.barrierBlur,
    this.disabledOpacity,
    this.placeholderOpacity,
    @Deprecated(
      'Set Button.hoverColor instead. '
      'Will be removed in v2.0.0.',
    )
    this.buttonHoverBgColor,
    this.calendar,
    this.codeBlock,
  });

  ComponentScheme copyWith({
    int? textMaxLines,
    Dim? inputHeight,
    Color? inputTextColor,
    BorderRadiusData? inputBorderRadius,
    BorderData? inputBorder,
    Color? labelColor,
    Dim? fontSizeInput,
    Color? fieldBackgroundColor,
    @Deprecated(
      'Set InputDecoration.hoverBorderColor instead. '
      'Will be removed in v2.0.0.',
    )
    Color? fieldHoverColor,
    Color? buttonBackgroundColor,
    Color? buttonColor,
    @Deprecated(
      'Set Button.hoverColor instead. '
      'Will be removed in v2.0.0.',
    )
    Color? buttonHoverBgColor,
    Dim? buttonHeight,
    Dim? buttonWidth,
    BorderRadiusData? buttonBorderRadius,
    BorderData? buttonBorder,
    Dim? dropdownHeight,
    Dim? dropdownWidth,
    Dim? dropdownMenuHeight,
    Color? dropdownMenuBackgroundColor,
    Dim? dropdownOptionFontSize,
    Dim? dropdownOptionPadding,
    Dim? spinnerSize,
    Dim? spinnerBorderWidth,
    Color? spinnerTrackColor,
    Color? spinnerColor,
    Color? spinnerBladeColor,
    Color? spinnerSurfaceColor,
    double? spinnerGlassRim,
    Color? sliderThumbColor,
    Color? sliderTrackColor,
    Dim? sliderThumbSize,
    Color? checkboxColor,
    Dim? checkboxSize,
    Dim? checkboxBorderRadius,
    Color? switchActiveColor,
    Color? switchInactiveColor,
    Color? switchThumbColor,
    Dim? radioButtonRadius,
    Color? radioButtonColor,
    Color? appbarBackgroundColor,
    Dim? appbarHeight,
    Color? bottomNavbarBackgroundColor,
    Dim? bottomNavbarHeight,
    double? bottomNavbarGlassTint,
    double? bottomNavbarGlassRim,
    double? bottomNavbarGlassDroplet,
    Dim? bottomNavbarGlassBlur,
    double? bottomNavbarGlassRefraction,
    double? glassTint,
    double? glassRim,
    Dim? glassBlur,
    Dim? carouselItemExtent,
    Dim? carouselGap,
    Color? tableHeaderBackgroundColor,
    Color? tableHeaderBorderColor,
    Dim? listViewItemExtentHeight,
    Dim? listViewItemExtentWidth,
    @Deprecated(
      'Set Table.rowHoverColor instead. '
      'Will be removed in v2.0.0.',
    )
    Color? tableRowHoverColor,
    Dim? gridGap,
    Color? snackbarBackgroundColor,
    Color? snackbarForegroundColor,
    Dim? snackbarBorderRadius,
    EdgeInsets? snackbarPadding,
    Dim? snackbarOffset,
    Color? bannerBackgroundColor,
    Color? bannerForegroundColor,
    Dim? bannerBorderRadius,
    Color? bannerBorderColor,
    EdgeInsets? bannerPadding,
    Color? tooltipBackgroundColor,
    Color? tooltipTextColor,
    Dim? tooltipBorderRadius,
    Dim? tooltipFontSize,
    EdgeInsets? tooltipPadding,
    Color? popoverBackgroundColor,
    Color? popoverTextColor,
    Color? popoverBorderColor,
    Dim? popoverBorderRadius,
    EdgeInsets? popoverPadding,
    Color? cardBackgroundColor,
    Color? cardBorderColor,
    Dim? cardBorderRadius,
    Dim? cardGlassBlur,
    Color? dialogBackgroundColor,
    Dim? dialogBorderRadius,
    EdgeInsets? dialogPadding,
    Color? dialogBarrierBackgroundColor,
    Dim? dialogGlassBlur,
    Color? drawerBackgroundColor,
    Dim? drawerWidth,
    Color? drawerBarrierBackgroundColor,
    Color? bottomSheetBackgroundColor,
    Dim? bottomSheetMaxHeight,
    BorderRadiusData? bottomSheetBorderRadius,
    Color? bottomSheetBarrierBackgroundColor,
    Color? bottomSheetHandleColor,
    Dim? barrierBlur,
    Dim? appbarGlassBlur,
    Dim? spinnerGlassBlur,
    double? disabledOpacity,
    double? placeholderOpacity,
    CalendarScheme? calendar,
    CodeBlockScheme? codeBlock,
  }) => ComponentScheme(
    textMaxLines: textMaxLines ?? this.textMaxLines,
    inputHeight: inputHeight ?? this.inputHeight,
    inputTextColor: inputTextColor ?? this.inputTextColor,
    inputBorderRadius: inputBorderRadius ?? this.inputBorderRadius,
    inputBorder: inputBorder ?? this.inputBorder,
    labelColor: labelColor ?? this.labelColor,
    fontSizeInput: fontSizeInput ?? this.fontSizeInput,
    fieldBackgroundColor: fieldBackgroundColor ?? this.fieldBackgroundColor,
    // ignore: deprecated_member_use_from_same_package
    fieldHoverColor: fieldHoverColor ?? this.fieldHoverColor,
    buttonBackgroundColor: buttonBackgroundColor ?? this.buttonBackgroundColor,
    buttonColor: buttonColor ?? this.buttonColor,
    // ignore: deprecated_member_use_from_same_package
    buttonHoverBgColor: buttonHoverBgColor ?? this.buttonHoverBgColor,
    buttonHeight: buttonHeight ?? this.buttonHeight,
    buttonWidth: buttonWidth ?? this.buttonWidth,
    buttonBorderRadius: buttonBorderRadius ?? this.buttonBorderRadius,
    buttonBorder: buttonBorder ?? this.buttonBorder,
    dropdownHeight: dropdownHeight ?? this.dropdownHeight,
    dropdownWidth: dropdownWidth ?? this.dropdownWidth,
    dropdownMenuHeight: dropdownMenuHeight ?? this.dropdownMenuHeight,
    dropdownMenuBackgroundColor:
        dropdownMenuBackgroundColor ?? this.dropdownMenuBackgroundColor,
    dropdownOptionFontSize:
        dropdownOptionFontSize ?? this.dropdownOptionFontSize,
    dropdownOptionPadding: dropdownOptionPadding ?? this.dropdownOptionPadding,
    spinnerSize: spinnerSize ?? this.spinnerSize,
    spinnerBorderWidth: spinnerBorderWidth ?? this.spinnerBorderWidth,
    spinnerTrackColor: spinnerTrackColor ?? this.spinnerTrackColor,
    spinnerColor: spinnerColor ?? this.spinnerColor,
    spinnerBladeColor: spinnerBladeColor ?? this.spinnerBladeColor,
    spinnerSurfaceColor: spinnerSurfaceColor ?? this.spinnerSurfaceColor,
    spinnerGlassRim: spinnerGlassRim ?? this.spinnerGlassRim,
    sliderThumbColor: sliderThumbColor ?? this.sliderThumbColor,
    sliderTrackColor: sliderTrackColor ?? this.sliderTrackColor,
    sliderThumbSize: sliderThumbSize ?? this.sliderThumbSize,
    checkboxColor: checkboxColor ?? this.checkboxColor,
    checkboxSize: checkboxSize ?? this.checkboxSize,
    checkboxBorderRadius: checkboxBorderRadius ?? this.checkboxBorderRadius,
    switchActiveColor: switchActiveColor ?? this.switchActiveColor,
    switchInactiveColor: switchInactiveColor ?? this.switchInactiveColor,
    switchThumbColor: switchThumbColor ?? this.switchThumbColor,
    radioButtonRadius: radioButtonRadius ?? this.radioButtonRadius,
    radioButtonColor: radioButtonColor ?? this.radioButtonColor,
    appbarBackgroundColor: appbarBackgroundColor ?? this.appbarBackgroundColor,
    appbarHeight: appbarHeight ?? this.appbarHeight,
    bottomNavbarBackgroundColor:
        bottomNavbarBackgroundColor ?? this.bottomNavbarBackgroundColor,
    bottomNavbarHeight: bottomNavbarHeight ?? this.bottomNavbarHeight,
    bottomNavbarGlassTint: bottomNavbarGlassTint ?? this.bottomNavbarGlassTint,
    bottomNavbarGlassRim: bottomNavbarGlassRim ?? this.bottomNavbarGlassRim,
    bottomNavbarGlassDroplet:
        bottomNavbarGlassDroplet ?? this.bottomNavbarGlassDroplet,
    bottomNavbarGlassBlur: bottomNavbarGlassBlur ?? this.bottomNavbarGlassBlur,
    bottomNavbarGlassRefraction:
        bottomNavbarGlassRefraction ?? this.bottomNavbarGlassRefraction,
    glassTint: glassTint ?? this.glassTint,
    glassRim: glassRim ?? this.glassRim,
    glassBlur: glassBlur ?? this.glassBlur,
    carouselItemExtent: carouselItemExtent ?? this.carouselItemExtent,
    carouselGap: carouselGap ?? this.carouselGap,
    tableHeaderBackgroundColor:
        tableHeaderBackgroundColor ?? this.tableHeaderBackgroundColor,
    tableHeaderBorderColor:
        tableHeaderBorderColor ?? this.tableHeaderBorderColor,
    listViewItemExtentHeight:
        listViewItemExtentHeight ?? this.listViewItemExtentHeight,
    listViewItemExtentWidth:
        listViewItemExtentWidth ?? this.listViewItemExtentWidth,
    // ignore: deprecated_member_use_from_same_package
    tableRowHoverColor: tableRowHoverColor ?? this.tableRowHoverColor,
    gridGap: gridGap ?? this.gridGap,
    snackbarBackgroundColor:
        snackbarBackgroundColor ?? this.snackbarBackgroundColor,
    snackbarForegroundColor:
        snackbarForegroundColor ?? this.snackbarForegroundColor,
    snackbarBorderRadius: snackbarBorderRadius ?? this.snackbarBorderRadius,
    snackbarPadding: snackbarPadding ?? this.snackbarPadding,
    snackbarOffset: snackbarOffset ?? this.snackbarOffset,
    bannerBackgroundColor: bannerBackgroundColor ?? this.bannerBackgroundColor,
    bannerForegroundColor: bannerForegroundColor ?? this.bannerForegroundColor,
    bannerBorderRadius: bannerBorderRadius ?? this.bannerBorderRadius,
    bannerBorderColor: bannerBorderColor ?? this.bannerBorderColor,
    bannerPadding: bannerPadding ?? this.bannerPadding,
    tooltipBackgroundColor:
        tooltipBackgroundColor ?? this.tooltipBackgroundColor,
    tooltipTextColor: tooltipTextColor ?? this.tooltipTextColor,
    tooltipBorderRadius: tooltipBorderRadius ?? this.tooltipBorderRadius,
    tooltipFontSize: tooltipFontSize ?? this.tooltipFontSize,
    tooltipPadding: tooltipPadding ?? this.tooltipPadding,
    popoverBackgroundColor:
        popoverBackgroundColor ?? this.popoverBackgroundColor,
    popoverTextColor: popoverTextColor ?? this.popoverTextColor,
    popoverBorderColor: popoverBorderColor ?? this.popoverBorderColor,
    popoverBorderRadius: popoverBorderRadius ?? this.popoverBorderRadius,
    popoverPadding: popoverPadding ?? this.popoverPadding,
    cardBackgroundColor: cardBackgroundColor ?? this.cardBackgroundColor,
    cardBorderColor: cardBorderColor ?? this.cardBorderColor,
    cardBorderRadius: cardBorderRadius ?? this.cardBorderRadius,
    cardGlassBlur: cardGlassBlur ?? this.cardGlassBlur,
    dialogBackgroundColor: dialogBackgroundColor ?? this.dialogBackgroundColor,
    dialogBorderRadius: dialogBorderRadius ?? this.dialogBorderRadius,
    dialogPadding: dialogPadding ?? this.dialogPadding,
    dialogBarrierBackgroundColor:
        dialogBarrierBackgroundColor ?? this.dialogBarrierBackgroundColor,
    dialogGlassBlur: dialogGlassBlur ?? this.dialogGlassBlur,
    drawerBackgroundColor: drawerBackgroundColor ?? this.drawerBackgroundColor,
    drawerWidth: drawerWidth ?? this.drawerWidth,
    drawerBarrierBackgroundColor:
        drawerBarrierBackgroundColor ?? this.drawerBarrierBackgroundColor,
    bottomSheetBackgroundColor:
        bottomSheetBackgroundColor ?? this.bottomSheetBackgroundColor,
    bottomSheetMaxHeight: bottomSheetMaxHeight ?? this.bottomSheetMaxHeight,
    bottomSheetBorderRadius:
        bottomSheetBorderRadius ?? this.bottomSheetBorderRadius,
    bottomSheetBarrierBackgroundColor:
        bottomSheetBarrierBackgroundColor ??
        this.bottomSheetBarrierBackgroundColor,
    bottomSheetHandleColor:
        bottomSheetHandleColor ?? this.bottomSheetHandleColor,
    barrierBlur: barrierBlur ?? this.barrierBlur,
    appbarGlassBlur: appbarGlassBlur ?? this.appbarGlassBlur,
    spinnerGlassBlur: spinnerGlassBlur ?? this.spinnerGlassBlur,
    disabledOpacity: disabledOpacity ?? this.disabledOpacity,
    placeholderOpacity: placeholderOpacity ?? this.placeholderOpacity,
    calendar: calendar ?? this.calendar,
    codeBlock: codeBlock ?? this.codeBlock,
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ComponentScheme &&
        other.textMaxLines == textMaxLines &&
        other.inputHeight == inputHeight &&
        other.inputTextColor == inputTextColor &&
        other.inputBorderRadius == inputBorderRadius &&
        other.inputBorder == inputBorder &&
        other.labelColor == labelColor &&
        other.fontSizeInput == fontSizeInput &&
        other.fieldBackgroundColor == fieldBackgroundColor &&
        // ignore: deprecated_member_use_from_same_package
        other.fieldHoverColor == fieldHoverColor &&
        other.buttonBackgroundColor == buttonBackgroundColor &&
        other.buttonColor == buttonColor &&
        // ignore: deprecated_member_use_from_same_package
        other.buttonHoverBgColor == buttonHoverBgColor &&
        other.buttonHeight == buttonHeight &&
        other.buttonWidth == buttonWidth &&
        other.buttonBorderRadius == buttonBorderRadius &&
        other.buttonBorder == buttonBorder &&
        other.dropdownHeight == dropdownHeight &&
        other.dropdownWidth == dropdownWidth &&
        other.dropdownMenuHeight == dropdownMenuHeight &&
        other.dropdownMenuBackgroundColor == dropdownMenuBackgroundColor &&
        other.dropdownOptionFontSize == dropdownOptionFontSize &&
        other.dropdownOptionPadding == dropdownOptionPadding &&
        other.spinnerSize == spinnerSize &&
        other.spinnerBorderWidth == spinnerBorderWidth &&
        other.spinnerTrackColor == spinnerTrackColor &&
        other.spinnerColor == spinnerColor &&
        other.spinnerBladeColor == spinnerBladeColor &&
        other.spinnerSurfaceColor == spinnerSurfaceColor &&
        other.spinnerGlassRim == spinnerGlassRim &&
        other.sliderThumbColor == sliderThumbColor &&
        other.sliderTrackColor == sliderTrackColor &&
        other.sliderThumbSize == sliderThumbSize &&
        other.checkboxColor == checkboxColor &&
        other.checkboxSize == checkboxSize &&
        other.checkboxBorderRadius == checkboxBorderRadius &&
        other.switchActiveColor == switchActiveColor &&
        other.switchInactiveColor == switchInactiveColor &&
        other.switchThumbColor == switchThumbColor &&
        other.radioButtonRadius == radioButtonRadius &&
        other.radioButtonColor == radioButtonColor &&
        other.appbarBackgroundColor == appbarBackgroundColor &&
        other.appbarHeight == appbarHeight &&
        other.bottomNavbarBackgroundColor == bottomNavbarBackgroundColor &&
        other.bottomNavbarHeight == bottomNavbarHeight &&
        other.bottomNavbarGlassTint == bottomNavbarGlassTint &&
        other.bottomNavbarGlassRim == bottomNavbarGlassRim &&
        other.bottomNavbarGlassDroplet == bottomNavbarGlassDroplet &&
        other.bottomNavbarGlassBlur == bottomNavbarGlassBlur &&
        other.bottomNavbarGlassRefraction == bottomNavbarGlassRefraction &&
        other.glassTint == glassTint &&
        other.glassRim == glassRim &&
        other.glassBlur == glassBlur &&
        other.carouselItemExtent == carouselItemExtent &&
        other.carouselGap == carouselGap &&
        other.tableHeaderBackgroundColor == tableHeaderBackgroundColor &&
        other.tableHeaderBorderColor == tableHeaderBorderColor &&
        other.listViewItemExtentHeight == listViewItemExtentHeight &&
        other.listViewItemExtentWidth == listViewItemExtentWidth &&
        // ignore: deprecated_member_use_from_same_package
        other.tableRowHoverColor == tableRowHoverColor &&
        other.gridGap == gridGap &&
        other.snackbarBackgroundColor == snackbarBackgroundColor &&
        other.snackbarForegroundColor == snackbarForegroundColor &&
        other.snackbarBorderRadius == snackbarBorderRadius &&
        other.snackbarPadding == snackbarPadding &&
        other.snackbarOffset == snackbarOffset &&
        other.bannerBackgroundColor == bannerBackgroundColor &&
        other.bannerForegroundColor == bannerForegroundColor &&
        other.bannerBorderRadius == bannerBorderRadius &&
        other.bannerBorderColor == bannerBorderColor &&
        other.bannerPadding == bannerPadding &&
        other.tooltipBackgroundColor == tooltipBackgroundColor &&
        other.tooltipTextColor == tooltipTextColor &&
        other.tooltipBorderRadius == tooltipBorderRadius &&
        other.tooltipFontSize == tooltipFontSize &&
        other.tooltipPadding == tooltipPadding &&
        other.popoverBackgroundColor == popoverBackgroundColor &&
        other.popoverTextColor == popoverTextColor &&
        other.popoverBorderColor == popoverBorderColor &&
        other.popoverBorderRadius == popoverBorderRadius &&
        other.popoverPadding == popoverPadding &&
        other.cardBackgroundColor == cardBackgroundColor &&
        other.cardBorderColor == cardBorderColor &&
        other.cardBorderRadius == cardBorderRadius &&
        other.cardGlassBlur == cardGlassBlur &&
        other.dialogBackgroundColor == dialogBackgroundColor &&
        other.dialogBorderRadius == dialogBorderRadius &&
        other.dialogPadding == dialogPadding &&
        other.dialogBarrierBackgroundColor == dialogBarrierBackgroundColor &&
        other.dialogGlassBlur == dialogGlassBlur &&
        other.drawerBackgroundColor == drawerBackgroundColor &&
        other.drawerWidth == drawerWidth &&
        other.drawerBarrierBackgroundColor == drawerBarrierBackgroundColor &&
        other.bottomSheetBackgroundColor == bottomSheetBackgroundColor &&
        other.bottomSheetMaxHeight == bottomSheetMaxHeight &&
        other.bottomSheetBorderRadius == bottomSheetBorderRadius &&
        other.bottomSheetBarrierBackgroundColor ==
            bottomSheetBarrierBackgroundColor &&
        other.bottomSheetHandleColor == bottomSheetHandleColor &&
        other.barrierBlur == barrierBlur &&
        other.appbarGlassBlur == appbarGlassBlur &&
        other.spinnerGlassBlur == spinnerGlassBlur &&
        other.disabledOpacity == disabledOpacity &&
        other.placeholderOpacity == placeholderOpacity &&
        other.calendar == calendar &&
        other.codeBlock == codeBlock;
  }

  @override
  int get hashCode => Object.hashAll([
    textMaxLines,
    inputHeight,
    inputTextColor,
    inputBorderRadius,
    inputBorder,
    labelColor,
    fontSizeInput,
    fieldBackgroundColor,
    // ignore: deprecated_member_use_from_same_package
    fieldHoverColor,
    buttonBackgroundColor,
    buttonColor,
    // ignore: deprecated_member_use_from_same_package
    buttonHoverBgColor,
    buttonHeight,
    buttonWidth,
    buttonBorderRadius,
    buttonBorder,
    dropdownHeight,
    dropdownWidth,
    dropdownMenuHeight,
    dropdownMenuBackgroundColor,
    dropdownOptionFontSize,
    dropdownOptionPadding,
    spinnerSize,
    spinnerBorderWidth,
    spinnerTrackColor,
    spinnerColor,
    spinnerBladeColor,
    spinnerSurfaceColor,
    spinnerGlassRim,
    sliderThumbColor,
    sliderTrackColor,
    sliderThumbSize,
    checkboxColor,
    checkboxSize,
    checkboxBorderRadius,
    switchActiveColor,
    switchInactiveColor,
    switchThumbColor,
    radioButtonRadius,
    radioButtonColor,
    appbarBackgroundColor,
    appbarHeight,
    bottomNavbarBackgroundColor,
    bottomNavbarHeight,
    bottomNavbarGlassTint,
    bottomNavbarGlassRim,
    bottomNavbarGlassDroplet,
    bottomNavbarGlassBlur,
    bottomNavbarGlassRefraction,
    glassTint,
    glassRim,
    glassBlur,
    carouselItemExtent,
    carouselGap,
    tableHeaderBackgroundColor,
    // ignore: deprecated_member_use_from_same_package
    tableRowHoverColor,
    tableHeaderBorderColor,
    listViewItemExtentHeight,
    listViewItemExtentWidth,
    gridGap,
    snackbarBackgroundColor,
    snackbarForegroundColor,
    snackbarBorderRadius,
    snackbarPadding,
    snackbarOffset,
    bannerBackgroundColor,
    bannerForegroundColor,
    bannerBorderRadius,
    bannerBorderColor,
    bannerPadding,
    tooltipBackgroundColor,
    tooltipTextColor,
    tooltipBorderRadius,
    tooltipFontSize,
    tooltipPadding,
    popoverBackgroundColor,
    popoverTextColor,
    popoverBorderColor,
    popoverBorderRadius,
    popoverPadding,
    cardBackgroundColor,
    cardBorderColor,
    cardBorderRadius,
    cardGlassBlur,
    dialogBackgroundColor,
    dialogBorderRadius,
    dialogPadding,
    dialogBarrierBackgroundColor,
    dialogGlassBlur,
    drawerBackgroundColor,
    drawerWidth,
    drawerBarrierBackgroundColor,
    bottomSheetBackgroundColor,
    bottomSheetMaxHeight,
    bottomSheetBorderRadius,
    bottomSheetBarrierBackgroundColor,
    bottomSheetHandleColor,
    barrierBlur,
    appbarGlassBlur,
    spinnerGlassBlur,
    disabledOpacity,
    placeholderOpacity,
    calendar,
    codeBlock,
  ]);
}
