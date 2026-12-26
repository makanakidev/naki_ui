part of 'index.dart';

/// Extension on [BuildContext] for accessing Naki
/// theme state and properties.
extension ContextExtension on BuildContext {
  /// Toggles between dark, light and system theme modes.
  ///
  /// The component where this method is used must be a descendant of
  /// [NakiThemeProvider], otherwise this operation will silently fail.
  void toggleTheme() => NakiThemeProvider.toggleMode(this);

  /// Sets the global theme to the provided [mode].
  ///
  /// The component where this method is used must be a descendant of
  /// [NakiThemeProvider], otherwise this operation will silently fail.
  void setTheme(ThemeMode mode) => NakiThemeProvider.setMode(this, mode);

  /// Returns the active theme mode for this context.
  ///
  /// Defaults to [ThemeMode.system] if no [NakiThemeProvider] ancestor is found.
  ThemeMode get themeMode => NakiThemeProvider.modeOf(this);

  /// Returns the brightness of the active theme relative to this context,
  /// otherwise `null` if no [NakiThemeProvider] ancestor is found.
  Brightness? get brightness => NakiThemeProvider.brightnessOf(this);

  /// Returns the design tokens for the active theme in this context.
  ///
  /// Defaults to global tokens if no [NakiThemeProvider] ancestor is found.
  Tokens get themeTokens => NakiThemeProvider.tokensOf(this);

  // /////////////////////
  // COLOUR ROLES
  // /////////////////////

  // Planes

  /// Plane for the page.
  Color get groundColor => themeTokens.ground.color!;

  /// Plane for cards, fields and sheets.
  Color get paneColor => themeTokens.pane.color!;

  /// Plane for menus, popovers and dialogs, which sit on a lift.
  Color get floatColor => themeTokens.float.color!;

  /// Plane for recessed areas: code, tab strips, table headers and
  /// filled cards.
  Color get hollowColor => themeTokens.hollow.color!;

  /// Plane that stands out from [ground] and [pane] more than [hollow].
  Color get shoalColor => themeTokens.shoal.color!;

  /// Plane in the opposite mode, under tooltips and snackbars.
  Color get flipColor => themeTokens.flip.color!;

  // Glyphs and edges

  /// Glyph colour for body text and headings.
  Color get glyphColor => themeTokens.glyph.color!;

  /// Glyph colour for supporting text, labels and icons.
  Color get glyphQuietColor => themeTokens.glyphQuiet.color!;

  /// Glyph colour for placeholders and line numbers.
  Color get glyphFaintColor => themeTokens.glyphFaint.color!;

  /// Glyph colour for text and icons on [flip].
  Color get glyphFlipColor => themeTokens.glyphFlip.color!;

  /// Edge colour for outlines that must be seen, such as fields and
  /// checkboxes.
  Color get edgeColor => themeTokens.edge.color!;

  /// Edge colour for dividers, card borders and table lines.
  Color get seamColor => themeTokens.seam.color!;

  // Tide, the brand

  /// Solid colour of the brand: filled buttons, links and selection.
  Color get tideColor => themeTokens.tide.color!;

  /// Text and icons on [tide].
  Color get tideGlyphColor => themeTokens.tideGlyph.color!;

  /// Soft tint of [tide] for tonal backgrounds.
  Color get tideWashColor => themeTokens.tideWash.color!;

  /// Text and icons on [tideWash].
  Color get tideWashGlyphColor => themeTokens.tideWashGlyph.color!;

  // Ember, danger

  /// Solid colour of danger: errors and destructive actions.
  Color get emberColor => themeTokens.ember.color!;

  /// Text and icons on [ember].
  Color get emberGlyphColor => themeTokens.emberGlyph.color!;

  /// Soft tint of [ember] for tonal backgrounds.
  Color get emberWashColor => themeTokens.emberWash.color!;

  /// Text and icons on [emberWash].
  Color get emberWashGlyphColor => themeTokens.emberWashGlyph.color!;

  // Moss, success

  /// Solid colour of success.
  Color get mossColor => themeTokens.moss.color!;

  /// Text and icons on [moss].
  Color get mossGlyphColor => themeTokens.mossGlyph.color!;

  /// Soft tint of [moss] for tonal backgrounds.
  Color get mossWashColor => themeTokens.mossWash.color!;

  /// Text and icons on [mossWash].
  Color get mossWashGlyphColor => themeTokens.mossWashGlyph.color!;

  // Honey, warning

  /// Solid colour of warning.
  Color get honeyColor => themeTokens.honey.color!;

  /// Text and icons on [honey].
  Color get honeyGlyphColor => themeTokens.honeyGlyph.color!;

  /// Soft tint of [honey] for tonal backgrounds.
  Color get honeyWashColor => themeTokens.honeyWash.color!;

  /// Text and icons on [honeyWash].
  Color get honeyWashGlyphColor => themeTokens.honeyWashGlyph.color!;

  // States

  /// Focus border colour; focus stays opt-in.
  Color get beaconColor => themeTokens.beacon.color!;

  /// Modal barrier colour.
  Color get veilColor => themeTokens.veil.color!;

  /// Glyph colour of disabled components.
  Color get dormantColor => themeTokens.dormant.color!;

  /// Container colour of disabled components.
  Color get dormantPlaneColor => themeTokens.dormantPlane.color!;

  // Brand Colors

  /// Primary color.
  Color get primaryColor => themeTokens.primaryColor.color!;

  /// Secondary color.
  Color get secondaryColor => themeTokens.secondaryColor.color!;

  /// Accent color.
  Color get accentColor => themeTokens.accentColor.color!;

  // Base Accent Colors

  /// Green accent color.
  Color get green => themeTokens.green.color!;

  /// Yellow accent color.
  Color get yellow => themeTokens.yellow.color!;

  /// Red accent/danger color.
  Color get red => themeTokens.red.color!;

  // Text & Background Colors

  /// Default text color.
  Color get textColor => themeTokens.baseTextColor.color!;

  /// Default text placeholder color.
  Color get placeholderColor => themeTokens.placeholderColor.color!;

  /// Muted background/foreground color.
  Color get mutedColor => themeTokens.mutedColor.color!;

  /// Subtitle or secondary text color.
  Color get subtitleColor => themeTokens.subtitleColor.color!;

  // Selection Colors

  /// Selected item color.
  Color get selectedItemColor => themeTokens.selectedItemColor.color!;

  /// Selected text background color.
  Color get selectedTextBgColor => themeTokens.selectedTextBgColor.color!;

  /// Selected text color.
  Color get selectedTextColor => themeTokens.selectedTextColor.color!;

  /// Selected item background color.
  Color get selectedItemBgColor => themeTokens.selectedItemBgColor.color!;

  // Surface & Background Colors

  /// Root background color.
  Color get backgroundColor => themeTokens.backgroundColor.color!;

  /// Secondary surface background color variation.
  Color get surfaceVariantColor => themeTokens.surfaceVariantColor.color!;

  /// Muted background color for container surfaces.
  Color get surfaceMutedColor => themeTokens.surfaceMutedColor.color!;

  // Border & Status Colors

  /// Default border color.
  Color get borderColor => themeTokens.borderColor.color!;

  /// Error state color.
  Color get errorColor => themeTokens.errorColor.color!;

  /// Success state color.
  Color get successColor => themeTokens.successColor.color!;

  /// Warning state color.
  Color get warningColor => themeTokens.warningColor.color!;

  /// Info state color.
  Color get infoColor => themeTokens.infoColor.color!;

  // Weak Callout Colors

  /// Weak background color for error callouts.
  Color get errorWeakColor => themeTokens.errorWeakColor.color!;

  /// Weak background color for success callouts.
  Color get successWeakColor => themeTokens.successWeakColor.color!;

  /// Weak background color for warning callouts.
  Color get warningWeakColor => themeTokens.warningWeakColor.color!;

  /// Weak background color for info callouts.
  Color get infoWeakColor => themeTokens.infoWeakColor.color!;

  // Shadow Colors

  /// Shadow overlay color.
  Color get shadowColor => themeTokens.shadowColor.color!;

  /// Small shadow overlay color.
  Color get smallShadowColor => themeTokens.smallShadowColor.color!;

  /// Medium shadow overlay color.
  Color get mediumShadowColor => themeTokens.mediumShadowColor.color!;

  /// Large shadow overlay color.
  Color get largeShadowColor => themeTokens.largeShadowColor.color!;

  // Interactive & State Component Colors

  /// The hollow role, formerly the default button hover background.
  @Deprecated(
    'Set Button.hoverColor instead. Will be removed in 2.0.',
  )
  Color get buttonHoverColor => themeTokens.hollow.color!;

  /// The glyph-quiet role, formerly the component hover color.
  @Deprecated(
    'Set the component\'s own hover color instead. '
    'Will be removed in 2.0.',
  )
  Color get hoverColor => themeTokens.glyphQuiet.color!;

  /// Border color for focused components.
  Color get focusBorderColor => themeTokens.focusBorderColor.color!;

  /// The glyph-quiet role, formerly the field hover border color.
  @Deprecated(
    'Set InputDecoration.hoverBorderColor instead. '
    'Will be removed in 2.0.',
  )
  Color get fieldHoverColor => themeTokens.glyphQuiet.color!;

  /// Background color for disabled components.
  Color get disabledBgColor => themeTokens.disabledBgColor.color!;

  /// Color for disabled components.
  Color get disabledColor => themeTokens.disabledColor.color!;

  /// Spinner track color.
  Color get spinnerTrackColor => themeTokens.spinnerTrackColor.color!;

  /// Spinner surface color.
  Color get spinnerSurfaceColor => themeTokens.spinnerSurfaceColor.color!;

  /// Background color for dropdown menu.
  Color get dropdownMenuBgColor => themeTokens.dropdownMenuBgColor.color!;

  /// Text color inside input fields.
  Color get inputTextColor => themeTokens.inputTextColor.color!;

  /// Form field label color.
  Color get labelColor => themeTokens.labelColor.color!;

  /// Button background color.
  Color get buttonBackgroundColor => themeTokens.buttonBackgroundColor.color!;

  /// Button foreground color.
  Color get buttonForegroundColor => themeTokens.buttonForegroundColor.color!;

  /// Form field background color.
  Color get fieldBackgroundColor => themeTokens.fieldBackgroundColor.color!;

  /// Slider thumb color.
  Color get sliderThumbColor => themeTokens.sliderThumbColor.color!;

  /// Slider track color.
  Color get sliderTrackColor => themeTokens.sliderTrackColor.color!;

  /// Checkbox tick color.
  Color get checkboxColor => themeTokens.checkboxColor.color!;

  /// Color of an active switch.
  Color get switchActiveColor => themeTokens.switchActiveColor.color!;

  /// Color of an inactive switch.
  Color get switchInactiveColor => themeTokens.switchInactiveColor.color!;

  /// Switch thumb color.
  Color get switchThumbColor => themeTokens.switchThumbColor.color!;

  /// Radio button color.
  Color get radioBtnColor => themeTokens.radioBtnColor.color!;

  /// Appbar background color.
  Color get appbarBgColor => themeTokens.appbarBgColor.color!;

  /// Bottom navigation bar background color.
  Color get bottomNavbarBgColor => themeTokens.bottomNavbarBgColor.color!;

  // Table & Overlay Colors

  /// Table header background color.
  Color get tableHeaderBg => themeTokens.tableHeaderBg.color!;

  /// Transparent, formerly the table row hover background.
  @Deprecated(
    'Set Table.rowHoverColor instead. Will be removed in 2.0.',
  )
  Color get tableRowHoverBg => Colors.transparent;

  /// Table header border color.
  Color get tableHeaderBorderColor => themeTokens.tableHeaderBorderColor.color!;

  /// Snackbar background color.
  Color get snackbarBgColor => themeTokens.snackbarBgColor.color!;

  /// Snackbar foreground color.
  Color get snackbarForegroundColor =>
      themeTokens.snackbarForegroundColor.color!;

  /// Banner background color.
  Color get bannerBgColor => themeTokens.bannerBgColor.color!;

  /// Banner foreground color.
  Color get bannerForegroundColor => themeTokens.bannerForegroundColor.color!;

  /// Banner border color.
  Color get bannerBorderColor => themeTokens.bannerBorderColor.color!;

  /// Tooltip background color.
  Color get tooltipBgColor => themeTokens.tooltipBgColor.color!;

  /// Tooltip text color.
  Color get tooltipTextColor => themeTokens.tooltipTextColor.color!;

  /// Popover background color.
  Color get popoverBgColor => themeTokens.popoverBgColor.color!;

  /// Popover text color.
  Color get popoverTextColor => themeTokens.popoverTextColor.color!;

  /// Popover border color.
  Color get popoverBorderColor => themeTokens.popoverBorderColor.color!;

  /// Dialog background color.
  Color get dialogBgColor => themeTokens.dialogBgColor.color!;

  /// Dialog barrier backdrop color.
  Color get dialogBarrierBg => themeTokens.dialogBarrierBg.color!;

  /// Drawer background color.
  Color get drawerBgColor => themeTokens.drawerBgColor.color!;

  /// Drawer barrier backdrop color.
  Color get drawerBarrierBg => themeTokens.drawerBarrierBg.color!;

  /// BottomSheet background color.
  Color get bottomSheetBgColor => themeTokens.bottomSheetBgColor.color!;

  /// BottomSheet barrier backdrop color.
  Color get bottomSheetBarrierBg => themeTokens.bottomSheetBarrierBg.color!;
}
