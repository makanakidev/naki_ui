part of 'theme_data.dart';

// /////////////////////////////////////////////////////////////////////////////
// NAKI THEME MODE TOKENS
// /////////////////////////////////////////////////////////////////////////////

/// Default light theme mode tokens extending [Tokens].
class _LightModeTokens extends Tokens {
  /// Creates a [_LightModeTokens] instance.
  const _LightModeTokens([super.customVariables]);

  @override
  String get colorScheme => 'light';
}

/// Dark theme mode tokens extending [Tokens], overriding
/// color-related variables for dark theme.
class _DarkModeTokens extends Tokens {
  /// Creates a [_DarkModeTokens] instance.
  const _DarkModeTokens([super.customVariables]);

  @override
  String get colorScheme => 'dark';

  // Brand Color Overrides

  @override
  String get primaryColorValue => '#3182ce';

  @override
  String get secondaryColorValue => '#64748b';

  @override
  String get accentColorValue => '#059669';

  // Base Color Overrides

  @override
  /// Green accent color (dark: `#4ade80`).
  String get greenValue => '#4ade80';

  @override
  /// Yellow accent color (dark: `#fbbf24`).
  String get yellowValue => '#fbbf24';

  @override
  /// Red accent color (dark: `#ff3d00`).
  String get redValue => '#ff3d00';

  @override
  /// Default text placeholder color (dark: `#94a3b8`).
  String get placeholderColorValue => '#94a3b8';

  @override
  /// Muted background/foreground color (dark: `#94a3b8`).
  String get mutedColorValue => '#94a3b8';

  @override
  /// Subtitle or secondary text color (dark: `#94a3b8`).
  String get subtitleColorValue => '#94a3b8';

  @override
  /// Selected item color for dropdowns and list items (dark: `#0f172a`).
  String get selectedItemColorValue => '#0f172a';

  @override
  /// Selected text background color (dark: `#60a5fa`).
  String get selectedTextBgColorValue => '#60a5fa';

  @override
  /// Selected text color (dark: `#0f172a`).
  String get selectedTextColorValue => '#0f172a';

  @override
  /// Selected item background color for dropdowns
  /// and list items (dark: `#60a5fa`).
  String get selectedItemBgColorValue => '#60a5fa';

  @override
  /// Root background color (dark: `#0f172a`).
  String get backgroundColorValue => '#0f172a';

  @override
  /// Default border color (dark: `#64748b`).
  String get borderColorValue => '#64748b';

  @override
  /// Error state color (dark: `#f43f5e`).
  String get errorColorValue => '#f43f5e';

  @override
  /// Success state color (dark: `#4ade80`).
  String get successColorValue => '#4ade80';

  @override
  /// Warning state color (dark: `#fbbf24`).
  String get warningColorValue => '#fbbf24';

  @override
  /// Info state color (dark: `#60a5fa`).
  String get infoColorValue => '#60a5fa';

  @override
  /// Weak background color for error/alert callouts (dark: `#3f1d24`).
  String get errorWeakColorValue => '#3f1d24';

  @override
  /// Weak background color for success callouts (dark: `#132e19`).
  String get successWeakColorValue => '#132e19';

  @override
  /// Weak background color for warning callouts (dark: `#362415`).
  String get warningWeakColorValue => '#362415';

  @override
  /// Weak background color for info callouts (dark: `#162a3d`).
  String get infoWeakColorValue => '#162a3d';

  @override
  /// Secondary surface background color variation (dark: `#334155`).
  String get surfaceVariantColorValue => '#334155';

  @override
  /// Muted background color for container surfaces (dark: `#1e293b`).
  String get surfaceMutedColorValue => '#1e293b';

  // Shadow Color Overrides

  @override
  /// Default shadow color (dark: `rgba(0, 0, 0, 0.4)`).
  String get shadowColorValue => 'rgba(0, 0, 0, 0.4)';

  @override
  /// Small shadow color (dark: `rgba(0, 0, 0, 0.3)`).
  String get smallShadowColorValue => 'rgba(0, 0, 0, 0.3)';

  @override
  /// Medium shadow color (dark: `rgba(0, 0, 0, 0.5)`).
  String get mediumShadowColorValue => 'rgba(0, 0, 0, 0.5)';

  @override
  /// Large shadow color (dark: `rgba(0, 0, 0, 0.6)`).
  String get largeShadowColorValue => 'rgba(0, 0, 0, 0.6)';

  // State Color Overrides

  @override
  /// Hover background color for buttons (dark: `#334155`).
  String get buttonHoverBgColorValue => '#334155';

  @override
  /// Hover color for components (dark: `#334155`).
  String get hoverColorValue => '#334155';

  @override
  /// Border color for focused components (dark: `#60a5fa`).
  String get focusBorderColorValue => '#60a5fa';

  @override
  /// Border color for hovered form fields (dark: `#64748b`).
  String get fieldHoverColorValue => '#64748b';

  // Component Color Overrides

  @override
  /// Background color for dropdown menu (dark: `#1e293b`).
  String get dropdownMenuBgColorValue => '#1e293b';

  @override
  /// Text color inside input fields (dark: `#f8fafc`).
  String get inputTextColorValue => '#f8fafc';

  @override
  /// Form field label color (dark: `#94a3b8`).
  String get labelColorValue => '#94a3b8';

  @override
  /// Base text color (dark: `#f8fafc`).
  String get baseTextColorValue => '#f8fafc';

  @override
  /// Button background color (dark: `white`).
  String get buttonBackgroundColorValue => 'white';

  @override
  /// Button foreground color (dark: `black`).
  String get buttonForegroundColorValue => 'black';

  @override
  /// Form field background color (dark: `#1e293b`).
  String get fieldBackgroundColorValue => '#1e293b';

  // Selection Component Overrides

  @override
  /// Slider thumb color (dark: `primary color`).
  String get sliderThumbColorValue => primaryColorValue;

  @override
  /// Slider track color (dark: `secondary color`).
  String get sliderTrackColorValue => secondaryColorValue;

  @override
  /// Switch thumb color (dark: `primary color`).
  String get switchThumbColorValue => primaryColorValue;

  @override
  /// Radio button color (dark: `primary color`).
  String get radioBtnColorValue => primaryColorValue;

  @override
  /// Appbar background color (dark: `#1e293b`).
  String get appbarBgColorValue => '#1e293b';

  @override
  /// Bottom navbar background color (dark: `#1e293b`).
  String get bottomNavbarBgColorValue => '#1e293b';

  @override
  /// Frosted glass bottom navbar tint (dark: `30%`).
  String get bottomNavbarGlassTintValue => '30%';

  @override
  /// Frosted glass bottom navbar rim strength (dark: `40%`).
  String get bottomNavbarGlassRimValue => '40%';

  @override
  /// Frosted glass bottom navbar droplet backplate (dark: `50%`).
  String get bottomNavbarGlassDropletValue => '50%';

  // Scrolling Component Overrides

  @override
  /// Table header background color (dark: `transparent`).
  String get tableHeaderBgValue => 'transparent';

  @override
  /// Table row hover background color (dark: `transparent`).
  String get tableRowHoverBgValue => 'transparent';

  @override
  /// Table header border color (dark: `"#64748b"`).
  String get tableHeaderBorderColorValue => '#64748b';

  // Spinner Component Overrides

  @override
  /// Spinner track color (dark: `rgba(255, 255, 255, 0.15)`).
  String get spinnerTrackColorValue => 'rgba(255, 255, 255, 0.15)';

  @override
  /// Spinner glass surface color (dark: `#1e293b`).
  String get spinnerSurfaceColorValue => '#1e293b';

  @override
  /// Card and dialog glass tint (dark: `30%`).
  String get glassTintValue => '30%';

  @override
  /// Card and dialog glass rim strength (dark: `40%`).
  String get glassRimValue => '40%';

  @override
  /// Spinner glass rim strength (dark: `40%`).
  String get spinnerGlassRimValue => '40%';

  // Overlay Component Overrides

  @override
  /// Snackbar background color (dark: `#1e293b`).
  String get snackbarBgColorValue => '#1e293b';

  @override
  /// Snackbar foreground color (dark: `#f8fafc`).
  String get snackbarForegroundColorValue => '#f8fafc';

  @override
  /// Banner background color (dark: `#1e293b`).
  String get bannerBgColorValue => '#1e293b';

  @override
  /// Banner foreground color (dark: `#f8fafc`).
  String get bannerForegroundColorValue => '#f8fafc';

  @override
  /// Banner border color (dark: `#64748b`).
  String get bannerBorderColorValue => '#64748b';

  @override
  /// Tooltip background color (dark: `#334155`).
  String get tooltipBgColorValue => '#334155';

  @override
  /// Tooltip text color (dark: `#f8fafc`).
  String get tooltipTextColorValue => '#f8fafc';

  @override
  /// Popover background color (dark: `#1e293b`).
  String get popoverBgColorValue => '#1e293b';

  @override
  /// Popover text color (dark: `#f8fafc`).
  String get popoverTextColorValue => '#f8fafc';

  @override
  /// Popover border color (dark: `#334155`).
  String get popoverBorderColorValue => '#334155';

  @override
  /// Popover box shadow
  /// (dark: `0 10px 15px -3px rgba(0, 0, 0, 0.4),
  /// 0 4px 6px -4px rgba(0, 0, 0, 0.4)`).
  String get popoverShadowValue =>
      '0 10px 15px -3px rgba(0, 0, 0, 0.4), 0 4px 6px -4px rgba(0, 0, 0, 0.4)';

  @override
  /// Dialog background color (dark: `#1e293b`).
  String get dialogBgColorValue => '#1e293b';

  @override
  /// Dialog barrier backdrop color (dark: `rgba(0, 0, 0, 0.7)`).
  String get dialogBarrierBgValue => 'rgba(0, 0, 0, 0.7)';

  @override
  /// Drawer background color (dark: `#1e293b`).
  String get drawerBgColorValue => '#1e293b';

  @override
  /// Drawer barrier backdrop color (dark: `rgba(0, 0, 0, 0.7)`).
  String get drawerBarrierBgValue => 'rgba(0, 0, 0, 0.7)';

  // BottomSheet Component Overrides

  @override
  /// BottomSheet background color (dark: `#1e293b`).
  String get bottomSheetBgColorValue => '#1e293b';

  @override
  /// BottomSheet barrier backdrop color (dark: `rgba(0, 0, 0, 0.7)`).
  String get bottomSheetBarrierBgValue => 'rgba(0, 0, 0, 0.7)';

  @override
  /// BottomSheet drag handle color (dark: `rgba(148, 163, 184, 0.4)`).
  String get bottomSheetHandleColorValue => 'rgba(148, 163, 184, 0.4)';

  // CodeBlock Component Overrides

  @override
  /// CodeBlock background color (dark `#282c34`).
  String get codeBlockBgColorValue => '#282c34';

  @override
  /// CodeBlock tab group background color (dark `#21252b`).
  String get codeBlockTabGroupBgColorValue => '#21252b';

  @override
  /// CodeBlock selected tab background color (dark `#fafafa`).
  String get codeBlockSelectedTabBgColorValue => '#fafafa';

  @override
  /// CodeBlock selected tab text color (dark: `#24292e`).
  String get codeBlockSelectedTabFgColorValue => '#24292e';

  @override
  /// CodeBlock translucent highlighted line background color.
  String get codeBlockHighlightedLineBgColorValue => 'rgba(88,166,255,0.15)';

  @override
  /// CodeBlock highlighted line border color (dark `#64748b`).
  String get codeBlockHighlightedLineBorderColorValue => '#64748b';
}
