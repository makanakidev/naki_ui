part of 'theme_data.dart';

/// Theme data for light mode used in [ThemeConfig].
///
/// Allows customization of colors, typography, spacing, borders, elevation,
/// border radius, shapes, and component-specific token overrides.
class LightThemeData extends _LightModeTokens {
  /// Seed for customizing base and semantic color tokens.
  final ColorSeed? colorSeed;

  /// Seed for customizing font family, sizes, and weights.
  final TypographyScheme? typography;

  /// Seed for customizing global padding and margin spacing tokens.
  final SpacingScheme? spacing;

  /// Seed for customizing border width tokens.
  final BorderScheme? borderWidth;

  /// Seed for customizing shadow and elevation color tokens.
  final ElevationScheme? elevation;

  /// Seed for customizing radius tokens.
  final RadiusScheme? radius;

  /// Seed for customizing component-specific token overrides.
  final ComponentScheme? component;

  /// Custom CSS key-value variables to inject into light mode styles.
  final Map<String, String>? styles;

  LightThemeData({
    this.colorSeed,
    this.typography,
    this.spacing,
    this.borderWidth,
    this.elevation,
    this.radius,
    this.component,
    this.styles,
  }) : super(styles);

  /// The [tide] role, set by the theme fields that alias it.
  ///
  /// [ColorSeed.primary] alone seeds the tide palette, so each mode keeps a
  /// tone that suits it; set beside [ColorSeed.tide], it pins this colour.
  @override
  String get tideValue =>
      (colorSeed?.tide == null ? null : colorSeed?.primary?.value) ??
      colorSeed?.accent?.value ??
      colorSeed?.infoColor?.value ??
      super.tideValue;

  /// The [glyphQuiet] role, set by the theme fields that alias it.
  @override
  String get glyphQuietValue =>
      colorSeed?.secondary?.value ??
      colorSeed?.mutedColor?.value ??
      colorSeed?.subtitleColor?.value ??
      colorSeed?.hoverColor?.value ??
      super.glyphQuietValue;

  /// The [moss] role, set by the theme fields that alias it.
  @override
  String get mossValue =>
      colorSeed?.green?.value ??
      colorSeed?.successColor?.value ??
      super.mossValue;

  /// The [honey] role, set by the theme fields that alias it.
  @override
  String get honeyValue =>
      colorSeed?.yellow?.value ??
      colorSeed?.warningColor?.value ??
      super.honeyValue;

  /// The [ember] role, set by the theme fields that alias it.
  @override
  String get emberValue =>
      colorSeed?.red?.value ?? colorSeed?.errorColor?.value ?? super.emberValue;

  /// The [glyph] role, set by the theme fields that alias it.
  @override
  String get glyphValue => colorSeed?.baseTextColor?.value ?? super.glyphValue;

  /// The [glyphFaint] role, set by the theme fields that alias it.
  @override
  String get glyphFaintValue =>
      colorSeed?.placeholderColor?.value ?? super.glyphFaintValue;

  /// The [tideWashGlyph] role, set by the theme fields that alias it.
  @override
  String get tideWashGlyphValue =>
      colorSeed?.selectedItemColor?.value ??
      colorSeed?.selectedTextColor?.value ??
      super.tideWashGlyphValue;

  /// The [tideWash] role, set by the theme fields that alias it.
  @override
  String get tideWashValue =>
      colorSeed?.selectedTextBackgroundColor?.value ??
      colorSeed?.selectedItemBackgroundColor?.value ??
      colorSeed?.infoWeakColor?.value ??
      super.tideWashValue;

  /// The [ground] role, set by the theme fields that alias it.
  @override
  String get groundValue =>
      colorSeed?.backgroundColor?.value ?? super.groundValue;

  /// The [edge] role, set by the theme fields that alias it.
  @override
  String get edgeValue =>
      colorSeed?.borderColor?.value ??
      borderWidth?.borderColor?.value ??
      super.edgeValue;

  /// The [emberWash] role, set by the theme fields that alias it.
  @override
  String get emberWashValue =>
      colorSeed?.errorWeakColor?.value ?? super.emberWashValue;

  /// The [mossWash] role, set by the theme fields that alias it.
  @override
  String get mossWashValue =>
      colorSeed?.successWeakColor?.value ?? super.mossWashValue;

  /// The [honeyWash] role, set by the theme fields that alias it.
  @override
  String get honeyWashValue =>
      colorSeed?.warningWeakColor?.value ?? super.honeyWashValue;

  /// The [shoal] role, set by the theme fields that alias it.
  @override
  String get shoalValue =>
      colorSeed?.surfaceVariantColor?.value ?? super.shoalValue;

  /// The [hollow] role, set by the theme fields that alias it.
  @override
  String get hollowValue =>
      colorSeed?.surfaceMutedColor?.value ?? super.hollowValue;

  /// The [beacon] role, set by the theme fields that alias it.
  @override
  String get beaconValue =>
      colorSeed?.focusBorderColor?.value ?? super.beaconValue;

  /// The [dormantPlane] role, set by the theme fields that alias it.
  @override
  String get dormantPlaneValue =>
      colorSeed?.disabledBackgroundColor?.value ?? super.dormantPlaneValue;

  /// The [dormant] role, set by the theme fields that alias it.
  @override
  String get dormantValue =>
      colorSeed?.disabledColor?.value ?? super.dormantValue;

  /// The [liftLow] role, set by the theme fields that alias it.
  @override
  String get liftLowValue =>
      (elevation?.shadowColor == null
          ? null
          : glowShadow('3px', shadowColor)) ??
      (elevation?.smallShadowColor == null
          ? null
          : glowShadow('5px', smallShadowColor)) ??
      super.liftLowValue;

  /// The [liftMid] role, set by the theme fields that alias it.
  @override
  String get liftMidValue =>
      (elevation?.mediumShadowColor == null
          ? null
          : glowShadow('24px', mediumShadowColor)) ??
      super.liftMidValue;

  /// The [liftHigh] role, set by the theme fields that alias it.
  @override
  String get liftHighValue =>
      (elevation?.largeShadowColor == null
          ? null
          : glowShadow('36px', largeShadowColor)) ??
      super.liftHighValue;

  @override
  String get colorScheme => 'light';

  // ===========================================================================
  // Color Tokens Overrides (String Values)
  // ===========================================================================

  @override
  NakiPalette get palette => colorSeed?.palette ?? super.palette;

  @override
  String get shadowColorValue =>
      elevation?.shadowColor?.value ?? super.shadowColorValue;

  @override
  String get smallShadowColorValue =>
      elevation?.smallShadowColor?.value ?? super.smallShadowColorValue;

  @override
  String get mediumShadowColorValue =>
      elevation?.mediumShadowColor?.value ?? super.mediumShadowColorValue;

  @override
  String get largeShadowColorValue =>
      elevation?.largeShadowColor?.value ?? super.largeShadowColorValue;

  @override
  String get cardShadowValue => elevation?.cardShadow ?? super.cardShadowValue;

  @override
  String get appbarShadowValue =>
      elevation?.appbarShadow ?? super.appbarShadowValue;

  @override
  String get bottomNavbarShadowValue =>
      elevation?.bottomNavbarShadow ?? super.bottomNavbarShadowValue;

  @override
  String get bottomNavbarFloatingShadowValue =>
      elevation?.bottomNavbarFloatingShadow ??
      super.bottomNavbarFloatingShadowValue;

  @override
  String get glassShadowValue =>
      elevation?.glassShadow ?? super.glassShadowValue;

  @override
  String get cardGlassHoverShadowValue =>
      elevation?.cardGlassHoverShadow ?? super.cardGlassHoverShadowValue;

  // ===========================================================================
  // Border Tokens Overrides
  // ===========================================================================

  @override
  Token get border => borderWidth?.borderWidth != null
      ? Token(
          value:
              '${borderWidth!.borderWidth!.cssText} solid var($borderColor, ${borderColor.value})',
          name: super.border.name,
        )
      : super.border;

  @override
  Token get fieldHoverBorder => borderWidth?.fieldHoverBorderWidth != null
      ? Token(
          value:
              '${borderWidth!.fieldHoverBorderWidth!.cssText} solid var($fieldHoverColor, ${fieldHoverColor.value})',
          name: super.fieldHoverBorder.name,
        )
      : super.fieldHoverBorder;

  @override
  Token get focusBorder => borderWidth?.focusBorderWidth != null
      ? Token(
          value:
              '${borderWidth!.focusBorderWidth!.cssText} solid var($focusBorderColor, ${focusBorderColor.value})',
          name: super.focusBorder.name,
        )
      : super.focusBorder;

  @override
  Token get errorBorder => borderWidth?.errorBorderWidth != null
      ? Token(
          value:
              '${borderWidth!.errorBorderWidth!.cssText} solid var($errorColor, ${errorColor.value})',
          name: super.errorBorder.name,
        )
      : super.errorBorder;

  // ===========================================================================
  // Typography Tokens Overrides
  // ===========================================================================

  @override
  Token get fontFamily =>
      typography?.fontFamily != null && typography!.fontFamily!.isNotEmpty
      ? Token(
          value: _normaliseFontFamily(typography!.fontFamily!),
          name: super.fontFamily.name,
        )
      : super.fontFamily;

  @override
  Token get fontSizeError => typography?.fontSizeError != null
      ? Token(
          value: typography!.fontSizeError!.cssText,
          name: super.fontSizeError.name,
        )
      : super.fontSizeError;

  @override
  Token get fontSizeHint => typography?.fontSizeHint != null
      ? Token(
          value: typography!.fontSizeHint!.cssText,
          name: super.fontSizeHint.name,
        )
      : super.fontSizeHint;

  @override
  Token get fontSizeLabel => typography?.fontSizeLabel != null
      ? Token(
          value: typography!.fontSizeLabel!.cssText,
          name: super.fontSizeLabel.name,
        )
      : super.fontSizeLabel;

  @override
  Token get fontSizeSectionHeader => typography?.fontSizeSectionHeader != null
      ? Token(
          value: typography!.fontSizeSectionHeader!.cssText,
          name: super.fontSizeSectionHeader.name,
        )
      : super.fontSizeSectionHeader;

  @override
  Token get fontWeightNormal => typography?.fontWeightNormal != null
      ? Token(
          value: typography!.fontWeightNormal.toString(),
          name: super.fontWeightNormal.name,
        )
      : super.fontWeightNormal;

  @override
  Token get fontWeightMedium => typography?.fontWeightMedium != null
      ? Token(
          value: typography!.fontWeightMedium.toString(),
          name: super.fontWeightMedium.name,
        )
      : super.fontWeightMedium;

  @override
  Token get fontWeightSemiBold => typography?.fontWeightSemiBold != null
      ? Token(
          value: typography!.fontWeightSemiBold.toString(),
          name: super.fontWeightSemiBold.name,
        )
      : super.fontWeightSemiBold;

  @override
  Token get fontWeightBold => typography?.fontWeightBold != null
      ? Token(
          value: typography!.fontWeightBold.toString(),
          name: super.fontWeightBold.name,
        )
      : super.fontWeightBold;

  @override
  Token get fontWeightSectionHeader =>
      typography?.fontWeightSectionHeader != null
      ? Token(
          value: typography!.fontWeightSectionHeader.toString(),
          name: super.fontWeightSectionHeader.name,
        )
      : super.fontWeightSectionHeader;

  // ===========================================================================
  // Border Radius Tokens Overrides
  // ===========================================================================

  /// The [roundCrisp] role, set by [RadiusScheme.radiusXs].
  @override
  String get roundCrispValue =>
      radius?.radiusXs?.cssText ?? super.roundCrispValue;

  /// The [roundSoft] role, set by [RadiusScheme.radiusSm].
  @override
  String get roundSoftValue =>
      radius?.radiusSm?.cssText ?? super.roundSoftValue;

  /// The [roundCushion] role, set by [RadiusScheme.radiusLg].
  @override
  String get roundCushionValue =>
      radius?.radiusLg?.cssText ?? super.roundCushionValue;

  /// The [roundPill] role, set by [RadiusScheme.radiusFull].
  @override
  String get roundPillValue =>
      radius?.radiusFull?.cssText ?? super.roundPillValue;

  /// The [roundGentle] role, set by [RadiusScheme.radiusMd] or
  /// [RadiusScheme.shapeRadius].
  @override
  String get roundGentleValue =>
      radius?.radiusMd?.cssText ??
      radius?.shapeRadius?.cssText ??
      super.roundGentleValue;

  // ===========================================================================
  // Component Tokens Overrides
  // ===========================================================================

  @override
  Token get textMaxLines => component?.textMaxLines != null
      ? Token(
          value: component!.textMaxLines.toString(),
          name: super.textMaxLines.name,
        )
      : super.textMaxLines;

  @override
  Token get inputHeight => component?.inputHeight != null
      ? Token(
          value: component!.inputHeight!.cssText,
          name: super.inputHeight.name,
        )
      : super.inputHeight;

  @override
  String get inputTextColorValue =>
      component?.inputTextColor?.value ?? super.inputTextColorValue;

  @override
  String get labelColorValue =>
      component?.labelColor?.value ?? super.labelColorValue;

  @override
  Token get fontSizeInput => component?.fontSizeInput != null
      ? Token(
          value: component!.fontSizeInput!.cssText,
          name: super.fontSizeInput.name,
        )
      : super.fontSizeInput;

  @override
  String get fieldBackgroundColorValue =>
      component?.fieldBackgroundColor?.value ?? super.fieldBackgroundColorValue;

  @override
  String get fieldHoverColorValue =>
      component?.fieldHoverColor?.value ?? super.fieldHoverColorValue;

  @override
  String get buttonBackgroundColorValue =>
      component?.buttonBackgroundColor?.value ??
      super.buttonBackgroundColorValue;

  @override
  String get buttonForegroundColorValue =>
      component?.buttonColor?.value ?? super.buttonForegroundColorValue;

  @override
  String get buttonHoverBgColorValue =>
      component?.buttonHoverBgColor?.value ?? super.buttonHoverBgColorValue;

  @override
  Token get buttonHeight => component?.buttonHeight != null
      ? Token(
          value: component!.buttonHeight!.cssText,
          name: super.buttonHeight.name,
        )
      : super.buttonHeight;

  @override
  Token get buttonWidth => component?.buttonWidth != null
      ? Token(
          value: component!.buttonWidth!.cssText,
          name: super.buttonWidth.name,
        )
      : super.buttonWidth;

  @override
  Token get dropdownHeight => component?.dropdownHeight != null
      ? Token(
          value: component!.dropdownHeight!.cssText,
          name: super.dropdownHeight.name,
        )
      : super.dropdownHeight;

  @override
  Token get dropdownWidth => component?.dropdownWidth != null
      ? Token(
          value: component!.dropdownWidth!.cssText,
          name: super.dropdownWidth.name,
        )
      : super.dropdownWidth;

  @override
  Token get dropdownMenuHeight => component?.dropdownMenuHeight != null
      ? Token(
          value: component!.dropdownMenuHeight!.cssText,
          name: super.dropdownMenuHeight.name,
        )
      : super.dropdownMenuHeight;

  @override
  String get dropdownMenuBgColorValue =>
      component?.dropdownMenuBackgroundColor?.value ??
      super.dropdownMenuBgColorValue;

  @override
  Token get dropdownOptionFontSize => component?.dropdownOptionFontSize != null
      ? Token(
          value: component!.dropdownOptionFontSize!.cssText,
          name: super.dropdownOptionFontSize.name,
        )
      : super.dropdownOptionFontSize;

  @override
  Token get dropdownOptionPadding => component?.dropdownOptionPadding != null
      ? Token(
          value: component!.dropdownOptionPadding!.cssText,
          name: super.dropdownOptionPadding.name,
        )
      : super.dropdownOptionPadding;

  @override
  Token get fontSizeDropdownOption => component?.dropdownOptionFontSize != null
      ? Token(
          value: component!.dropdownOptionFontSize!.cssText,
          name: super.fontSizeDropdownOption.name,
        )
      : super.fontSizeDropdownOption;

  @override
  Token get spinnerSize => component?.spinnerSize != null
      ? Token(
          value: component!.spinnerSize!.cssText,
          name: super.spinnerSize.name,
        )
      : super.spinnerSize;

  @override
  Token get spinnerColor => component?.spinnerColor != null
      ? Token(
          value: component!.spinnerColor!.value,
          name: super.spinnerColor.name,
        )
      : super.spinnerColor;

  @override
  Token get spinnerBladeColor => component?.spinnerBladeColor != null
      ? Token(
          value: component!.spinnerBladeColor!.value,
          name: super.spinnerBladeColor.name,
        )
      : super.spinnerBladeColor;

  @override
  Token get spinnerBorderWidth => component?.spinnerBorderWidth != null
      ? Token(
          value: component!.spinnerBorderWidth!.cssText,
          name: super.spinnerBorderWidth.name,
        )
      : super.spinnerBorderWidth;

  @override
  String get spinnerTrackColorValue =>
      component?.spinnerTrackColor?.value ?? super.spinnerTrackColorValue;

  @override
  String get spinnerSurfaceColorValue =>
      component?.spinnerSurfaceColor?.value ?? super.spinnerSurfaceColorValue;

  @override
  String get spinnerGlassRimValue =>
      component?.spinnerGlassRim?.toPct ?? super.spinnerGlassRimValue;

  @override
  Token get spinnerGlassBlur => component?.spinnerGlassBlur != null
      ? Token(
          value: component!.spinnerGlassBlur!.cssText,
          name: super.spinnerGlassBlur.name,
        )
      : super.spinnerGlassBlur;

  @override
  String get sliderThumbColorValue =>
      component?.sliderThumbColor?.value ?? super.sliderThumbColorValue;

  @override
  String get sliderTrackColorValue =>
      component?.sliderTrackColor?.value ?? super.sliderTrackColorValue;

  @override
  Token get sliderThumbSize => component?.sliderThumbSize != null
      ? Token(
          value: component!.sliderThumbSize!.cssText,
          name: super.sliderThumbSize.name,
        )
      : super.sliderThumbSize;

  @override
  String get switchThumbColorValue =>
      component?.switchThumbColor?.value ?? super.switchThumbColorValue;

  @override
  Token get radioBtnRadius => component?.radioButtonRadius != null
      ? Token(
          value: component!.radioButtonRadius!.cssText,
          name: super.radioBtnRadius.name,
        )
      : super.radioBtnRadius;

  @override
  String get radioBtnColorValue =>
      component?.radioButtonColor?.value ?? super.radioBtnColorValue;

  @override
  String get appbarBgColorValue =>
      component?.appbarBackgroundColor?.value ?? super.appbarBgColorValue;

  @override
  Token get appbarHeight => component?.appbarHeight != null
      ? Token(
          value: component!.appbarHeight!.cssText,
          name: super.appbarHeight.name,
        )
      : super.appbarHeight;

  @override
  Token get appbarGlassBlur => component?.appbarGlassBlur != null
      ? Token(
          value: component!.appbarGlassBlur!.cssText,
          name: super.appbarGlassBlur.name,
        )
      : super.appbarGlassBlur;

  @override
  String get bottomNavbarBgColorValue =>
      component?.bottomNavbarBackgroundColor?.value ??
      super.bottomNavbarBgColorValue;

  @override
  Token get bottomNavbarHeight => component?.bottomNavbarHeight != null
      ? Token(
          value: component!.bottomNavbarHeight!.cssText,
          name: super.bottomNavbarHeight.name,
        )
      : super.bottomNavbarHeight;

  @override
  String get bottomNavbarGlassTintValue =>
      component?.bottomNavbarGlassTint?.toPct ??
      super.bottomNavbarGlassTintValue;

  @override
  String get bottomNavbarGlassRimValue =>
      component?.bottomNavbarGlassRim?.toPct ?? super.bottomNavbarGlassRimValue;

  @override
  String get bottomNavbarGlassDropletValue =>
      component?.bottomNavbarGlassDroplet?.toPct ??
      super.bottomNavbarGlassDropletValue;

  @override
  Token get bottomNavbarGlassBlur => component?.bottomNavbarGlassBlur != null
      ? Token(
          value: component!.bottomNavbarGlassBlur!.cssText,
          name: super.bottomNavbarGlassBlur.name,
        )
      : super.bottomNavbarGlassBlur;

  @override
  double get bottomNavbarGlassRefractionValue =>
      component?.bottomNavbarGlassRefraction ??
      super.bottomNavbarGlassRefractionValue;

  @override
  String get glassTintValue =>
      component?.glassTint?.toPct ?? super.glassTintValue;

  @override
  String get glassRimValue => component?.glassRim?.toPct ?? super.glassRimValue;

  @override
  Token get glassBlur => component?.glassBlur != null
      ? Token(
          value: component!.glassBlur!.cssText,
          name: super.glassBlur.name,
        )
      : super.glassBlur;

  @override
  Token get carouselItemExtent => component?.carouselItemExtent != null
      ? Token(
          value: component!.carouselItemExtent!.cssText,
          name: super.carouselItemExtent.name,
        )
      : super.carouselItemExtent;

  @override
  Token get carouselGap => component?.carouselGap != null
      ? Token(
          value: component!.carouselGap!.cssText,
          name: super.carouselGap.name,
        )
      : super.carouselGap;

  @override
  String get tableHeaderBgValue =>
      component?.tableHeaderBackgroundColor?.value ?? super.tableHeaderBgValue;

  @override
  String get tableHeaderBorderColorValue =>
      component?.tableHeaderBorderColor?.value ??
      super.tableHeaderBorderColorValue;

  @override
  String get tableRowHoverBgValue =>
      component?.tableRowHoverColor?.value ?? super.tableRowHoverBgValue;

  @override
  Token get gridGap => component?.gridGap != null
      ? Token(value: component!.gridGap!.cssText, name: super.gridGap.name)
      : super.gridGap;

  @override
  String get snackbarBgColorValue =>
      component?.snackbarBackgroundColor?.value ?? super.snackbarBgColorValue;

  @override
  String get snackbarForegroundColorValue =>
      component?.snackbarForegroundColor?.value ??
      super.snackbarForegroundColorValue;

  @override
  Token get snackbarBorderRadius => component?.snackbarBorderRadius != null
      ? Token(
          value: component!.snackbarBorderRadius!.cssText,
          name: super.snackbarBorderRadius.name,
        )
      : super.snackbarBorderRadius;

  @override
  Token get snackbarPadding => component?.snackbarPadding?.value != null
      ? Token(
          value: component!.snackbarPadding!.value!,
          name: super.snackbarPadding.name,
        )
      : super.snackbarPadding;

  @override
  Token get snackbarOffset => component?.snackbarOffset != null
      ? Token(
          value: component!.snackbarOffset!.cssText,
          name: super.snackbarOffset.name,
        )
      : super.snackbarOffset;

  @override
  String get bannerBgColorValue =>
      component?.bannerBackgroundColor?.value ?? super.bannerBgColorValue;

  @override
  String get bannerForegroundColorValue =>
      component?.bannerForegroundColor?.value ??
      super.bannerForegroundColorValue;

  @override
  Token get bannerBorderRadius => component?.bannerBorderRadius != null
      ? Token(
          value: component!.bannerBorderRadius!.cssText,
          name: super.bannerBorderRadius.name,
        )
      : super.bannerBorderRadius;

  @override
  Token get bannerPadding => component?.bannerPadding?.value != null
      ? Token(
          value: component!.bannerPadding!.value!,
          name: super.bannerPadding.name,
        )
      : super.bannerPadding;

  @override
  String get bannerBorderColorValue =>
      component?.bannerBorderColor?.value ?? super.bannerBorderColorValue;

  @override
  String get tooltipBgColorValue =>
      component?.tooltipBackgroundColor?.value ?? super.tooltipBgColorValue;

  @override
  String get tooltipTextColorValue =>
      component?.tooltipTextColor?.value ?? super.tooltipTextColorValue;

  @override
  Token get tooltipBorderRadius => component?.tooltipBorderRadius != null
      ? Token(
          value: component!.tooltipBorderRadius!.cssText,
          name: super.tooltipBorderRadius.name,
        )
      : super.tooltipBorderRadius;

  @override
  Token get tooltipPadding => component?.tooltipPadding?.value != null
      ? Token(
          value: component!.tooltipPadding!.value!,
          name: super.tooltipPadding.name,
        )
      : super.tooltipPadding;

  @override
  Token get tooltipFontSize => component?.tooltipFontSize != null
      ? Token(
          value: component!.tooltipFontSize!.cssText,
          name: super.tooltipFontSize.name,
        )
      : super.tooltipFontSize;

  @override
  String get popoverBgColorValue =>
      component?.popoverBackgroundColor?.value ?? super.popoverBgColorValue;

  @override
  String get popoverTextColorValue =>
      component?.popoverTextColor?.value ?? super.popoverTextColorValue;

  @override
  String get popoverBorderColorValue =>
      component?.popoverBorderColor?.value ?? super.popoverBorderColorValue;

  @override
  String get popoverShadowValue =>
      elevation?.popoverShadow ?? super.popoverShadowValue;

  @override
  Token get popoverBorderRadius => component?.popoverBorderRadius != null
      ? Token(
          value: component!.popoverBorderRadius!.cssText,
          name: super.popoverBorderRadius.name,
        )
      : super.popoverBorderRadius;

  @override
  Token get popoverPadding => component?.popoverPadding?.value != null
      ? Token(
          value: component!.popoverPadding!.value!,
          name: super.popoverPadding.name,
        )
      : super.popoverPadding;

  @override
  String get dialogBgColorValue =>
      component?.dialogBackgroundColor?.value ?? super.dialogBgColorValue;

  @override
  Token get dialogBorderRadius => component?.dialogBorderRadius != null
      ? Token(
          value: component!.dialogBorderRadius!.cssText,
          name: super.dialogBorderRadius.name,
        )
      : super.dialogBorderRadius;

  @override
  Token get dialogPadding => component?.dialogPadding?.value != null
      ? Token(
          value: component!.dialogPadding!.value!,
          name: super.dialogPadding.name,
        )
      : super.dialogPadding;

  @override
  String get dialogBarrierBgValue =>
      component?.dialogBarrierBackgroundColor?.value ??
      super.dialogBarrierBgValue;

  @override
  String get drawerBgColorValue =>
      component?.drawerBackgroundColor?.value ?? super.drawerBgColorValue;

  @override
  Token get drawerWidth => component?.drawerWidth != null
      ? Token(
          value: component!.drawerWidth!.cssText,
          name: super.drawerWidth.name,
        )
      : super.drawerWidth;

  @override
  String get drawerBarrierBgValue =>
      component?.drawerBarrierBackgroundColor?.value ??
      super.drawerBarrierBgValue;

  @override
  String get bottomSheetBgColorValue =>
      component?.bottomSheetBackgroundColor?.value ??
      super.bottomSheetBgColorValue;

  @override
  Token get bottomSheetMaxHeight => component?.bottomSheetMaxHeight != null
      ? Token(
          value: component!.bottomSheetMaxHeight!.cssText,
          name: super.bottomSheetMaxHeight.name,
        )
      : super.bottomSheetMaxHeight;

  @override
  Token get bottomSheetBorderRadius =>
      component?.bottomSheetBorderRadius != null
      ? Token(
          value: component!.bottomSheetBorderRadius!.value,
          name: super.bottomSheetBorderRadius.name,
        )
      : super.bottomSheetBorderRadius;

  @override
  Token get listViewItemExtentHeight =>
      component?.listViewItemExtentHeight != null
      ? Token(
          value: component!.listViewItemExtentHeight!.cssText,
          name: super.listViewItemExtentHeight.name,
        )
      : super.listViewItemExtentHeight;

  @override
  Token get listViewItemExtentWidth =>
      component?.listViewItemExtentWidth != null
      ? Token(
          value: component!.listViewItemExtentWidth!.cssText,
          name: super.listViewItemExtentWidth.name,
        )
      : super.listViewItemExtentWidth;

  @override
  String get bottomSheetBarrierBgValue =>
      component?.bottomSheetBarrierBackgroundColor?.value ??
      super.bottomSheetBarrierBgValue;

  @override
  String get bottomSheetHandleColorValue =>
      component?.bottomSheetHandleColor?.value ??
      super.bottomSheetHandleColorValue;

  @override
  Token get barrierBlur => component?.barrierBlur != null
      ? Token(
          value: component!.barrierBlur!.cssText,
          name: super.barrierBlur.name,
        )
      : super.barrierBlur;

  @override
  String get disabledOpacityValue =>
      component?.disabledOpacity?.toCleanString ?? super.disabledOpacityValue;

  @override
  Token get calendarCellSize => component?.calendar?.cellSize != null
      ? Token(
          value: component!.calendar!.cellSize!.cssText,
          name: super.calendarCellSize.name,
        )
      : super.calendarCellSize;

  @override
  Token get calendarGap => component?.calendar?.pickerGap != null
      ? Token(
          value: component!.calendar!.pickerGap!.cssText,
          name: super.calendarGap.name,
        )
      : super.calendarGap;

  @override
  Token get placeholderOpacity => component?.placeholderOpacity != null
      ? Token(
          value: component!.placeholderOpacity!.toCleanString,
          name: super.placeholderOpacity.name,
        )
      : super.placeholderOpacity;

  @override
  Token get calendarDateFontSize => component?.calendar?.dateFontSize != null
      ? Token(
          value: component!.calendar!.dateFontSize!.cssText,
          name: super.calendarDateFontSize.name,
        )
      : super.calendarDateFontSize;

  @override
  Token get calendarWeekdayFontSize =>
      component?.calendar?.weekdayFontSize != null
      ? Token(
          value: component!.calendar!.weekdayFontSize!.cssText,
          name: super.calendarWeekdayFontSize.name,
        )
      : super.calendarWeekdayFontSize;

  @override
  Token get calendarWeekdayGap => component?.calendar?.weekdayGap != null
      ? Token(
          value: component!.calendar!.weekdayGap!.cssText,
          name: super.calendarWeekdayGap.name,
        )
      : super.calendarWeekdayGap;

  @override
  Token get calendarTitleFontSize => component?.calendar?.titleFontSize != null
      ? Token(
          value: component!.calendar!.titleFontSize!.cssText,
          name: super.calendarTitleFontSize.name,
        )
      : super.calendarTitleFontSize;

  @override
  Token get calendarStepperWidth => component?.calendar?.stepperWidth != null
      ? Token(
          value: component!.calendar!.stepperWidth!.cssText,
          name: super.calendarStepperWidth.name,
        )
      : super.calendarStepperWidth;

  @override
  Token get calendarStepperHeight => component?.calendar?.stepperHeight != null
      ? Token(
          value: component!.calendar!.stepperHeight!.cssText,
          name: super.calendarStepperHeight.name,
        )
      : super.calendarStepperHeight;

  @override
  Token get calendarStepperFontSize =>
      component?.calendar?.stepperFontSize != null
      ? Token(
          value: component!.calendar!.stepperFontSize!.cssText,
          name: super.calendarStepperFontSize.name,
        )
      : super.calendarStepperFontSize;

  @override
  Token get calendarCompactCellSize =>
      component?.calendar?.compactCellSize != null
      ? Token(
          value: component!.calendar!.compactCellSize!.cssText,
          name: super.calendarCompactCellSize.name,
        )
      : super.calendarCompactCellSize;

  @override
  Token get calendarCompactDateFontSize =>
      component?.calendar?.compactDateFontSize != null
      ? Token(
          value: component!.calendar!.compactDateFontSize!.cssText,
          name: super.calendarCompactDateFontSize.name,
        )
      : super.calendarCompactDateFontSize;

  @override
  Token get calendarCompactWeekdayFontSize =>
      component?.calendar?.compactWeekdayFontSize != null
      ? Token(
          value: component!.calendar!.compactWeekdayFontSize!.cssText,
          name: super.calendarCompactWeekdayFontSize.name,
        )
      : super.calendarCompactWeekdayFontSize;

  @override
  Token get calendarCompactWeekdayGap =>
      component?.calendar?.compactWeekdayGap != null
      ? Token(
          value: component!.calendar!.compactWeekdayGap!.cssText,
          name: super.calendarCompactWeekdayGap.name,
        )
      : super.calendarCompactWeekdayGap;

  @override
  Token get calendarCompactTitleFontSize =>
      component?.calendar?.compactTitleFontSize != null
      ? Token(
          value: component!.calendar!.compactTitleFontSize!.cssText,
          name: super.calendarCompactTitleFontSize.name,
        )
      : super.calendarCompactTitleFontSize;

  @override
  Token get calendarCompactStepperHeight =>
      component?.calendar?.compactStepperHeight != null
      ? Token(
          value: component!.calendar!.compactStepperHeight!.cssText,
          name: super.calendarCompactStepperHeight.name,
        )
      : super.calendarCompactStepperHeight;

  @override
  Token get calendarCompactStepperFontSize =>
      component?.calendar?.compactStepperFontSize != null
      ? Token(
          value: component!.calendar!.compactStepperFontSize!.cssText,
          name: super.calendarCompactStepperFontSize.name,
        )
      : super.calendarCompactStepperFontSize;

  @override
  Token get codeBlockBgColor => component?.codeBlock?.backgroundColor != null
      ? Token(
          value: component!.codeBlock!.backgroundColor!.value,
          name: super.codeBlockBgColor.name,
        )
      : super.codeBlockBgColor;

  @override
  Token get codeBlockBorderRadius => component?.codeBlock?.borderRadius != null
      ? Token(
          value: component!.codeBlock!.borderRadius!.value,
          name: super.codeBlockBorderRadius.name,
        )
      : super.codeBlockBorderRadius;

  @override
  Token get codeBlockTabGroupBackgroundColor =>
      component?.codeBlock?.tabGroupBackgroundColor != null
      ? Token(
          value: component!.codeBlock!.tabGroupBackgroundColor!.value,
          name: super.codeBlockTabGroupBackgroundColor.name,
        )
      : super.codeBlockTabGroupBackgroundColor;

  @override
  Token get codeBlockTabGroupTopRadius =>
      component?.codeBlock?.tabGroupTopRadius != null
      ? Token(
          value: component!.codeBlock!.tabGroupTopRadius!.cssText,
          name: super.codeBlockTabGroupTopRadius.name,
        )
      : super.codeBlockTabGroupTopRadius;

  @override
  Token get codeBlockSelectedTabForegroundColor =>
      component?.codeBlock?.selectedTabForegroundColor != null
      ? Token(
          value: component!.codeBlock!.selectedTabForegroundColor!.value,
          name: super.codeBlockSelectedTabForegroundColor.name,
        )
      : super.codeBlockSelectedTabForegroundColor;

  @override
  Token get codeBlockSelectedTabBackgroundColor =>
      component?.codeBlock?.selectedTabBackgroundColor != null
      ? Token(
          value: component!.codeBlock!.selectedTabBackgroundColor!.value,
          name: super.codeBlockSelectedTabBackgroundColor.name,
        )
      : super.codeBlockSelectedTabBackgroundColor;

  @override
  Token get codeBlockHighlightedLineBackgroundColor =>
      component?.codeBlock?.highlightedLineBackgroundColor != null
      ? Token(
          value: component!.codeBlock!.highlightedLineBackgroundColor!.value,
          name: super.codeBlockHighlightedLineBackgroundColor.name,
        )
      : super.codeBlockHighlightedLineBackgroundColor;

  @override
  Token get codeBlockHighlightedLineBorderColor =>
      component?.codeBlock?.highlightedLineBorderColor != null
      ? Token(
          value: component!.codeBlock!.highlightedLineBorderColor!.value,
          name: super.codeBlockHighlightedLineBorderColor.name,
        )
      : super.codeBlockHighlightedLineBorderColor;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LightThemeData &&
        other.colorSeed == colorSeed &&
        other.typography == typography &&
        other.spacing == spacing &&
        other.borderWidth == borderWidth &&
        other.elevation == elevation &&
        other.radius == radius &&
        other.component == component &&
        other.styles == styles;
  }

  @override
  int get hashCode => Object.hashAll([
    colorSeed,
    typography,
    spacing,
    borderWidth,
    elevation,
    radius,
    component,
    styles,
  ]);
}
