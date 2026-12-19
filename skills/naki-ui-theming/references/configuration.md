# Theme configuration recipes

## Configure `NakiApp`

Use the application component when it already owns global setup:

```dart
NakiApp(
  title: 'Storefront',
  themeMode: ThemeMode.system,
  cacheThemeMode: true,
  theme: const NakiThemeData(
    colorSeed: ColorSeed(tide: Color('#0f766e')),
    typography: TypographyScheme(
      fontFamily: ['Inter', 'sans-serif'],
    ),
  ),
  home: const HomePage(),
)
```

One `tide` seed re-themes every component in both modes: without `darkTheme`, dark mode reuses `theme`, seeding the colour families from it and taking its own dark tones. Add `darkTheme` only when dark mode needs exact colours of its own:

```dart
darkTheme: const NakiThemeData(
  colorSeed: ColorSeed(
    tide: Color('#2dd4bf'),
    primary: Color('#2dd4bf'), // pins --naki-tide exactly
  ),
),
```

Pinning fields (`primary`, `baseTextColor`, `backgroundColor`, `borderColor`…) set a role to an exact colour; check its contrast yourself, since the family steps no longer guarantee it. A pinned colour in `theme` is not applied to dark mode when `darkTheme` is omitted.

## Configure a root without `NakiApp`

```dart
NakiThemeProvider.fromConfig(
  configuration: const ThemeConfig(
    initialMode: ThemeMode.system,
    cacheThemeMode: true,
    theme: NakiThemeData(colorSeed: ColorSeed(tide: Color('#0f766e'))),
  ),
  builder: (context) => const ApplicationShell(),
)
```

There must be only one configured theme root. Do not wrap `NakiApp` in another `NakiThemeProvider.fromConfig`.

## Select a mode for a local subtree

Use the unconfigured constructor for previews or deliberately isolated regions:

```dart
NakiThemeProvider(
  mode: ThemeMode.dark,
  builder: (context) => const CheckoutPreview(),
)
```

This selects the dark data established by the configured root; it does not define a second set of global schemes.

## Consume active theme values

Resolve values during `build`, not in a constructor or global variable:

```dart
@override
Component build(BuildContext context) {
  final tokens = context.themeTokens;

  return Container(
    decoration: BoxDecoration(
      color: tokens.surfaceVariantColor.color,
      border: BorderData(color: context.borderColor),
    ),
    child: NakiText(
      'Account',
      style: TextStyle(color: context.textColor),
    ),
  );
}
```

Use a semantic context shortcut when one exists. Use `themeTokens` for dimensions or less common tokens.

## Change the active mode

```dart
Row(
  spacing: 8,
  children: [
    Button.text('Use light', onTap: () => context.setTheme(ThemeMode.light)),
    Button.text('Use dark', onTap: () => context.setTheme(ThemeMode.dark)),
    Button.text('Use system', onTap: () => context.setTheme(ThemeMode.system)),
    Button.text('Cycle theme', onTap: context.toggleTheme),
  ],
)
```

Mode changes silently do nothing without a provider ancestor. Cached restoration and system-preference observation depend on browser APIs, so keep controls inside client-capable application code.

## Add a custom CSS property

The `styles` map injects values for its mode:

```dart
const NakiThemeData(
  styles: {
    '--app-brand-gradient': 'linear-gradient(135deg, #0f766e, #14b8a6)',
  },
)
```

Use valid CSS custom-property names. Prefer a typed seed when Naki already exposes the concept.

## Override one component

Prefer a component's `style` over a theme change when only one component (and its children) should differ:

```dart
Card(
  style: const CardStyle(
    backgroundColor: Color('#f0fdfa'),
    hoverShadow: Shadow.medium,
  ),
  child: const NakiText('Featured'),
)
```

The style sets the component's token variables inline. A property of the component itself (`Card.color`) still wins over the style.

## Migrate from `LightThemeData` / `DarkThemeData`

- `NakiApp(lightTheme: LightThemeData(...))` → `NakiApp(theme: NakiThemeData(...))`.
- `DarkThemeData(...)` → `NakiThemeData(...)`.
- `ThemeConfig(lightThemeData:, darkThemeData:)` → `ThemeConfig(theme:, darkTheme:)`.
- Code that read `.variables` or `.tideValue` off a theme object reads `context.themeTokens` instead.
- A `lightTheme` without a `darkTheme` used to leave dark mode on the defaults; now dark mode is seeded from `theme`. Pass an explicit `darkTheme: const NakiThemeData()` to keep the default dark colours.
