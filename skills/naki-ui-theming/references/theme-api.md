# Public theme API

## Entrypoints

Use only public package imports:

```dart
import 'package:naki_ui/framework.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/theme.dart';
```

`package:naki_ui/theme.dart` exports the theme provider and configuration, styling models (including the component styles), text styles, and context extensions. Component APIs come from `package:naki_ui/naki_ui.dart`; enums such as `ThemeMode`, `Brightness` and `CodeLanguage` come from `package:naki_ui/framework.dart`.

## Providers and configuration

- `NakiThemeProvider`: selects or inherits a mode for a subtree.
- `NakiThemeProvider.fromConfig`: creates one configured application theme root.
- `InheritedTheme`: propagated theme state; normally consume it through context extensions.
- `ThemeConfig`: immutable root configuration with `initialMode`, `cacheThemeMode`, `theme`, `darkTheme`, `scrollBarConfiguration`, and `styles`.
- `NakiThemeData`: a theme's seed schemes (`colorSeed`, `typography`, `spacing`, `borderWidth`, `elevation`, `radius`, `components`, deprecated `component`) plus custom CSS variables (`styles`). Plain `const` data with `copyWith`.

`NakiApp` accepts the equivalent root properties `themeMode`, `cacheThemeMode`, `theme`, and `darkTheme`.

Without `darkTheme`, dark mode reuses `theme`: its `ColorSeed` seeds the colour families, but dark mode takes its own tones (such as `tide-80`) instead of the seed's exact colours. Give `darkTheme` to pin dark colours exactly.

Deprecated, removed in 2.0.0: `LightThemeData` and `DarkThemeData` (typedefs of `NakiThemeData`), `NakiApp.lightTheme`, and `ThemeConfig.lightThemeData` / `darkThemeData`. Unlike the old classes, `NakiThemeData` is not a token object: it has no `.variables` or `.tideValue`; read resolved tokens from `context.themeTokens`.

## Seed schemes

- `ColorSeed`: `tide`, `ember`, `moss` and `honey` seed the colour families (hex only); without `tide`, a hex `primary` seeds tide and mist. The other fields (`primary`, `red`, `baseTextColor`, `borderColor`, …) pin a colour role to an exact colour.
- `TypographyScheme`: font stack, font scale, and weights.
- `SpacingScheme`: global padding and margin sizes.
- `BorderScheme`: border color and normal, hover, focus, and error widths.
- `ElevationScheme`: default and sized shadow colors.
- `RadiusScheme`: small, medium, large, and shape radii.
- `ComponentSchemes`: component-specific token overrides grouped into 23 sub-schemes (`appBar`, `banner`, `bottomNavigationBar`, `bottomSheet`, `button`, `calendar`, `card`, `carouselView`, `checkbox`, `codeBlock`, `dialog`, `drawer`, `dropdown`, `input`, `listView`, `popover`, `radioButton`, `slider`, `snackbar`, `spinner`, `switchBox`, `table`, `tooltip`) plus shared fields (`textMaxLines`, `glassTint`, `glassRim`, `glassBlur`, `gridGap`, `barrierBlur`, `disabledOpacity`). Replaces deprecated `ComponentScheme` (`NakiThemeData.component`, removed in 2.0.0).

All schemes are selective. Omitted fields retain the mode's Naki defaults.

## Styling value objects

- Dimensions and geometry: `Dim`, `EdgeInsets`, `BorderRadiusData`, `SizeConstraints`, `PositionData`.
- Decoration: `BorderData`, `BorderSideData`, `BoxDecoration`, `Shadow`, `Filter` (`BlurFilter`, `BrightnessFilter`, `ContrastFilter`, `GrayscaleFilter`, `HueRotateFilter`, `InvertFilter`, `OpacityFilter`, `SaturationFilter`, `SepiaFilter`, `RawFilter`), `Gradient` (`LinearGradient`, `RadialGradient`, `ConicGradient`, `RepeatingLinearGradient`, `RepeatingRadialGradient`, `RepeatingConicGradient`, `RawGradient`).
- Forms and states: `InputDecoration`, `ComponentStatesColor`.
- Component styles (`NakiStylable`): `AppBarStyle`, `BannerStyle`, `BottomNavigationBarStyle`, `BottomSheetStyle`, `ButtonStyle`, `CalendarStyle`, `CardStyle`, `CarouselViewStyle`, `CheckboxStyle`, `CodeBlockStyle`, `DialogStyle`, `DrawerStyle`, `DropdownStyle`, `GridViewStyle`, `ListViewStyle`, `PopoverStyle`, `RadioButtonStyle`, `SegmentedInputStyle`, `SliderStyle`, `SnackbarStyle`, `SpinnerStyle`, `SwitchStyle`, `TableStyle`, `TextFieldStyle`, `TooltipStyle`. See [styling-models.md](styling-models.md).
- Typography: `TextStyle`, `DefaultTextStyle`.

## Context access

Inside `build`, the `BuildContext` extension provides:

- `themeMode`, `brightness` (the active `Brightness`, resolving system mode) and `themeTokens`;
- `toggleTheme()` and `setTheme(mode)`;
- semantic color shortcuts for brand, text, surfaces, borders, statuses, controls, overlays, navigation, tables, and scrollbars.

Context lookup records the inherited dependency and rebuilds the consumer when the nearest theme changes.

## Token boundary

The concrete token object is returned by `context.themeTokens`, but it is not necessary to name its type or import internal token files:

```dart
final tokens = context.themeTokens;
final primary = tokens.primaryColor.color!;
```

Never add a `package:naki_ui/src/...` import to reach token internals. `Tokens.current` is only the fallback used when no provider exists, not mutable active application state.
