## Unreleased

### Added

- Added `NakiWrapElement`, for wrapper components that nest with Naki UI's wrappers.
- Added `NakiBadge`, a "Built with Naki UI" footer badge.
- Added `Image.darkSrc`, an image shown in dark theme mode.
- Added `PageNotFound.action`, a button or link below the 404 text.
- Added `CodeBlock`, with tabs, syntax highlighting, line numbers, highlighted lines and a copy button.
- Added `CodeBlockScheme` (`ComponentScheme.codeBlock`) for theming code blocks.
- Added `StyleScope`, which adds a custom component's CSS to the page while it shows.
- Added `Button.events` for extra event handlers.
- Added `Switch.activeIcon` and `Switch.inactiveIcon`.
- Added colour families (`--naki-tide-40` …): tide, mist, ember, moss and honey.
- Added colour role tokens such as `--naki-ground`, `--naki-glyph` and `--naki-tide`, for light and dark.
- Added `ColorSeed.tide`, `ember`, `moss` and `honey`, which generate the colour families.
- Added spacing (`--naki-pace-*`), corner (`--naki-round-*`), shadow (`--naki-lift-*`) and motion tokens.
- Added type tokens: faces, sizes, line heights and type roles (`--naki-type-*`).
- Added `ColorSeed.borderColor`, `ElevationScheme.popoverShadow`, `CalendarScheme.pickerGap`, and `ComponentScheme` paddings, `snackbarOffset`, `bottomSheetBorderRadius`, `placeholderOpacity` and list item extents.
- Added `NakiThemeData`, set with `NakiApp.theme` and `darkTheme` or `ThemeConfig.theme` and `darkTheme`; without `darkTheme`, dark mode reuses `theme`.
- Added `Card.hoverShadow`, a shadow shown while the card is hovered.
- Added `BoxDecoration.color`.
- Added card tokens (`ComponentScheme.cardBackgroundColor`, `cardBorderColor`, `cardBorderRadius`, `cardGlassBlur`) and `CardStyle`.
- Added checkbox tokens (`ComponentScheme.checkboxColor`, `checkboxSize`, `checkboxBorderRadius`) and `CheckboxStyle`.
- Added `AutoCompleteField.style` and `menuStyle`, and `Sidebar.style`.
- Added `ButtonStyle.hoverColor` and `disabledBackgroundColor`.
- Added switch active and inactive color tokens (`ComponentScheme.switchActiveColor`, `switchInactiveColor`, and on `SwitchStyle`).
- Added a `style` to each themed component, such as `ButtonStyle` and `DialogStyle`, that overrides its theme tokens.

### Fixed

- Fixed `ExpansionPanelList` and `ExpansionTile` never showing a panel's body.
- Fixed a `BottomNavigationBar` outside a `Scaffold` covering its surroundings.
- Fixed `showTimePicker` opening behind the `Dialog` it was called from.
- Fixed `Popover` and `Tooltip` opening away from their child inside a stretching `Column`.
- Fixed `Tooltip` on touch screens: a tap shows it, and a tap elsewhere or three seconds hides it; scrolling doesn't show it.
- Fixed a `Table` losing its rounded corners inside a rounder parent.
- Fixed nested wrappers such as `Opacity` and `Transform` dropping an outer wrapper's styles.
- Fixed tall `Dialog` content spilling past the dialog.
- Fixed overlays stacking by kind instead of by opening order.
- Fixed fixed-height children shrinking inside a `BottomSheet` or `Dialog`.
- Fixed a `scrollable` `Column` or `Row` in a flex parent growing instead of scrolling.
- Fixed a stack overflow on key presses in a `GestureDetector` with `onClick`.
- Fixed the `Calendar` clear button leaving the cleared dates in the field.
- Fixed a range `Calendar`'s end date missing from the form data in `onChange`.
- Fixed `ThemeMode.system` starting light on devices that prefer dark.
- Fixed the `carouselItemExtent` theme token having no effect; `CarouselView.itemExtent` now defaults to it.
- Fixed `spinnerSize`, `spinnerBorderWidth` and `sliderThumbSize` theme tokens having no effect; `Spinner` and `Slider` sizes now default to them.
- Fixed `ListViewStyle` and the list item extent tokens having no effect.
- Fixed `Checkbox.color` not coloring the tick.
- Fixed disabled buttons keeping their background color.
- Fixed `SegmentedInputStyle.errorBorderColor` losing to the decoration's error color.
- Fixed a `Slider`'s value label staying up on touch screens.
- Fixed a `Scaffold`'s body and `FloatingActionButton` sitting under its `BottomNavigationBar` before hydration.
- Fixed `ComponentScheme.spinnerColor`, `spinnerBladeColor`, `dropdownOptionFontSize`, `tableHeaderBorderColor` and `RadiusScheme.shapeRadius` having no effect.

### Changed

- `switchThumbColor` and `Switch.thumbColor` now color only the thumb; use `switchActiveColor` for the active switch.
- `Dropdown.style` is now a `DropdownStyle`; its text style moved to `DropdownStyle.textStyle`.
- `Button.text`'s text style parameter is now `textStyle`.
- Text buttons are now 35px tall with 16px side padding.
- Colour tokens now follow the colour families, so default colours change.
- Spacing, radius and shadow tokens now follow the new scales.
- Only the spacing, font, line height and colour family steps in use are emitted.
- Font tokens now follow the type scale; text uses the system font and fields use 16px text.
- Components use the new tokens: pill buttons, softer fields, a 64px app bar, rounder dialogs, sheets and drawers, and new code block colours.
- `Banner` actions sit at the trailing edge, beside the text when the banner is wide.
- Disabled components use dimmed text and container colours instead of 30% opacity.
- Component styles are now added only for the components on the page.
- `BottomSheet` opens at no more than half the screen and expands to `maxHeight` on scroll or a handle drag.
- Theme values that are the same in light and dark mode are emitted once.

### Deprecated

- Deprecated `LightThemeData` and `DarkThemeData` (removal in 2.0.0). Use `NakiThemeData` instead.
- Deprecated `NakiApp.lightTheme`, `ThemeConfig.lightThemeData` and `ThemeConfig.darkThemeData` (removal in 2.0.0). Use `theme` and `darkTheme` instead.
- Deprecated `BoxDecoration.backgroundColor` (removal in 2.0.0). Use `BoxDecoration.color` instead.
- Deprecated `ComponentScheme.buttonHoverBgColor`, `fieldHoverColor` and `tableRowHoverColor`, `BorderScheme.fieldHoverBorderWidth`, `ElevationScheme.cardGlassHoverShadow`, and `context.buttonHoverColor`, `hoverColor`, `fieldHoverColor` and `tableRowHoverBg` (removal in 2.0.0); hover is opt-in, so they had no effect. Set the component's own hover colour instead.

## 1.0.9

### Added

- Added `showDateAndTimePicker` and `closeDateAndTimePicker`.
- Added `SizedBox.square` and `CrossAxisAlignment.normal`.
- Added `NavigatorState.currentRoute`.
- Added `NakiApp.builder`, which wraps every route and overlay.
- Added `InputDecoration.tooltip` and `Label.tooltip`, an info icon beside a field's label.
- Added scroll shadows to `Table`.

### Changed

- `Opacity`, `Transform`, `RotatedBox`, `BackdropFilter`, `ColoredBox`, `ClipRect`, `ClipOval` and `Visibility` no longer render an element of their own.
- `Table` now keeps its corner radius while it scrolls.
- `Tooltip` and `BreakPointWrapper` render only their child when they have nothing to add.

### Deprecated

- Deprecated `NakiApp.pageBuilder` (removal in 2.0.0). Use `NakiApp.builder` instead.
- Deprecated `SizedBox.fromSize` (removal in 2.0.0). Use `SizedBox.square` instead.

### Fixed

- Fixed `Dropdown`, `AutoCompleteField`, `Popover`, `Tooltip` and `Calendar` overlays being clipped inside scrolling containers.
- Fixed `showSnackbar` missing the `Scaffold` when called from a context above it.

## 1.0.8

### Added

- Added `PlatformData.isChromium` and `PlatformData.isWebKit`.
- Added a Flutter-style `Navigator`, mounted by `NakiApp`.
- Added `showCustomDialog`, and `Dialog` arguments to `showDialog`.
- Added `Dialog.blurBarrier`.
- Added `ResponsiveLayout`, replacing `ResponsiveBuilder`.
- Added `NakiFragment`, replacing `FragmentScope`.
- Added `showDatePicker`, `showDateRangePicker` and `showTimePicker`, with their `close*` functions.
- `Navigator.pop`, `maybePop` and `canPop` now close open overlays.
- Added design tokens for opacity, blur, spacing, radius, shadows and the bottom sheet handle.
- Added `const` `Filter` subclasses and `Filter.and`.
- Added `const` `Gradient` subclasses and `Gradient.and`.

### Deprecated

- Deprecated `ResponsiveBuilder` (removal in 2.0.0). Use `ResponsiveLayout` instead.
- Deprecated `FragmentScope` (removal in 2.0.0). Use `NakiFragment` instead.

### Fixed

- Fixed grey streaks at the ends of `BottomNavigationBarType.liquidGlass`.

## 1.0.7

### Breaking changes

- `PlatformData()` no longer takes arguments. Pass overrides to `PlatformData.init()` instead.

### Fixed

- Fixed `PlatformData.isIphone` and `PlatformData.isiPad` detection.
- Fixed the `Slider` active track blocking pointer events.

## 1.0.6

### Breaking changes

- `Popover.visible` is now nullable; setting it gives the parent control.
- Replaced the `important` argument of `Dim` constructors with `.important`.

### Added

- Added `Card.glass` and `Dialog(glass: true)`.
- Added `BottomNavigationBarType.liquidGlass`.
- Added the `bottomNavbarGlassRefraction` theme property.
- Added `CalendarType.range`.
- Added `showSnackbar`, `closeSnackbar`, `showDialog` and `closeDialog`.
- Added `showModalBottomSheet` and `closeModalBottomSheet`.
- Added `AppBar.fixed` and `AppBar.blurBackground`.

### Changed

- `Popover` now stays inside the screen and closes on a tap outside or a scroll.
- `Tooltip` now stays inside the screen.
- `Dialog`, `BottomSheet` and `Drawer` now animate open and closed.
- Improved `Spinner.glass`.
- Improved `BottomNavigationBarType.frostedGlass`.

### Fixed

- Removed the dark flash iOS Safari draws on tapped buttons and fields.
- Fixed `Dropdown` and `AutoCompleteField` not closing on a tap outside.
- `Calendar` no longer closes on a tap outside.

## 1.0.5

### Added

- Added `FormBuilder.onSubmit`, `action` and `method`.
- Added `Scaffold.extendBody`.
- Added `ComponentScheme.calendar` (`CalendarScheme`).
- Added `onError` to `NakiFutureBuilder` and `NakiStreamBuilder`.
- Added `FragmentScope`.

### Changed

- Improved accessibility: pinch-zoom, visible keyboard focus, and roles and labels on controls.
- A modal `Drawer` always blocks the background.
- `Container` and `Card` no longer clip their content by default.

### Fixed

- Fixed component CSS missing from server-rendered pages after the first request.
- Fixed malformed canonical and Open Graph URLs.
- Fixed `FormBuilder` validation and `Enter` key handling.
- Fixed `Dialog`, `Drawer`, `BottomSheet` and `Snackbar` animations and `Escape` handling.
- Fixed `Calendar` validation, `Cancel` and placement.
- Fixed `Dropdown` keyboard selection.
- Fixed stream subscription leaks in `NakiStreamBuilder`.
- Fixed floating `BottomNavigationBar` placement and the `Scaffold` sidebar.
- Fixed `Curves`, `RotatedBox`, `Visibility(maintainState: true)` and `ScrollController` with `NeverScrollableScrollPhysics`.

## 1.0.4

### Added

- Added exit animations to `Snackbar`, `Dialog`, `Drawer` and `BottomSheet`.

### Changed

- `NakiApp` prevents browser zoom on touch devices while typing.

### Fixed

- Fixed `TextField` focus styling with `leadingIcon` or `trailingIcon`.

## 1.0.3

### Added

- Added `OverlayRegion` and `OverlayScope`.
- Added `Stack.alignment`, `fit`, `width` and `height`.
- Added `StackFit`.
- Added `Positioned.transform` and named `Positioned` constructors.

### Changed

- Bumped `jaspr`.
- `NakiApp` and `Scaffold` add an `OverlayRegion` automatically.
- `Snackbar` now clears the app bar and bottom navigation bar.
- `Transform.translate` accepts any CSS unit.
- `Transform.alignment` sets the transform origin.
- `Flexible` supports `FlexFit.loose`.

### Deprecated

- Deprecated `FormBuilder.autoValidate`. Use `bypassValidation` instead.
- Deprecated `Drawer.sidebar`. Use `Sidebar` instead.

## 1.0.2

### Added

- Added `TextField.leadingIcon` and `trailingIcon`.
- Added `Image.position`.
- Added `Sidebar`.

### Changed

- `BoxDecoration` supports `gradient`, `backgroundImage`, `imagePosition` and `imageFit`.

## 1.0.1

### Added

- Added `Scaffold.head`.
- Added `PlatformData`.
- Added `ResponsiveBuilder` and `BreakPointWrapper`.

### Changed

- `NakiApp` and `Scaffold` no longer duplicate SEO meta tags.

## 1.0.0

- Initial release.
