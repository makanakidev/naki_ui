# Theme seed and token reference

## Choose the narrowest seed

| Intent | Seed | Examples |
| --- | --- | --- |
| Colour families and roles | `ColorSeed` | `tide`, `ember`, `moss`, `honey` (family seeds); `primary`, `backgroundColor`, `baseTextColor`, `borderColor`… (exact role pins) |
| Type scale | `TypographyScheme` | font family, size scale, label and validation sizes, weights |
| Global spacing scale | `SpacingScheme` | `xs`, `sm`, `md`, `lg` padding and margin |
| Borders | `BorderScheme` | color and normal, hover, focus, error widths |
| Shadows | `ElevationScheme` | shadow colors plus `cardShadow`, `appbarShadow`, `bottomNavbarShadow`, `bottomNavbarFloatingShadow`, `glassShadow`, `popoverShadow` (`cardGlassHoverShadow` is deprecated and has no effect) |
| Shape | `RadiusScheme` | `xs`, `sm`, `md`, `lg`, `full`, and general shape radii |
| Individual component defaults | `ComponentSchemes` | 23 per-component schemes (`input`, `button`, `card`, `checkbox`, `switchBox`, `dialog`, `drawer`, `bottomSheet`, `appBar`, `bottomNavigationBar`, `spinner`, `slider`, `radioButton`, `dropdown`, `table`, `listView`, `carouselView`, `snackbar`, `banner`, `tooltip`, `popover`, `calendar`, `codeBlock`) plus flat `textMaxLines`, `glassTint`, `glassRim`, `glassBlur`, `gridGap`, `barrierBlur`, `disabledOpacity` (`ComponentScheme` is deprecated) |

Each seed supports `copyWith` for deriving a closely related configuration. Prefer constructing immutable data once instead of rebuilding large theme objects inside component `build` methods.

## Colour families and roles

`ColorSeed.tide` (brand), `ember` (danger), `moss` (success) and `honey` (warning) each generate a family of lightness steps, emitted as `--naki-<family>-<step>`; tide also tints **mist**, the neutrals. tide/ember/moss/honey steps: 95, 90, 80, 70, 60, 50, 40, 30, 20, 10. mist steps: 100, 98, 96, 92, 90, 80, 70, 60, 50, 40, 30, 20, 17, 12, 10, 6, 4, 0. Only steps a token uses are emitted.

Components read roles, which pick a step per mode (light / dark):

| Role | Light | Dark | Purpose |
| --- | --- | --- | --- |
| `--naki-ground` | mist-98 | mist-6 | Page |
| `--naki-pane` | mist-100 | mist-10 | Cards, fields, sheets |
| `--naki-float` | mist-100 | mist-12 | Menus, popovers, dialogs |
| `--naki-hollow` | mist-96 | mist-4 | Code, tab strips, table headers |
| `--naki-shoal` | mist-92 | mist-17 | Stronger tinted planes |
| `--naki-flip` | mist-17 | mist-90 | Tooltips, snackbars |
| `--naki-glyph` | mist-12 | mist-90 | Body text |
| `--naki-glyph-quiet` | mist-30 | mist-80 | Supporting text, icons |
| `--naki-glyph-faint` | mist-40 | mist-70 | Placeholders, line numbers |
| `--naki-glyph-flip` | mist-96 | mist-17 | Text on flip |
| `--naki-edge` | mist-50 | mist-60 | Field and checkbox outlines |
| `--naki-seam` | mist-80 | mist-30 | Dividers, card borders |
| `--naki-tide` / `-glyph` / `-wash` / `-wash-glyph` | tide-40 / mist-100 / tide-90 / tide-20 | tide-80 / tide-20 / tide-30 / tide-90 | Brand fill, its text, tint, tint text |
| `--naki-beacon` | tide | tide | Focus (opt-in) |
| `--naki-veil` | black 50% | black 70% | Modal barrier |
| `--naki-dormant` / `-plane` | glyph 38% / 12% | glyph 38% / 12% | Disabled content / containers |

ember, moss and honey have the same four roles as tide on the same steps. Every text/plane pair meets WCAG AA.

The named Dart tokens keep their names but emit their role's variable: `primaryColor` → `--naki-tide`, `backgroundColor` → `--naki-ground`, `borderColor` → `--naki-edge`, `errorColor`/`red` → `--naki-ember`, `successColor`/`green` → `--naki-moss`, `warningColor`/`yellow` → `--naki-honey`, `secondaryColor` → `--naki-glyph-quiet`, `disabledColor` → `--naki-dormant`, `disabledBgColor` → `--naki-dormant-plane`.

## Scales

- **pace** (spacing): `--naki-pace-<px>` for 0, 2, 4, 6, 8, 12, 16, 20, 24, 32, 40, 48, 64, 80, 96. `paddingXs`…`paddingLg` and `marginXs`…`marginLg` emit `--naki-pace-8`, `12`, `20`, `40`.
- **round** (radii): `square` 0, `crisp` 4px, `soft` 8px, `gentle` 12px, `plush` 16px, `cushion` 24px, `pebble` 28px, `pill` 9999px. `radiusXs`/`Sm`/`Md`/`Lg`/`Full` emit `crisp`/`soft`/`gentle`/`cushion`/`pill`.
- **lift** (shadows): `rest` (none), `low`, `mid`, `high`, `peak`; stronger in dark mode. `boxShadow` emits `--naki-lift-low`.
- **motion**: `--naki-glide` `cubic-bezier(0.2, 0, 0, 1)`, `--naki-arrive` `cubic-bezier(0.05, 0.7, 0.1, 1)`, `--naki-depart` `cubic-bezier(0.3, 0, 0.8, 0.15)`; `--naki-tempo-blink` 100ms, `quick` 200ms, `calm` 300ms, `slow` 500ms; `--naki-touch-hover` / `-press` (glyph at 8% / 12%) for opt-in states.
- **type**: `--naki-font-<px>` (12–48), `--naki-line-<px>` (16–56), `--naki-face-text` (system font), `--naki-face-code` (system monospace), and roles `--naki-type-<role>-size|line|weight|tracking`: `marquee` 48/56 600, `chapter` 30/36 600, `section` 24/32 600, `clause` 20/28 600, `lead` 16/24 600, `prose` 14/20, `prose-roomy` 16/24, `fine` 12/16, `control` 14/20 500, `control-fine` 12/16 500, `script` 14/21 (code face). Type tokens are mode-independent and emitted once on `:root`.

Values equal in both modes are emitted once on `:root`; values that differ or read another variable stay per mode.

## Build a coordinated theme

```dart
const brandTheme = NakiThemeData(
  colorSeed: ColorSeed(
    tide: Color('#1d4ed8'),
    backgroundColor: Color('#f8fafc'),
    baseTextColor: Color('#0f172a'),
    surfaceVariantColor: Color('#ffffff'),
    focusBorderColor: Color('#2563eb'),
    errorColor: Color('#b91c1c'),
  ),
  typography: TypographyScheme(
    fontFamily: ['Inter', 'system-ui', 'sans-serif'],
    fontSizeMd: Dim.rem(1),
    fontWeightSemiBold: 600,
  ),
  spacing: SpacingScheme(
    paddingMd: Dim.rem(1),
    marginMd: Dim.rem(1),
  ),
  borderWidth: BorderScheme(
    borderColor: Color('#cbd5e1'),
    focusBorderWidth: Dim.px(2),
  ),
  radius: RadiusScheme(
    radiusMd: Dim.rem(0.625),
  ),
  components: ComponentSchemes(
    button: ButtonScheme(height: Dim.rem(2.75)),
    input: InputScheme(height: Dim.rem(2.75)),
    snackbar: SnackbarScheme(borderRadius: Dim.rem(0.625)),
  ),
);
```

Pinned colours (`backgroundColor`, `baseTextColor`, `surfaceVariantColor`…) apply to light mode only when this theme is reused for dark mode. If dark mode needs pins too, give `darkTheme` its own `NakiThemeData`; do not mechanically reuse light surface, border, and text colors.

## Component scheme groups

`ComponentSchemes` groups component overrides by component (`ComponentScheme` on `NakiThemeData.component` is deprecated and removed in 2.0.0):

- Shared flat fields: `textMaxLines`, `glassTint`, `glassRim`, `glassBlur`, `gridGap`, `barrierBlur`, `disabledOpacity`.
- Text and inputs: `input: InputScheme(...)` (`height`, `textColor`, `borderRadius`, `border`, `labelColor`, `fontSize`, `backgroundColor`, `placeholderOpacity`).
- Buttons and dropdowns: `button: ButtonScheme(...)`, `dropdown: DropdownScheme(...)`.
- Feedback and progress: `spinner: SpinnerScheme(...)`, `slider: SliderScheme(...)`, `switchBox: SwitchScheme(...)`, `checkbox: CheckboxScheme(...)`, `radioButton: RadioButtonScheme(...)`.
- Navigation and scrolling: `appBar: AppBarScheme(...)`, `bottomNavigationBar: BottomNavigationBarScheme(...)`, `carouselView: CarouselViewScheme(...)`, `listView: ListViewScheme(...)`.
- Cards and tables: `card: CardScheme(...)`, `table: TableScheme(...)`.
- Code blocks: `codeBlock: CodeBlockScheme(...)` for background, radius, tab group, selected tab and highlighted line colours.
- Deprecated, no effect (hover is opt-in): `ComponentScheme.buttonHoverBgColor`, `fieldHoverColor`, `tableRowHoverColor`, `BorderScheme.fieldHoverBorderWidth`.

Component tokens are their own variables whose defaults read a role (`--naki-card-bg: var(--naki-pane)`), so overriding one never changes a role other components use.
- Overlays and notices: `snackbar: SnackbarScheme(...)` (`offset` is `double?`), `banner: BannerScheme(...)`, `tooltip: TooltipScheme(...)`, `popover: PopoverScheme(...)`, `dialog: DialogScheme(...)` (`barrierColor`), `drawer: DrawerScheme(...)` (`barrierColor`), `bottomSheet: BottomSheetScheme(...)` (`barrierColor`).
- Calendar picker: `calendar: CalendarScheme(...)` sets day cell size, date / weekday / month-year title font sizes (title default `15px`), weekday spacing, and time-stepper size. On screens ≤ 420px each size is capped by its `compact*` counterpart (e.g. `compactCellSize`), which can also be themed; smaller themed values are kept.

```dart
NakiThemeData(
  components: ComponentSchemes(
    calendar: CalendarScheme(cellSize: Dim.px(36), dateFontSize: Dim.px(13)),
  ),
)
```

Use component seeds for systematic defaults. Use a component's `style` (e.g. `CardStyle`) for one component and its children, and component constructor properties for a meaningful one-off exception; a property wins over its style.

## Disabled states

`disabledOpacity` defaults to `1`. Disabled components draw content in `--naki-dormant` (text at 38%) and containers/outlines in `--naki-dormant-plane` (12%). Lower `disabledOpacity` only to also fade content that sets its own colour.

## Semantic token consumption

Prefer context shortcuts for frequently used colors:

```dart
final brand = context.primaryColor;
final foreground = context.textColor;
final surface = context.surfaceColor;
final border = context.borderColor;
final danger = context.errorColor;
final success = context.successColor;
```

For other values, infer the active token object:

```dart
final tokens = context.themeTokens;
final controlHeight = tokens.inputHeight;
final tooltipSurface = tokens.tooltipBgColor.color!;
```

## Review checklist

- Primary content and controls meet contrast requirements in both modes.
- Error, warning, success, selected, disabled, hover, and focus states remain distinct without relying on color alone.
- Focus indicators remain visible on every surface.
- Overlay foregrounds, surfaces, borders, and barriers work together.
- System mode follows preference changes and does not flash an unrelated theme during hydration.
- Custom CSS variables have valid names and mode-specific values where necessary.
