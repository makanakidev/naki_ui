## Unreleased

### Added

- Added `NakiWrapElement`: like Jaspr's `Component.wrapElement`, it adds classes, styles, attributes and events to its child's element without rendering an element of its own, and it also keeps those of an enclosing wrapper. Use it in your own wrapper components so they nest with Naki UI's painting wrappers.
- Added `NakiBadge`: a "Built with Naki UI" badge for an app's footer.
- Added `Image.darkSrc`: an image source shown instead of `src` while the dark theme is active. Both images render and CSS hides the one that doesn't match the theme, so the server-rendered page shows the right one before hydration, with no swap, and theme changes need no rebuild. Both load lazily, so the hidden one isn't downloaded.
- Added `PageNotFound.action`: a button or link shown below the text, so a 404 page can lead visitors back into the app.
- Added `CodeBlock` for showing code: one or more tabs, syntax highlighting, optional line numbers, highlighted lines (`highlightLines: ['4-8', '12']`), a copy button and a `maxHeight` after which the code scrolls. `CodeBlock.single` shows one snippet. The language comes from the tab label's file extension (`main.dart`) or from `CodeTab.language`, a `CodeLanguage`. Highlighting uses a copy of highlight.js bundled with the package, with GitHub light and dark colors that follow the theme, so no CDN is needed and the files load from your app's base path. Tabs follow the ARIA tabs pattern, with arrow, Home and End keys, and the selected tab's background slides to the tab you choose. Server-rendered code blocks are highlighted and take the visitor's light or dark colors before hydration.
- Added `CodeBlockScheme` (`ComponentScheme.codeBlock`) and theme values for the code block's background, radius, tab colors and highlighted lines.
- Added `StyleScope`: wrap a custom component in it to add that component's CSS rules to the page while it is shown, without rendering an element of its own. Scopes with the same `id` share one copy of their rules.
- Added `Button.events` for extra event handlers on a button. Its `onClick` runs when `onTap` is null, after the same form validation; `onTap` still wins when both are set. Use `onTap` for async actions with `showLoadingIndicator`.
- Added `context.brightness`, the brightness of the active theme.
- Added `Switch.activeIcon` and `Switch.inactiveIcon`: an icon drawn on the thumb for each state, for example a sun and a moon for a theme toggle. A switch with icons uses a 52×32 track and a 24px thumb, so the 16px icon fits; switches without icons keep their size.
- Added colour families: five hues, each a ladder of lightness steps emitted as CSS variables, such as `--naki-tide-40`. **tide** is the brand colour, **mist** the neutrals at tide's hue, **ember** danger, **moss** success and **honey** warning. A step's number is its lightness, so every `40` reads about as strongly as any other on the same background.
- Added colour roles drawn from the families, which switch steps between light and dark: planes (`--naki-ground`, `pane`, `float`, `hollow`, `shoal`, `flip`), text and icons (`--naki-glyph`, `glyph-quiet`, `glyph-faint`, `glyph-flip`), edges (`--naki-edge`, `seam`), each colour with its text, a soft tint and the tint's text (`--naki-tide`, `tide-glyph`, `tide-wash`, `tide-wash-glyph`, and the same for ember, moss and honey), and `--naki-beacon` (focus), `--naki-veil` (modal barrier) and `--naki-dormant` / `--naki-dormant-plane` (disabled). Every text and background pair meets WCAG AA contrast in both modes.
- Added `ColorSeed.tide`, `ember`, `moss` and `honey`: one hex colour per family, from which the whole family is generated. `tide` also tints mist, so one seed re-themes every component. Without `tide`, a hex `primary` seeds tide and mist. `NakiPalette` and `NakiColorFamily` expose the generated steps.

### Fixed

- Fixed `ExpansionPanelList` and `ExpansionTile` never showing a panel's body.
- Fixed a `BottomNavigationBar` outside a `Scaffold` covering its surroundings.
- Fixed `showTimePicker` opening behind the `Dialog` it was called from: it now joins the overlay stack like the date pickers, and animates out when closed.
- Fixed `Popover` and `Tooltip` opening away from their child inside a stretching `Column`: their wrapper took the full width, so the content was centred on that instead of the child.
- Fixed `Popover` and `Tooltip` appearing and vanishing at once instead of fading in and out. They now fade in as they open, and stay drawn, in place and at their size, until the fade out ends.
- Fixed a `Table` with `TableBorder.borderRadius` losing its rounded corners inside a rounder parent such as a `Card`: the table now clips to its own radius.
- Fixed a gap below `Image` inside its container: the image rendered as an inline `<img>`, which sits on the text baseline and leaves room for descenders, so a framed or clipped image stopped a few pixels short of the frame's edge. `Image` is now a block, as in Flutter. The rule has zero specificity, so a class on the image can still change its display.
- Fixed a wrapper inside another wrapper dropping the outer one's classes and styles: `Opacity(child: Transform.rotate(child: Card(...)))` lost its opacity. `Opacity`, `Transform`, `RotatedBox`, `BackdropFilter`, `ColoredBox`, `ClipRect`, `ClipOval`, `Visibility`, `Padding` and `Margin` now keep the props of an enclosing wrapper.
- Fixed tall `Dialog` content spilling past the dialog: the body now scrolls between a fixed title and fixed actions.
- Fixed overlays stacking by kind instead of by opening order: a `BottomSheet` or `Drawer` opened from a `Dialog` showed behind it. `Dialog`, `BottomSheet`, `Drawer` and the date and time picker dialogs now stack in the order they open, with the last one on top, as in Flutter. Snackbars stay above them all.
- Fixed a child with a fixed height (a `SizedBox`, a `Container` with `height`) shrinking inside a `BottomSheet` or a `Dialog` body instead of scrolling.
- Fixed a `scrollable` `Column` or `Row` inside a flex parent growing to its content instead of scrolling: it can now shrink to the space it is given.
- Fixed a stack overflow on every key press in a `GestureDetector` with `onClick`.
- Fixed the `Calendar` clear button leaving the cleared dates in the field and not showing a `required` error.
- Fixed a range `Calendar`'s end date being missing from the form data read inside `onChange`.
- Fixed a theme in `ThemeMode.system` starting out light in the browser when the device prefers dark: it now reads the device's preference before its first render, so components don't switch from light to dark after the page loads.
- Fixed a `Slider`'s value label staying up on touch screens after the thumb was let go. It shows while the thumb is dragged or focused from the keyboard, and on hover only where the pointer can hover.
- Fixed a `Scaffold`'s `FloatingActionButton` and body sitting under its `BottomNavigationBar` until the page hydrated: the room the bar needs was only measured in the browser. The server-rendered page now leaves room for the bar from its type and height, so content and the button sit above it from the first paint, and the measured values take over after hydration.

### Changed

- A button with a text label is now 35px tall with 16px of padding beside the label. A `padding` or `height` you pass still wins, and icon-only buttons keep their size.
- Colour tokens such as `--naki-primary-color`, `--naki-bg-color` and the component colours now follow `ColorSeed.tide` and the families. Default colours change: buttons, switches, sliders and radios use tide, surfaces and text use mist, and status colours use ember, moss and honey. Existing `ColorSeed` fields and token overrides still take precedence.
- Disabled components: instead of fading the whole component to 30%, they draw their content in the text color at 38% and their containers and field outlines in the text color at 12%, in both themes. This covers `Button`, `TextField`, `SegmentedInput`, `Dropdown`, the date picker trigger, `Checkbox`, `Switch`, `RadioButton` and `Slider`. `disabledColor` and `disabledBackgroundColor` now default to these values, and `disabledOpacity` defaults to `1`. Set it lower, as before, to also fade content that sets its own color.
- A checked `Switch` now outlines its track in the thumb color instead of the grey border color, and keeps that outline, dimmed to 38%, when disabled.
- Component styles are now added to the page by the components shown on it, gathered in one `<style>` element in the head under `NakiApp` or a standalone `Scaffold`, instead of the styles of every component being shipped.
- Breakpoint classes are now prefixed: `.br-xs` … `.br-xl` became `.naki-br-xs` … `.naki-br-xl`, and `BreakPoint.className` returns the new names.
- `Icon` now renders as `inline-block` instead of `block`, so an icon sits on the line with the text around it.
- `BottomSheet` and `showModalBottomSheet` heights and gestures:
  - The sheet opens at no more than half the screen, so its top content stays in reach.
  - Taller content expands the sheet to `maxHeight` when it is scrolled, when the handle is dragged up, or when the handle is selected.

## 1.0.9

### Added

- Added `showDateAndTimePicker` and `closeDateAndTimePicker`: a modal date picker followed by a time step, like `Calendar` with `CalendarType.both`, completing with the selected date at the selected time.
- Added `SizedBox.square(size: ...)` for a square box, and `CrossAxisAlignment.normal` (`align-items: normal`).
- Added `NavigatorState.currentRoute` to inspect the active top-most route on a `Navigator`.
- Added `builder` to the default `NakiApp` constructor and updated `NakiApp.router(builder: ...)` to wrap the root `Navigator`, so inherited components returned from `builder` are accessible across routes, pushed `NakiRoute`s, and overlays (e.g. `Dialog`, `BottomSheet`).
- Added `InputDecoration.tooltip` and `Label.tooltip`: an info icon beside the label that shows the text in a `Tooltip` on hover. `TextField`, `AutoCompleteField`, `SegmentedInput` and `Calendar` show it next to their `labelText`.
- Added scroll shadows to `Table`: a soft fade appears on the side that has more columns to scroll to, and hides at either end.

### Changed

- `Opacity`, `Transform`, `RotatedBox`, `BackdropFilter`, `ColoredBox`, `ClipRect`, `ClipOval`, and `Visibility` now render no element of their own: they add a class and CSS custom properties to the child instead of wrapping it, so they no longer change the child's layout. The custom properties are registered as non-inherited, so a nested wrapper never picks up an ancestor's value. A value the child sets in its own `styles` wins (for example, a child's own `transform` replaces a `Transform`'s).
- `Table` now scrolls inside an inner wrapper that keeps the table's corner radius.
- `Tooltip` renders only its child when neither `text` nor `content` is set, and `BreakPointWrapper` renders only its child when it has no `minWidth` or `maxWidth`, or when `maxWidth` is not above `minWidth` (debug builds still assert).

### Deprecated

- Deprecated `NakiApp.pageBuilder` (to be removed in `v2.0.0`). Use `NakiApp.builder` instead.
- Deprecated `SizedBox.fromSize` (to be removed in `v2.0.0`). Use `SizedBox.square` instead.

### Fixed

- Fixed `Dropdown`, `AutoCompleteField`, `Popover`, `Tooltip` and `Calendar` overlays being clipped inside containers with `overflow: hidden` or `auto`, such as a scrolling `Dialog` body. An open overlay now moves into the browser's top layer, above every `z-index`, and follows its anchor as the page or container scrolls. Browsers without the Popover API keep the previous behavior.
- Fixed `showSnackbar` missing the active `ScaffoldState` (and `AppBar` / `BottomNavigationBar` offsets) when called with a scoped `Navigator` / `NakiPageRoute` context or any `BuildContext` positioned above `Scaffold`.

## 1.0.8

### Added

- Added `PlatformData.isChromium` and `PlatformData.isWebKit` to detect the browser engine. Chrome, Edge and Firefox on iOS count as WebKit.
- Added the Flutter-style `Navigator` framework (`Navigator`, `NavigatorState`, `NakiRoute`, `NakiPageRoute`, `NakiRouteSettings`, `NakiRoutePredicate`, `NakiRouteFactory`), exported from `package:naki_ui/framework.dart`. `NakiApp` and `NakiApp.router` mount `Navigator` automatically, supporting `push`, `pushNamed`, `pushReplacement`, `pushReplacementNamed`, `pushAndRemoveUntil`, `pushNamedAndRemoveUntil`, `pop`, `maybePop`, `canPop`, `popUntil`, `Navigator.withName`, and `jaspr_router` fallback.
- Added `showCustomDialog` (`context`, `builder`) for returning a custom root dialog component directly, and updated `showDialog` to accept `Dialog` arguments (`title`, `subtitle`, `actions`, `builder`, `position`, `barrierDismissible`, `glass`, `semanticLabel`, `sizeConstraints`, `backgroundColor`, `barrierColor`, `gradient`, `borderRadius`, `padding`, `classes`, `onClose`) directly like `showModalBottomSheet`.
- Added `blurBarrier` property to `Dialog` (default `true`) to enable or disable the backdrop barrier blur.
- Added `ResponsiveLayout` as the replacement for `ResponsiveBuilder`.
- Added `NakiFragment` (exported from `package:naki_ui/naki_ui.dart`) as the wrapperless replacement for `FragmentScope`, supporting nested fragments, reordering, removal, and replacing, without HTML wrapper tags and Jaspr fragment assertions.
- Added modal picker overlay functions `showDatePicker`, `closeDatePicker`, `showDateRangePicker`, `closeDateRangePicker`, `showTimePicker`, and `closeTimePicker`.
- Extended `Navigator.pop(context, [result])`, `Navigator.maybePop`, and `Navigator.canPop` to close active overlays (`showDialog`, `showModalBottomSheet`, `showDatePicker`, `showDateRangePicker`, `showTimePicker`, and declarative `Dialog`, `BottomSheet`, and modal `Drawer`) while keeping all `close*` functions.
- Added new design tokens (`disabledOpacity`, `placeholderOpacity`, `spinnerGlassBlur`, `paddingXs`, `marginXs`, `radiusXs`, `radiusFull`, `cardShadow`, `appbarShadow`, `bottomNavbarShadow`, `bottomNavbarFloatingShadow`, `glassShadow`, `cardGlassHoverShadow`, `appbarGlassBlur`, `bottomSheetHandleColor`, and `barrierBlur`).
- Added `const` standalone `Filter` subclasses (`BlurFilter`, `BrightnessFilter`, `ContrastFilter`, `GrayscaleFilter`, `HueRotateFilter`, `InvertFilter`, `OpacityFilter`, `SaturationFilter`, `SepiaFilter`, `RawFilter`), `Filter.applyRaw(filter)`, and `Filter.and(other)` composition while keeping the cascading `Filter()` builder.
- Added `const` standalone `Gradient` subclasses (`LinearGradient`, `RadialGradient`, `ConicGradient`, `RepeatingLinearGradient`, `RepeatingRadialGradient`, `RepeatingConicGradient`, `RawGradient`) and `Gradient.and(other)` composition while keeping the cascading `Gradient()` builder.

### Deprecated

- Deprecated `ResponsiveBuilder` (to be removed in `v2.0.0`). Use `ResponsiveLayout` instead.
- Deprecated `FragmentScope` (to be removed in `v2.0.0`). Use `NakiFragment` instead.

### Fixed

- Removed the grey streaks at both ends of `BottomNavigationBarType.liquidGlass`, where the glass bent the bar's own shadow into view.

## 1.0.7

### Breaking changes

- `PlatformData()` no longer takes arguments and returns the shared instance, also available as `PlatformData.current`. Pass overrides to `PlatformData.init()` instead, called once at startup before the first read of `PlatformData.current`.

### Fixed

- Fixed `PlatformData.isIphone` and `PlatformData.isiPad` detection, which gave the `Scaffold` body the wrong bottom inset on devices other than iPhone. An iPad that reports a desktop Mac user agent is now detected as an iPad.
- The `Slider` active track no longer intercepts pointer events.

## 1.0.6

### Breaking changes

- `Popover.visible` is now nullable and defaults to `null`. Setting it, even to `false`, gives the parent control and turns off opening on hover and focus.
- Replaced the `important` argument of `Dim` constructors with `Dim.px(500).important`.

### Added

- Added `Card.glass` and `Dialog(glass: true)`, translucent surfaces with fallbacks for reduced transparency, higher contrast and forced colors. Added the `glassTint`, `glassRim` and `glassBlur` theme properties.
- Added `BottomNavigationBarType.liquidGlass`, a frosted glass bottom navigation bar that bends the content behind its edges and selection droplet in Chromium browsers. Use `bottomNavbarGlassBlur` theme property to control the blur strength of the liquid glass effect.
- Added the `bottomNavbarGlassRefraction` theme property to scale or turn off `BottomNavigationBarType.liquidGlass` refraction.
- Added `CalendarType.range` to `Calendar`, with `initialRange`, `onSelectedRange` and `rangeValidator`.
- Added `showSnackbar`, `closeSnackbar`, `showDialog` and `closeDialog`, which show a `Snackbar` or `Dialog` without a controller, as in Flutter. `showDialog` completes with the value passed to `closeDialog`. `Snackbar.controller` and `Dialog.controller` are now optional.
- Added `showModalBottomSheet` and `closeModalBottomSheet`. `showModalBottomSheet` shows the content its `builder` returns in a `BottomSheet` and completes with the value passed to `closeModalBottomSheet`. `BottomSheet.controller` is now optional.
- Added `fixed` and `blurBackground` properties to `AppBar`. These properties are now used to determine the behavior of the app bar in the `Scaffold` component.

### Changed

- `Popover` now stays anchored to its trigger inside the safe areas and the Scaffold's bars, flipping or sliding when it would cross an edge. A tap outside its content or scrolling the page closes it.
- `Tooltip` now flips and slides to stay inside the safe areas and the Scaffold's bars.
- `Dialog`, `BottomSheet` and `Drawer` now open and close with motion.
- Improved `Spinner.glass`. The glass disc now stays still while only the arc spins, with a clearer surface, a light rim and fallbacks for reduced transparency, higher contrast and forced colors. `surfaceColor` is now optional. Added the `spinnerGlassRim` theme value.
- Improved `BottomNavigationBarType.frostedGlass`. The frosted glass bottom navigation bar is now a clearer glass pill with equal-width tiles, a sliding glass droplet, stronger unselected tile colors, inner rim highlights, more depth, and fallbacks for reduced transparency, higher contrast and forced colors. Added the `bottomNavbarGlassTint`, `bottomNavbarGlassRim`, `bottomNavbarGlassDroplet` and `bottomNavbarGlassBlur` theme properties.

### Fixed

- Removed the dark flash iOS Safari draws on tapped buttons and fields.
- Fixed `Dropdown` and `AutoCompleteField` not closing on a tap outside.
- `Calendar` now closes only from `Cancel`, `Ok` or `Escape` key press, leaving it open on a tap outside.

## 1.0.5

### Added

- Added `FormBuilder.onSubmit`, `action` and `method`. Forms no longer submit field values (including passwords) in the URL.
- Added `Scaffold.extendBody`: content can scroll behind a floating bottom navigation bar, and vertical scroll views without explicit `padding` pad their content so the last item clears the bar.
- Added `ComponentScheme.calendar` (`CalendarScheme`) to theme `Calendar` cell, font and time-stepper sizes, including their small-screen caps.
- Added `onError` to `NakiFutureBuilder` and `NakiStreamBuilder`; fixed stream subscription leaks.
- Added `FragmentScope` component for grouping children without an intermediate layout box with optional support for inheriting parent display property.

### Changed

- Accessibility: pinch-zoom is no longer disabled, keyboard focus is always visible, and `Switch`, `Slider`, `Icon(onTap:)` and `Button.icon` expose proper roles and labels.
- A modal `Drawer` always blocks the background; `barrierDismissible` only controls tap-to-close.
- `Container` and `Card` no longer clip their content by default, so pickers, menus and tooltips inside them are not cut off. Use `Card(clip: true)` or `BoxDecoration(clip: true)` to clip to rounded corners.

### Fixed

- Fixed component CSS missing from server-rendered pages after the first request in Jaspr's default (inline) styles mode.
- Fixed malformed canonical / Open Graph URLs caused by `PlatformData.baseUrl`.
- Fixed `FormBuilder` validation: validators run on every submit, native constraint messages are shown, and `Enter` moves to the next field (submitting from the last one).
- Fixed `Dialog`, `Drawer`, `BottomSheet` and `Snackbar` open / close animations; `Escape` closes only the top-most overlay, and `Dialog` no longer disposes its controller.
- Fixed `Calendar` validation and `Cancel`. The picker now stays inside the viewport, adapts to small screens, and only one picker is open at a time.
- Fixed `Dropdown` keyboard selection.
- Fixed floating / frosted `BottomNavigationBar` placement (also inside breakpoint wrappers); `Scaffold` body content is no longer hidden behind a floating bar. Fixed the clipped `Scaffold` sidebar, and `ResponsiveBuilder` / `BreakPointWrapper` layout inside flex and grid parents.
- Fixed `Curves` easing values, `RotatedBox`, `Visibility(maintainState: true)`, and `ScrollController` with `NeverScrollableScrollPhysics`.

## 1.0.4

### Added

- Added smooth exit animations and graceful dismissal handling for `Snackbar`, `Dialog`, `Drawer`, and `BottomSheet`.

### Changed

- Enhanced `NakiApp` component with improved viewport settings and browser zoom prevention on touch devices when typing.

### Fixed

- Fixed `TextField` component focus styling when `leadingIcon` or `trailingIcon` is present.

## 1.0.3

### Added

- Added `OverlayRegion` and `OverlayScope` components for portal-based overlay rendering (`Snackbar`, `Dialog`, `Drawer`, `BottomSheet`), projecting active overlays to the root DOM layer for proper z-indexing and unclipped rendering.
- Added `alignment`, `fit`, `width`, and `height` properties to `Stack` component, utilizing a CSS Grid layout model for layered stacking.
- Added `StackFit` enum (`loose`, `expand`, `passthrough`) for flexible child sizing constraints in `Stack`.
- Added `transform` property and named convenience constructors (`fill`, `center`, `centerHorizontal`, `centerVertical`, `badge`, `topLeft`, `topRight`, `bottomLeft`, `bottomRight`, `top`, `bottom`) to `Positioned` component.

### Changed

- Bumped `jaspr` dependency to the latest version.
- Integrated `OverlayRegion` automatically into `NakiApp` and as an automatic fallback in standalone `Scaffold` configurations.
- Enhanced `Scaffold` with dynamic lifecycle observers (`BrowserLifecycleListeners`) to track and synchronize CSS variables used to dynamically resolve `Snackbar` positioning when app bar and bottom navigation bar are present.
- Enhanced `Transform.translate` constructor to accept `Dim? offsetX` and `Dim? offsetY` with support for all CSS units.
- Updated `Transform` component to map `alignment` to CSS `transform-origin`.
- Enhanced `Flexible` component with `FlexFit.loose` for proportional flexible space distribution.

### Deprecated

- Deprecated `autoValidate` property in `FormBuilder` component and replaced with `bypassValidation` property. Native browser validation will now be done by default on submission and only skipped when `bypassValidation` is set to `true` - allowing for more explicit control over the validation process.
- Deprecated `Drawer.sidebar` constructor in favor of `Sidebar` component - `Drawer` is now only for modal drawers.

## 1.0.2

### Added

- Added `leadingIcon` and `trailingIcon` properties to `TextField` component.
- Added `position` property to `Image` component.
- Added new `Sidebar` component for persistent side navigation in large screens.

### Changed

- Improved `BoxDecoration` model to support `gradient`, `backgroundImage`, `imagePosition` and `imageFit` properties for `Card` and `Container` components.

## 1.0.1

### Added

- Added `head` property to `Scaffold` component for injecting page-specific head elements like script, style, meta tags, etc.
- Added `PlatformData` class for accessing platform-specific data and utilities in both client and server-side.
- Added `ResponsiveBuilder` and `BreakPointWrapper` components for declarative responsive design.

### Changed

- Refactored SEO meta tag generation in `NakiApp` and `Scaffold` to prevent duplicate tags across route transitions.

## 1.0.0

- Initial release.
