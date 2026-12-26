Full release notes for every version are on the [Naki UI changelog](https://docs.page/makanakidev/naki_ui/changelog).

## Unreleased

- Added `NakiThemeProvider.colorSeed`, so a nested provider can have its own colours.
- Deprecated `NakiThemeData.styles`; use `NakiThemeData.variables` instead.
- Switching the theme mode fades every colour together in Safari, and on a page that sets `view-transition-name: none` on `html`.
- A nested `NakiThemeProvider` fades its colours when its mode changes.
- Added `fillColor` and `fillGradient` to `SliderStyle` and `SliderScheme` for the filled part of the track.
- `Slider.thumbColor` colours the filled part of the track too.
- A `Slider`'s filled track and value indicator follow its thumb without `onChange`, and on server-rendered pages.
- A `Slider`'s value indicator grows with its thumb.
- Added `Slider.showSteps` to draw a dot on the track at each division.
- Added `BreakPointWrapper.styles`, and `childStyles` and `mobileStyles` to `desktopStyles` on `ResponsiveLayout`, for rules scoped to a child at one breakpoint.
- Added `minHeight` and `maxHeight` to `BreakPointWrapper`.
- Added `BreakPointWrapper.any` and `BreakPointRange`, for a child shown while any of several ranges holds.
- Added `BreakPointWrapper.hideChild` and `priority`, for styles that follow a breakpoint while the child stays shown.
- Added the colour roles, such as `context.tideColor` and `context.groundColor`, to `ContextExtension`.
- Added `PageScrollPhysics` for turning one page per wheel/trackpad gesture.
- Added `PageScrollPhysics.level`; `PageScrollLevel.global` scrolls the document a page at a time, server-rendered pages included.
- Script scrolling no longer moves a page that a dialog, modal drawer or bottom sheet locks.
- A server-rendered `NakiApp` keeps its head links and scripts when `@client` components hydrate.
- Added `Draggable`, for moving a component with a pointer or arrow keys.
- Added `Reveal` component, which fades and slides a child in when it scrolls into view.
- Added `Dim.clamp`, `Dim.min`, `Dim.max` and `Dim.calc`.
- Added `wrapStyle` and `tabularFigures` to `TextStyle`.
- Added `semanticLabel` to `Switch`, `Checkbox`, `RadioButton` and `Dropdown`.
- Added `height` to `SwitchStyle` and `SwitchScheme`; the track, thumb and icons scale with it.
- Added `fontSize` to `CodeBlockStyle` and `CodeBlockScheme`.
- `CodeBlock.maxHeight` now caps the whole block, header included.
- `CodeBlock` shows a thin scrollbar when its code scrolls.
- Added `Tooltip.expand`, for the tooltip to fill its parent's width.
- Added `glassTint` to `CardStyle` and `CardScheme`.
- Added `TypographyScheme.codeFontFamily` for the code font.
- Added `Scaffold.height`, so a `Scaffold` can fill a box.
- A page scrolls unless a `Scaffold` fills the viewport.
- Added `BreakPointSource.parent`, so `ResponsiveLayout` and `BreakPointWrapper` can answer to the box they sit in.
- `showSnackbar` and `showDialog` work under a `NakiThemeProvider` without a `Navigator`.
- Fixed a nested `NakiThemeProvider` changing the whole page's theme mode.
- Fixed `@client` components replacing the page's theme and styles, including a `NakiApp` in one.
- `@client` components no longer repeat the rules the server wrote, or write a stylesheet each.
- A `NakiThemeProvider.fromConfig` in a `@client` component switches the page's theme mode when its `initialMode` changes.
- Fixed generated ids repeating across `@client` components.
- Fixed glass `BottomNavigationBar` layers escaping the bar outside a `Scaffold`.
- Fixed `Button.border` overriding the button's style with an inline border.
- Fixed header text layout in `ExpansionTile` and `ExpansionPanelList`.
- Fixed `Scaffold.maybeOf` returning null inside a modal `Drawer`.
- An inactive `Switch` border now takes `SwitchStyle.inactiveColor`.
- A focused `Switch` border keeps the switch's colour.
- `Button.outlined` is transparent unless a background colour is set.
- `CodeBlock` tabs follow the tab group's corner radius, which follows `CodeBlockStyle.borderRadius`.
- Fixed a "fixed" `AppBar` covering the top of a `Scaffold` sidebar.
- `GestureDetector` keeps a `style` passed in `attributes`.
- `NakiBadge` inlines its logo, so it no longer loads it from another site.
- Fixed a theme-following `NakiBadge` staying dark inside a nested light `NakiThemeProvider`.
- Fixed `Image.darkSrc` hiding both sources inside a nested `NakiThemeProvider`.

## 1.1.0

### Breaking changes

- Theme-wide tokens no longer emit their own CSS variables, such as `--naki-primary-color`; use the role variables, such as `--naki-tide`.
- `Dropdown.style` is a `DropdownStyle`, and `Button.text`'s style is `textStyle`.
- `switchThumbColor` colours only the thumb, and breakpoint classes are prefixed (`.naki-br-xs`).
- Default colours, spacing, corners, shadows and type change with the new tokens.

### Highlights

- A new token system: colour families and roles, spacing, corner, shadow, motion and type tokens.
- `NakiThemeData`, set with `NakiApp.theme` and `darkTheme`, and a `style` on each themed component, such as `ButtonStyle`.
- New `CodeBlock`, `NakiBadge`, `StyleScope` and `NakiWrapElement`, and `Image.darkSrc`.
- Pages carry less CSS: component styles are added only for the components shown, and shared theme values once.
- `BottomNavigationBar` labels and icons scale with the tab's width, up to their set sizes.
- Deprecated `LightThemeData`, `DarkThemeData`, `NakiApp.lightTheme` and the hover tokens; removal in 2.0.0.
- Many fixes to overlays, `Calendar`, `Tooltip`, `Table` and theme tokens that had no effect.

[Full 1.1.0 release notes](https://docs.page/makanakidev/naki_ui/changelog#110-2026-12-19)

## 1.0.9

- Added `showDateAndTimePicker`, `NakiApp.builder`, field label tooltips and `Table` scroll shadows.
- Wrapper components such as `Opacity` and `Transform` no longer render an element of their own.
- Deprecated `NakiApp.pageBuilder` and `SizedBox.fromSize`; removal in 2.0.0.
- Fixed overlays clipped inside scrolling containers.

[Full 1.0.9 release notes](https://docs.page/makanakidev/naki_ui/changelog#previous-releases)

## 1.0.8

- Added a Flutter-style `Navigator`, mounted by `NakiApp`; `Navigator.pop` also closes overlays.
- Added `showDatePicker`, `showDateRangePicker`, `showTimePicker` and `showCustomDialog`.
- Added `ResponsiveLayout` and `NakiFragment`, replacing the deprecated `ResponsiveBuilder` and `FragmentScope`.
- Added `const` `Filter` and `Gradient` subclasses, and new design tokens.

[Full 1.0.8 release notes](https://docs.page/makanakidev/naki_ui/changelog#previous-releases)

## 1.0.7

- Breaking: `PlatformData()` no longer takes arguments; pass overrides to `PlatformData.init()`.
- Fixed iPhone and iPad detection and the `Scaffold` bottom inset.

[Full 1.0.7 release notes](https://docs.page/makanakidev/naki_ui/changelog#previous-releases)

## 1.0.6

- Breaking: setting `Popover.visible` gives the parent control; `Dim`'s `important` argument is now `.important`.
- Added glass `Card`, `Dialog` and `BottomNavigationBarType.liquidGlass`.
- Added `showDialog`, `showSnackbar` and `showModalBottomSheet`, and range selection in `Calendar`.
- `Popover` and `Tooltip` stay inside the safe areas and the `Scaffold`'s bars.

[Full 1.0.6 release notes](https://docs.page/makanakidev/naki_ui/changelog#previous-releases)

## 1.0.5

- Added `Scaffold.extendBody`, `FormBuilder.onSubmit` and `CalendarScheme`.
- Accessibility: pinch-zoom stays on, focus is always visible, and controls have proper roles and labels.
- `Container` and `Card` no longer clip their content by default.
- Fixed server-rendered CSS, form validation, overlay animations and bottom navigation bar placement.

[Full 1.0.5 release notes](https://docs.page/makanakidev/naki_ui/changelog#previous-releases)

## 1.0.4

- Added exit animations for `Snackbar`, `Dialog`, `Drawer` and `BottomSheet`.
- Fixed `TextField` focus styling with icons.

[Full 1.0.4 release notes](https://docs.page/makanakidev/naki_ui/changelog#previous-releases)

## 1.0.3

- Added `OverlayRegion` and `OverlayScope`, so overlays render above the page unclipped.
- `Stack` and `Positioned` gained alignment, fit and convenience constructors.
- Deprecated `FormBuilder.autoValidate` and `Drawer.sidebar`.

[Full 1.0.3 release notes](https://docs.page/makanakidev/naki_ui/changelog#previous-releases)

## 1.0.2

- Added `Sidebar`, `TextField` icons and `Image.position`.
- `BoxDecoration` supports gradients and background images.

[Full 1.0.2 release notes](https://docs.page/makanakidev/naki_ui/changelog#previous-releases)

## 1.0.1

- Added `Scaffold.head`, `PlatformData`, `ResponsiveBuilder` and `BreakPointWrapper`.

[Full 1.0.1 release notes](https://docs.page/makanakidev/naki_ui/changelog#previous-releases)

## 1.0.0

- Initial release.
