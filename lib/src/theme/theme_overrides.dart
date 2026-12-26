part of 'theme_data.dart';

/// The token overrides of a [NakiThemeData], shared by light
/// and dark mode: each theme field sets the tokens it customises
/// on top of the mode's defaults.
mixin _ThemeOverrides on Tokens implements ThemedTokens {
  /// The theme these tokens apply.
  @override
  NakiThemeData get theme;

  /// Whether these are dark mode tokens reusing the
  /// light theme's seed.
  ///
  /// The seed then only seeds the colour families,
  /// and dark mode keeps its own tones; otherwise [ColorSeed]
  /// colours set their roles exactly.
  bool get _useLightSeed;

  /// The seed whose colours set the roles, unless [_useLightSeed].
  ColorSeed? get _roleSeed => _useLightSeed ? null : colorSeed;

  /// Seed for customizing base and semantic color tokens.
  ColorSeed? get colorSeed => theme.colorSeed;

  /// Seed for customizing font family, sizes, and weights.
  TypographyScheme? get typography => theme.typography;

  /// Seed for customizing global padding and
  /// margin spacing tokens.
  SpacingScheme? get spacing => theme.spacing;

  /// Seed for customizing border width tokens.
  BorderScheme? get borderWidth => theme.borderWidth;

  /// Seed for customizing shadow and elevation color tokens.
  ElevationScheme? get elevation => theme.elevation;

  /// Seed for customizing radius tokens.
  RadiusScheme? get radius => theme.radius;

  /// Seed for customizing component-specific token overrides.
  ComponentScheme? get component => theme.component;

  /// Component-specific token overrides grouped by component.
  ComponentSchemes? get components => theme.components;

  @override
  Map<String, String>? get customVariables => theme.variables ?? theme.styles;

  // ===========================================================================
  // Color Families Overrides
  // ===========================================================================

  /// The [tide] role, set by the theme fields that alias it.
  ///
  /// [ColorSeed.primary] is used exactly as given; without [ColorSeed.tide],
  /// it also seeds the rest of the tide palette.
  @override
  String get tideValue =>
      _roleSeed?.primary?.value ??
      _roleSeed?.accent?.value ??
      _roleSeed?.infoColor?.value ??
      super.tideValue;

  /// The [glyphQuiet] role, set by the theme fields that alias it.
  @override
  String get glyphQuietValue =>
      _roleSeed?.secondary?.value ??
      _roleSeed?.mutedColor?.value ??
      _roleSeed?.subtitleColor?.value ??
      _roleSeed?.hoverColor?.value ??
      super.glyphQuietValue;

  /// The [moss] role, set by the theme fields that alias it.
  @override
  String get mossValue =>
      _roleSeed?.green?.value ??
      _roleSeed?.successColor?.value ??
      super.mossValue;

  /// The [honey] role, set by the theme fields that alias it.
  @override
  String get honeyValue =>
      _roleSeed?.yellow?.value ??
      _roleSeed?.warningColor?.value ??
      super.honeyValue;

  /// The [ember] role, set by the theme fields that alias it.
  @override
  String get emberValue =>
      _roleSeed?.red?.value ?? _roleSeed?.errorColor?.value ?? super.emberValue;

  /// The [glyph] role, set by the theme fields that alias it.
  @override
  String get glyphValue => _roleSeed?.baseTextColor?.value ?? super.glyphValue;

  /// The [glyphFaint] role, set by the theme fields that alias it.
  @override
  String get glyphFaintValue =>
      _roleSeed?.placeholderColor?.value ?? super.glyphFaintValue;

  /// The [tideWashGlyph] role, set by the theme fields that alias it.
  @override
  String get tideWashGlyphValue =>
      _roleSeed?.selectedItemColor?.value ??
      _roleSeed?.selectedTextColor?.value ??
      super.tideWashGlyphValue;

  /// The [tideWash] role, set by the theme fields that alias it.
  @override
  String get tideWashValue =>
      _roleSeed?.selectedTextBackgroundColor?.value ??
      _roleSeed?.selectedItemBackgroundColor?.value ??
      _roleSeed?.infoWeakColor?.value ??
      super.tideWashValue;

  /// The [ground] role, set by the theme fields that alias it.
  @override
  String get groundValue =>
      _roleSeed?.backgroundColor?.value ?? super.groundValue;

  /// The [edge] role, set by the theme fields that alias it.
  @override
  String get edgeValue =>
      _roleSeed?.borderColor?.value ??
      borderWidth?.borderColor?.value ??
      super.edgeValue;

  /// The [emberWash] role, set by the theme fields that alias it.
  @override
  String get emberWashValue =>
      _roleSeed?.errorWeakColor?.value ?? super.emberWashValue;

  /// The [mossWash] role, set by the theme fields that alias it.
  @override
  String get mossWashValue =>
      _roleSeed?.successWeakColor?.value ?? super.mossWashValue;

  /// The [honeyWash] role, set by the theme fields that alias it.
  @override
  String get honeyWashValue =>
      _roleSeed?.warningWeakColor?.value ?? super.honeyWashValue;

  /// The [shoal] role, set by the theme fields that alias it.
  @override
  String get shoalValue =>
      _roleSeed?.surfaceVariantColor?.value ?? super.shoalValue;

  /// The [hollow] role, set by the theme fields that alias it.
  @override
  String get hollowValue =>
      _roleSeed?.surfaceMutedColor?.value ?? super.hollowValue;

  /// The [beacon] role, set by the theme fields that alias it.
  @override
  String get beaconValue =>
      _roleSeed?.focusBorderColor?.value ?? super.beaconValue;

  /// The [dormantPlane] role, set by the theme fields that alias it.
  @override
  String get dormantPlaneValue =>
      _roleSeed?.disabledBackgroundColor?.value ?? super.dormantPlaneValue;

  /// The [dormant] role, set by the theme fields that alias it.
  @override
  String get dormantValue =>
      _roleSeed?.disabledColor?.value ?? super.dormantValue;

  // ===========================================================================
  // Lift Values Overrides
  // ===========================================================================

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

  // ===========================================================================
  // Color Palette Override
  // ===========================================================================

  @override
  NakiPalette get palette => colorSeed?.palette ?? super.palette;

  // ===========================================================================
  // Shadows Overrides
  // ===========================================================================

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

  // ===========================================================================
  // Borders Overrides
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
  // Typography Overrides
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
  Token get faceCode =>
      typography?.codeFontFamily != null &&
          typography!.codeFontFamily!.isNotEmpty
      ? Token(
          value: _normaliseFontFamily(typography!.codeFontFamily!),
          name: super.faceCode.name,
        )
      : super.faceCode;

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
  // Border Radius Overrides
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

  Token _dimToken(Dim? value, Token fallback) => value != null
      ? Token(value: value.cssText, name: fallback.name)
      : fallback;

  Token _stringToken(String? value, Token fallback) =>
      value != null ? Token(value: value, name: fallback.name) : fallback;

  @override
  Token get textMaxLines => _stringToken(
    (components?.textMaxLines ?? component?.textMaxLines)?.toString(),
    super.textMaxLines,
  );

  @override
  Token get inputHeight => _dimToken(
    components?.input?.height ?? component?.inputHeight,
    super.inputHeight,
  );

  @override
  String get inputTextColorValue =>
      components?.input?.textColor?.value ??
      component?.inputTextColor?.value ??
      super.inputTextColorValue;

  @override
  Token get inputBorderRadius => _stringToken(
    components?.input?.borderRadius?.value ??
        component?.inputBorderRadius?.value,
    super.inputBorderRadius,
  );

  @override
  Token get inputBorder => _stringToken(
    components?.input?.border?.value ?? component?.inputBorder?.value,
    super.inputBorder,
  );

  @override
  String get labelColorValue =>
      components?.input?.labelColor?.value ??
      component?.labelColor?.value ??
      super.labelColorValue;

  @override
  Token get fontSizeInput => _dimToken(
    components?.input?.fontSize ?? component?.fontSizeInput,
    super.fontSizeInput,
  );

  @override
  String get fieldBackgroundColorValue =>
      components?.input?.backgroundColor?.value ??
      component?.fieldBackgroundColor?.value ??
      super.fieldBackgroundColorValue;

  @override
  String get buttonBackgroundColorValue =>
      components?.button?.backgroundColor?.value ??
      component?.buttonBackgroundColor?.value ??
      super.buttonBackgroundColorValue;

  @override
  String get buttonForegroundColorValue =>
      components?.button?.foregroundColor?.value ??
      component?.buttonColor?.value ??
      super.buttonForegroundColorValue;

  @override
  Token get buttonHeight => _dimToken(
    components?.button?.height ?? component?.buttonHeight,
    super.buttonHeight,
  );

  @override
  Token get buttonWidth => _dimToken(
    components?.button?.width ?? component?.buttonWidth,
    super.buttonWidth,
  );

  @override
  Token get buttonBorderRadius => _stringToken(
    components?.button?.borderRadius?.value ??
        component?.buttonBorderRadius?.value,
    super.buttonBorderRadius,
  );

  @override
  Token get buttonBorder => _stringToken(
    components?.button?.border?.value ?? component?.buttonBorder?.value,
    super.buttonBorder,
  );

  @override
  Token get dropdownHeight => _dimToken(
    components?.dropdown?.height ?? component?.dropdownHeight,
    super.dropdownHeight,
  );

  @override
  Token get dropdownWidth => _dimToken(
    components?.dropdown?.width ?? component?.dropdownWidth,
    super.dropdownWidth,
  );

  @override
  Token get dropdownMenuHeight => _dimToken(
    components?.dropdown?.menuHeight ?? component?.dropdownMenuHeight,
    super.dropdownMenuHeight,
  );

  @override
  String get dropdownMenuBgColorValue =>
      components?.dropdown?.menuBackgroundColor?.value ??
      component?.dropdownMenuBackgroundColor?.value ??
      super.dropdownMenuBgColorValue;

  @override
  Token get dropdownOptionFontSize => _dimToken(
    components?.dropdown?.optionFontSize ?? component?.dropdownOptionFontSize,
    super.dropdownOptionFontSize,
  );

  @override
  Token get dropdownOptionPadding => _dimToken(
    components?.dropdown?.optionPadding ?? component?.dropdownOptionPadding,
    super.dropdownOptionPadding,
  );

  @override
  Token get spinnerSize => _dimToken(
    components?.spinner?.size ?? component?.spinnerSize,
    super.spinnerSize,
  );

  @override
  Token get spinnerColor => _stringToken(
    components?.spinner?.color?.value ?? component?.spinnerColor?.value,
    super.spinnerColor,
  );

  @override
  Token get spinnerBladeColor => _stringToken(
    components?.spinner?.bladeColor?.value ??
        component?.spinnerBladeColor?.value,
    super.spinnerBladeColor,
  );

  @override
  Token get spinnerBorderWidth => _dimToken(
    components?.spinner?.borderWidth ?? component?.spinnerBorderWidth,
    super.spinnerBorderWidth,
  );

  @override
  String get spinnerTrackColorValue =>
      components?.spinner?.trackColor?.value ??
      component?.spinnerTrackColor?.value ??
      super.spinnerTrackColorValue;

  @override
  String get spinnerSurfaceColorValue =>
      components?.spinner?.surfaceColor?.value ??
      component?.spinnerSurfaceColor?.value ??
      super.spinnerSurfaceColorValue;

  @override
  String get spinnerGlassRimValue =>
      components?.spinner?.glassRim?.toPct ??
      component?.spinnerGlassRim?.toPct ??
      super.spinnerGlassRimValue;

  @override
  Token get spinnerGlassBlur => _dimToken(
    components?.spinner?.glassBlur ?? component?.spinnerGlassBlur,
    super.spinnerGlassBlur,
  );

  @override
  String get sliderThumbColorValue =>
      components?.slider?.thumbColor?.value ??
      component?.sliderThumbColor?.value ??
      super.sliderThumbColorValue;

  @override
  String get sliderTrackColorValue =>
      components?.slider?.trackColor?.value ??
      component?.sliderTrackColor?.value ??
      super.sliderTrackColorValue;

  @override
  Token get sliderThumbSize => _dimToken(
    components?.slider?.thumbSize ?? component?.sliderThumbSize,
    super.sliderThumbSize,
  );

  @override
  String? get sliderFillValue =>
      components?.slider?.fillGradient?.cssText ??
      components?.slider?.fillColor?.value ??
      super.sliderFillValue;

  @override
  String get switchThumbColorValue =>
      components?.switchBox?.thumbColor?.value ??
      component?.switchThumbColor?.value ??
      super.switchThumbColorValue;

  @override
  Token get switchHeight =>
      _dimToken(components?.switchBox?.height, super.switchHeight);

  @override
  String get checkboxColorValue =>
      components?.checkbox?.color?.value ??
      component?.checkboxColor?.value ??
      super.checkboxColorValue;

  @override
  Token get checkboxSize => _dimToken(
    components?.checkbox?.size ?? component?.checkboxSize,
    super.checkboxSize,
  );

  @override
  Token get checkboxBorderRadius => _stringToken(
    components?.checkbox?.borderRadius?.value ??
        component?.checkboxBorderRadius?.cssText,
    super.checkboxBorderRadius,
  );

  @override
  String get switchActiveColorValue =>
      components?.switchBox?.activeColor?.value ??
      component?.switchActiveColor?.value ??
      super.switchActiveColorValue;

  @override
  String get switchInactiveColorValue =>
      components?.switchBox?.inactiveColor?.value ??
      component?.switchInactiveColor?.value ??
      super.switchInactiveColorValue;

  @override
  Token get radioBtnRadius => _dimToken(
    components?.radioButton?.radius ?? component?.radioButtonRadius,
    super.radioBtnRadius,
  );

  @override
  String get radioBtnColorValue =>
      components?.radioButton?.color?.value ??
      component?.radioButtonColor?.value ??
      super.radioBtnColorValue;

  @override
  String get appbarBgColorValue =>
      components?.appBar?.backgroundColor?.value ??
      component?.appbarBackgroundColor?.value ??
      super.appbarBgColorValue;

  @override
  Token get appbarHeight => _dimToken(
    components?.appBar?.height ?? component?.appbarHeight,
    super.appbarHeight,
  );

  @override
  Token get appbarGlassBlur => _dimToken(
    components?.appBar?.glassBlur ?? component?.appbarGlassBlur,
    super.appbarGlassBlur,
  );

  @override
  String get bottomNavbarBgColorValue =>
      components?.bottomNavigationBar?.backgroundColor?.value ??
      component?.bottomNavbarBackgroundColor?.value ??
      super.bottomNavbarBgColorValue;

  @override
  Token get bottomNavbarHeight => _dimToken(
    components?.bottomNavigationBar?.height ?? component?.bottomNavbarHeight,
    super.bottomNavbarHeight,
  );

  @override
  String get bottomNavbarGlassTintValue =>
      components?.bottomNavigationBar?.glassTint?.toPct ??
      component?.bottomNavbarGlassTint?.toPct ??
      super.bottomNavbarGlassTintValue;

  @override
  String get bottomNavbarGlassRimValue =>
      components?.bottomNavigationBar?.glassRim?.toPct ??
      component?.bottomNavbarGlassRim?.toPct ??
      super.bottomNavbarGlassRimValue;

  @override
  String get bottomNavbarGlassDropletValue =>
      components?.bottomNavigationBar?.glassDroplet?.toPct ??
      component?.bottomNavbarGlassDroplet?.toPct ??
      super.bottomNavbarGlassDropletValue;

  @override
  Token get bottomNavbarGlassBlur => _dimToken(
    components?.bottomNavigationBar?.glassBlur ??
        component?.bottomNavbarGlassBlur,
    super.bottomNavbarGlassBlur,
  );

  @override
  double get bottomNavbarGlassRefractionValue =>
      components?.bottomNavigationBar?.glassRefraction ??
      component?.bottomNavbarGlassRefraction ??
      super.bottomNavbarGlassRefractionValue;

  @override
  String get glassTintValue =>
      components?.glassTint?.toPct ??
      component?.glassTint?.toPct ??
      super.glassTintValue;

  @override
  String get glassRimValue =>
      components?.glassRim?.toPct ??
      component?.glassRim?.toPct ??
      super.glassRimValue;

  @override
  Token get glassBlur => _dimToken(
    components?.glassBlur ?? component?.glassBlur,
    super.glassBlur,
  );

  @override
  Token get carouselItemExtent => _dimToken(
    components?.carouselView?.itemExtent ?? component?.carouselItemExtent,
    super.carouselItemExtent,
  );

  @override
  Token get carouselGap => _dimToken(
    components?.carouselView?.gap ?? component?.carouselGap,
    super.carouselGap,
  );

  @override
  String get tableHeaderBgValue =>
      components?.table?.headerBackgroundColor?.value ??
      component?.tableHeaderBackgroundColor?.value ??
      super.tableHeaderBgValue;

  @override
  String get tableHeaderBorderColorValue =>
      components?.table?.headerBorderColor?.value ??
      component?.tableHeaderBorderColor?.value ??
      super.tableHeaderBorderColorValue;

  @override
  Token get gridGap => _dimToken(
    components?.gridGap ?? component?.gridGap,
    super.gridGap,
  );

  @override
  String get snackbarBgColorValue =>
      components?.snackbar?.backgroundColor?.value ??
      component?.snackbarBackgroundColor?.value ??
      super.snackbarBgColorValue;

  @override
  String get snackbarForegroundColorValue =>
      components?.snackbar?.foregroundColor?.value ??
      component?.snackbarForegroundColor?.value ??
      super.snackbarForegroundColorValue;

  @override
  Token get snackbarBorderRadius => _stringToken(
    components?.snackbar?.borderRadius?.value ??
        component?.snackbarBorderRadius?.cssText,
    super.snackbarBorderRadius,
  );

  @override
  Token get snackbarPadding => _stringToken(
    components?.snackbar?.padding?.value ?? component?.snackbarPadding?.value,
    super.snackbarPadding,
  );

  @override
  Token get snackbarOffset => _stringToken(
    components?.snackbar?.offset?.toPx ?? component?.snackbarOffset?.cssText,
    super.snackbarOffset,
  );

  @override
  String get bannerBgColorValue =>
      components?.banner?.backgroundColor?.value ??
      component?.bannerBackgroundColor?.value ??
      super.bannerBgColorValue;

  @override
  String get bannerForegroundColorValue =>
      components?.banner?.foregroundColor?.value ??
      component?.bannerForegroundColor?.value ??
      super.bannerForegroundColorValue;

  @override
  Token get bannerBorderRadius => _stringToken(
    components?.banner?.borderRadius?.value ??
        component?.bannerBorderRadius?.cssText,
    super.bannerBorderRadius,
  );

  @override
  Token get bannerPadding => _stringToken(
    components?.banner?.padding?.value ?? component?.bannerPadding?.value,
    super.bannerPadding,
  );

  @override
  String get bannerBorderColorValue =>
      components?.banner?.borderColor?.value ??
      component?.bannerBorderColor?.value ??
      super.bannerBorderColorValue;

  @override
  String get tooltipBgColorValue =>
      components?.tooltip?.backgroundColor?.value ??
      component?.tooltipBackgroundColor?.value ??
      super.tooltipBgColorValue;

  @override
  String get tooltipTextColorValue =>
      components?.tooltip?.textColor?.value ??
      component?.tooltipTextColor?.value ??
      super.tooltipTextColorValue;

  @override
  Token get tooltipBorderRadius => _stringToken(
    components?.tooltip?.borderRadius?.value ??
        component?.tooltipBorderRadius?.cssText,
    super.tooltipBorderRadius,
  );

  @override
  Token get tooltipPadding => _stringToken(
    components?.tooltip?.padding?.value ?? component?.tooltipPadding?.value,
    super.tooltipPadding,
  );

  @override
  Token get tooltipFontSize => _dimToken(
    components?.tooltip?.fontSize ?? component?.tooltipFontSize,
    super.tooltipFontSize,
  );

  @override
  String get popoverBgColorValue =>
      components?.popover?.backgroundColor?.value ??
      component?.popoverBackgroundColor?.value ??
      super.popoverBgColorValue;

  @override
  String get popoverTextColorValue =>
      components?.popover?.textColor?.value ??
      component?.popoverTextColor?.value ??
      super.popoverTextColorValue;

  @override
  String get popoverBorderColorValue =>
      components?.popover?.borderColor?.value ??
      component?.popoverBorderColor?.value ??
      super.popoverBorderColorValue;

  @override
  String get popoverShadowValue =>
      elevation?.popoverShadow ?? super.popoverShadowValue;

  @override
  Token get popoverBorderRadius => _stringToken(
    components?.popover?.borderRadius?.value ??
        component?.popoverBorderRadius?.cssText,
    super.popoverBorderRadius,
  );

  @override
  Token get popoverPadding => _stringToken(
    components?.popover?.padding?.value ?? component?.popoverPadding?.value,
    super.popoverPadding,
  );

  @override
  String get cardBgColorValue =>
      components?.card?.backgroundColor?.value ??
      component?.cardBackgroundColor?.value ??
      super.cardBgColorValue;

  @override
  String get cardBorderColorValue =>
      components?.card?.borderColor?.value ??
      component?.cardBorderColor?.value ??
      super.cardBorderColorValue;

  @override
  Token get cardBorderRadius => _stringToken(
    components?.card?.borderRadius?.value ??
        component?.cardBorderRadius?.cssText,
    super.cardBorderRadius,
  );

  @override
  Token get cardGlassBlur => _dimToken(
    components?.card?.glassBlur ?? component?.cardGlassBlur,
    super.cardGlassBlur,
  );

  @override
  String? get cardGlassTintValue =>
      components?.card?.glassTint?.toPct ?? super.cardGlassTintValue;

  @override
  String get dialogBgColorValue =>
      components?.dialog?.backgroundColor?.value ??
      component?.dialogBackgroundColor?.value ??
      super.dialogBgColorValue;

  @override
  Token get dialogBorderRadius => _stringToken(
    components?.dialog?.borderRadius?.value ??
        component?.dialogBorderRadius?.cssText,
    super.dialogBorderRadius,
  );

  @override
  Token get dialogPadding => _stringToken(
    components?.dialog?.padding?.value ?? component?.dialogPadding?.value,
    super.dialogPadding,
  );

  @override
  String get dialogBarrierBgValue =>
      components?.dialog?.barrierColor?.value ??
      component?.dialogBarrierBackgroundColor?.value ??
      super.dialogBarrierBgValue;

  @override
  Token get dialogGlassBlur => _dimToken(
    components?.dialog?.glassBlur ?? component?.dialogGlassBlur,
    super.dialogGlassBlur,
  );

  @override
  String get drawerBgColorValue =>
      components?.drawer?.backgroundColor?.value ??
      component?.drawerBackgroundColor?.value ??
      super.drawerBgColorValue;

  @override
  Token get drawerWidth => _dimToken(
    components?.drawer?.width ?? component?.drawerWidth,
    super.drawerWidth,
  );

  @override
  String get drawerBarrierBgValue =>
      components?.drawer?.barrierColor?.value ??
      component?.drawerBarrierBackgroundColor?.value ??
      super.drawerBarrierBgValue;

  @override
  String get bottomSheetBgColorValue =>
      components?.bottomSheet?.backgroundColor?.value ??
      component?.bottomSheetBackgroundColor?.value ??
      super.bottomSheetBgColorValue;

  @override
  Token get bottomSheetMaxHeight => _dimToken(
    components?.bottomSheet?.maxHeight ?? component?.bottomSheetMaxHeight,
    super.bottomSheetMaxHeight,
  );

  @override
  Token get bottomSheetBorderRadius => _stringToken(
    components?.bottomSheet?.borderRadius?.value ??
        component?.bottomSheetBorderRadius?.value,
    super.bottomSheetBorderRadius,
  );

  @override
  Token get listViewItemExtentHeight => _dimToken(
    components?.listView?.itemExtentHeight ??
        component?.listViewItemExtentHeight,
    super.listViewItemExtentHeight,
  );

  @override
  Token get listViewItemExtentWidth => _dimToken(
    components?.listView?.itemExtentWidth ?? component?.listViewItemExtentWidth,
    super.listViewItemExtentWidth,
  );

  @override
  String get bottomSheetBarrierBgValue =>
      components?.bottomSheet?.barrierColor?.value ??
      component?.bottomSheetBarrierBackgroundColor?.value ??
      super.bottomSheetBarrierBgValue;

  @override
  String get bottomSheetHandleColorValue =>
      components?.bottomSheet?.handleColor?.value ??
      component?.bottomSheetHandleColor?.value ??
      super.bottomSheetHandleColorValue;

  @override
  Token get barrierBlur => _dimToken(
    components?.barrierBlur ?? component?.barrierBlur,
    super.barrierBlur,
  );

  @override
  String get disabledOpacityValue =>
      components?.disabledOpacity?.toCleanString ??
      component?.disabledOpacity?.toCleanString ??
      super.disabledOpacityValue;

  @override
  Token get calendarCellSize => _dimToken(
    components?.calendar?.cellSize ?? component?.calendar?.cellSize,
    super.calendarCellSize,
  );

  @override
  Token get calendarGap => _dimToken(
    components?.calendar?.pickerGap ?? component?.calendar?.pickerGap,
    super.calendarGap,
  );

  @override
  Token get placeholderOpacity => _stringToken(
    components?.input?.placeholderOpacity?.toCleanString ??
        component?.placeholderOpacity?.toCleanString,
    super.placeholderOpacity,
  );

  @override
  Token get calendarDateFontSize => _dimToken(
    components?.calendar?.dateFontSize ?? component?.calendar?.dateFontSize,
    super.calendarDateFontSize,
  );

  @override
  Token get calendarWeekdayFontSize => _dimToken(
    components?.calendar?.weekdayFontSize ??
        component?.calendar?.weekdayFontSize,
    super.calendarWeekdayFontSize,
  );

  @override
  Token get calendarWeekdayGap => _dimToken(
    components?.calendar?.weekdayGap ?? component?.calendar?.weekdayGap,
    super.calendarWeekdayGap,
  );

  @override
  Token get calendarTitleFontSize => _dimToken(
    components?.calendar?.titleFontSize ?? component?.calendar?.titleFontSize,
    super.calendarTitleFontSize,
  );

  @override
  Token get calendarStepperWidth => _dimToken(
    components?.calendar?.stepperWidth ?? component?.calendar?.stepperWidth,
    super.calendarStepperWidth,
  );

  @override
  Token get calendarStepperHeight => _dimToken(
    components?.calendar?.stepperHeight ?? component?.calendar?.stepperHeight,
    super.calendarStepperHeight,
  );

  @override
  Token get calendarStepperFontSize => _dimToken(
    components?.calendar?.stepperFontSize ??
        component?.calendar?.stepperFontSize,
    super.calendarStepperFontSize,
  );

  @override
  Token get calendarCompactCellSize => _dimToken(
    components?.calendar?.compactCellSize ??
        component?.calendar?.compactCellSize,
    super.calendarCompactCellSize,
  );

  @override
  Token get calendarCompactDateFontSize => _dimToken(
    components?.calendar?.compactDateFontSize ??
        component?.calendar?.compactDateFontSize,
    super.calendarCompactDateFontSize,
  );

  @override
  Token get calendarCompactWeekdayFontSize => _dimToken(
    components?.calendar?.compactWeekdayFontSize ??
        component?.calendar?.compactWeekdayFontSize,
    super.calendarCompactWeekdayFontSize,
  );

  @override
  Token get calendarCompactWeekdayGap => _dimToken(
    components?.calendar?.compactWeekdayGap ??
        component?.calendar?.compactWeekdayGap,
    super.calendarCompactWeekdayGap,
  );

  @override
  Token get calendarCompactTitleFontSize => _dimToken(
    components?.calendar?.compactTitleFontSize ??
        component?.calendar?.compactTitleFontSize,
    super.calendarCompactTitleFontSize,
  );

  @override
  Token get calendarCompactStepperHeight => _dimToken(
    components?.calendar?.compactStepperHeight ??
        component?.calendar?.compactStepperHeight,
    super.calendarCompactStepperHeight,
  );

  @override
  Token get calendarCompactStepperFontSize => _dimToken(
    components?.calendar?.compactStepperFontSize ??
        component?.calendar?.compactStepperFontSize,
    super.calendarCompactStepperFontSize,
  );

  @override
  Token get codeBlockBgColor => _stringToken(
    components?.codeBlock?.backgroundColor?.value ??
        component?.codeBlock?.backgroundColor?.value,
    super.codeBlockBgColor,
  );

  @override
  Token get codeBlockBorderRadius => _stringToken(
    components?.codeBlock?.borderRadius?.value ??
        component?.codeBlock?.borderRadius?.value,
    super.codeBlockBorderRadius,
  );

  @override
  Token get codeBlockTabGroupBackgroundColor => _stringToken(
    components?.codeBlock?.tabGroupBackgroundColor?.value ??
        component?.codeBlock?.tabGroupBackgroundColor?.value,
    super.codeBlockTabGroupBackgroundColor,
  );

  @override
  Token get codeBlockTabGroupTopRadius => _dimToken(
    components?.codeBlock?.tabGroupTopRadius ??
        component?.codeBlock?.tabGroupTopRadius ??
        (components?.codeBlock?.borderRadius ??
                component?.codeBlock?.borderRadius)
            ?.topLeft,
    super.codeBlockTabGroupTopRadius,
  );

  @override
  Token get codeBlockSelectedTabForegroundColor => _stringToken(
    components?.codeBlock?.selectedTabForegroundColor?.value ??
        component?.codeBlock?.selectedTabForegroundColor?.value,
    super.codeBlockSelectedTabForegroundColor,
  );

  @override
  Token get codeBlockSelectedTabBackgroundColor => _stringToken(
    components?.codeBlock?.selectedTabBackgroundColor?.value ??
        component?.codeBlock?.selectedTabBackgroundColor?.value,
    super.codeBlockSelectedTabBackgroundColor,
  );

  @override
  Token get codeBlockHighlightedLineBackgroundColor => _stringToken(
    components?.codeBlock?.highlightedLineBackgroundColor?.value ??
        component?.codeBlock?.highlightedLineBackgroundColor?.value,
    super.codeBlockHighlightedLineBackgroundColor,
  );

  @override
  Token get codeBlockHighlightedLineBorderColor => _stringToken(
    components?.codeBlock?.highlightedLineBorderColor?.value ??
        component?.codeBlock?.highlightedLineBorderColor?.value,
    super.codeBlockHighlightedLineBorderColor,
  );

  @override
  String? get codeBlockFontSizeValue =>
      components?.codeBlock?.fontSize?.cssText ?? super.codeBlockFontSizeValue;
}
