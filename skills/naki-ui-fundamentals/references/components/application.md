# Application and responsive components

Assume the public imports from `references/imports-and-conventions.md`. Add `package:jaspr_router/jaspr_router.dart` for routing.

## NakiApp

Use `NakiApp` once at the application root. It configures document metadata, theme state, default text styling, safe-area behavior, and the home component.

```dart
@client
class App extends StatelessComponent {
  const App({super.key});

  @override
  Component build(BuildContext context) {
    return NakiApp(
      title: 'Acme Portal',
      locale: 'en',
      themeMode: ThemeMode.system,
      cacheThemeMode: true,
      theme: const NakiThemeData(
        colorSeed: ColorSeed(tide: Color('#0f766e')),
      ),
      seo: const SEO(
        title: 'Acme Portal',
        description: 'Manage your Acme account.',
      ),
      home: const Scaffold(
        appBar: AppBar(titleText: 'Acme'),
        body: NakiText('Dashboard'),
      ),
    );
  }
}
```

Provide `home`, `builder`, or both:

- **`home`**: Use when the root component is self-contained or `const` (e.g. `home: const LandingPage(...)`), and does not need immediate access to `BuildContext` provided by `NakiApp`'s inner `NakiThemeProvider` during instantiation.
- **`builder`**: Use `builder: (context, child)` to wrap the root `Navigator` and `OverlayHost` in application-specific inherited providers (`child` is the `Navigator` wrapping `home` or `routes`, or an empty `SizedBox` when omitted). `pageBuilder` is deprecated in favor of `builder`.

Put `NakiApp` below an `@client` boundary when using browser APIs, theme persistence, or client-side navigation.

## NakiApp.router

Use the named constructor for router-managed pages.

```dart
NakiApp.router(
  title: 'Acme Portal',
  basePath: '/',
  routes: [
    Route(
      path: '/',
      name: 'home',
      builder: (context, state) => const HomePage(),
    ),
    Route(
      path: '/settings',
      name: 'settings',
      builder: (context, state) => const SettingsPage(),
    ),
  ],
  errorPage: const PageNotFound(),
)
```

The `basePath` must start with `/`. Include the router returned to `builder` when supplying a custom router wrapper. Client-side SPA navigation requires a hydrated boundary; server-driven multipage routing can render without client navigation.

## Navigator & imperative routes

`NakiApp` and `NakiApp.router` mount `Navigator` above the app's `OverlayHost`. Push typed routes with `Navigator.push`, named routes with `Navigator.pushNamed`, or pop overlays and routes uniformly with `Navigator.pop(context, [result])`:

```dart
final saved = await Navigator.push<bool>(
  context,
  NakiPageRoute(
    settings: const NakiRouteSettings(name: '/edit', arguments: 'item-1'),
    builder: (context) => EditPage(
      onSave: () => Navigator.pop(context, true),
    ),
  ),
);
```

When called inside an active overlay (`showDialog`, `showModalBottomSheet`, `showDatePicker`, `showDateRangePicker`, `showTimePicker`, `showDateAndTimePicker`, or declarative `Dialog`, `BottomSheet`, and modal `Drawer`), `Navigator.pop` closes that overlay first before popping imperative routes or delegating to `RouterState.back()`.

## PageNotFound

Use the default fallback directly or customize its text.

```dart
PageNotFound(
  errorTitle: 'Page unavailable',
  errorText: 'Check the address or return to the dashboard.',
  action: Button.text(
    'Back to dashboard',
    onTap: () => Navigator.of(context).pushReplacementNamed('/'),
  ),
)
```

`action` is shown centred below `errorText`, usually a button or link back into the app; nothing is shown when it is `null`.

Pass it to `NakiApp.router.errorPage` when the standard route fallback needs product-specific copy.

## MediaQueryProvider

Use this client-side provider to expose viewport width, height, and orientation to descendants.

```dart
MediaQueryProvider(
  builder: (context) {
    final width = MediaQueryProvider.width(context) ?? 0;
    final orientation =
        MediaQueryProvider.orientation(context) ?? Orientation.unknown;

    return NakiText('$width px — ${orientation.name}');
  },
)
```

Initial values can be unavailable before the browser observer reports a size. Handle `null` or use `MediaQueryProvider.of(context)` for the complete `MediaQueryData` object.

To observe a component rather than the viewport, provide a unique `id`. The provider wraps and measures the component returned by the builder:

```dart
MediaQueryProvider(
  id: 'account-panel-observer',
  builder: (context) {
    final width = MediaQueryProvider.widthOf(context) ?? 0;

    return Container(
      child: NakiText('Panel width: $width px'),
    );
  },
)
```

Do not set a conflicting ID on the returned component. Use `widthOf`, `heightOf`, and `orientationOf` only for a provider configured with `id`.

## MediaQueryData

`MediaQueryData` is the inherited component installed by `MediaQueryProvider`. Normally read it instead of constructing it:

```dart
final media = MediaQueryProvider.of(context);
final width = media?.width?.value;
final height = media?.height?.value;
final orientation = media?.orientation ?? Orientation.unknown;
```

Construct `MediaQueryData` directly only when implementing a compatible custom provider and preserving its `isComponent` meaning.
