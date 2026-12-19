# Naki UI

Naki UI is a Material-inspired library of 90+ components for building fast,
responsive web apps with [Jaspr](https://jaspr.site). If you know Flutter, you
already know most of it: `Scaffold`, `Column`, `ListView`, `showDialog` and
friends work the way you expect, rendered as plain HTML and CSS.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/makanakidev/naki_ui/main/docs/assets/logo-dark.jpg">
    <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/makanakidev/naki_ui/main/docs/assets/logo-light.jpg">
    <img alt="Naki UI Logo" src="https://raw.githubusercontent.com/makanakidev/naki_ui/main/docs/assets/logo-dark.jpg" width="400">
  </picture>
</p>

<p align="center">
  <a href="https://docs.page/makanakidev/naki_ui"><strong>Documentation</strong></a> &nbsp;&bull;&nbsp;
  <a href="https://demo.nakiui.dev"><strong>Live Demo</strong></a> &nbsp;&bull;&nbsp;
  <a href="https://github.com/makanakidev/naki_ui/blob/main/CONTRIBUTING.md"><strong>Contributing</strong></a> &nbsp;&bull;&nbsp;
  <a href="https://github.com/makanakidev/naki_ui/pulls"><strong>Pull Requests</strong></a>
</p>

> **⚠️ 1.1.0 has breaking changes.** Read the
> [breaking changes](https://docs.page/makanakidev/naki_ui/changelog#110-2026-12-19)
> before you upgrade.

## Features

- 🧱 **Flutter-style API:** Compose `Scaffold`, `Column`, `Row`, `Stack`,
  `ListView`, `Card` and 90+ more components with the names and arguments you
  already know.
- 💬 **Overlays without boilerplate:** `showDialog`, `showCustomDialog`,
  `showDatePicker`, `showDateRangePicker`, `showTimePicker`,
  `showModalBottomSheet`, and `showSnackbar` return results like Flutter's,
  closing with `Navigator.pop(context, result)`.
- 🧭 **Imperative & URL navigation:** Push and pop `NakiPageRoute`s or named
  routes with `Navigator`, seamlessly integrated with `NakiApp.router` and modal
  overlays.
- 🎨 **Theming:** Light, dark and system modes, color seeds, design tokens as CSS
  variables, and a smooth theme switch.
- 🪟 **Glass surfaces:** Frosted and liquid glass navigation bars, glass cards
  and dialogs, with fallbacks for reduced transparency and higher contrast.
- 📱 **Mobile-first:** Every component respects safe areas and Safari's
  collapsing toolbars, and responsive builders work with pure CSS.
- ⚡ **Server and static rendering:** Purely visual components render on the
  server with zero JavaScript; interactive subtrees hydrate under `@client`.

---

## Installation

```yaml
dependencies:
  jaspr: ^0.23.5
  naki_ui: ^1.1.0
```

```shell
dart pub get
```

Naki UI has three entry points:

| Import                           | What it gives you                                                 |
| :------------------------------- | :---------------------------------------------------------------- |
| `package:naki_ui/naki_ui.dart`   | Components and the `show*` overlay functions                      |
| `package:naki_ui/theme.dart`     | Theme data, `TextStyle`, `EdgeInsets`, `Gradient` and styling     |
| `package:naki_ui/framework.dart` | Controllers, gestures, enums, `PlatformData` and lifecycle mixins |

---

## Quick start

Wrap your app in `NakiApp` (or `NakiApp.router` for multiple routes). It sets up
the theme, document metadata and the overlay layer that `showDialog` and friends
render into.

```dart
import 'package:jaspr/dom.dart'; // Color
import 'package:jaspr/jaspr.dart';
import 'package:naki_ui/framework.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/theme.dart';

@client
class App extends StatelessComponent {
  const App({super.key});

  @override
  Component build(BuildContext context) {
    return NakiApp(
      themeMode: ThemeMode.system,
      theme: const NakiThemeData(
        colorSeed: ColorSeed(tide: Color('#0f766e')),
      ),
      seo: const SEO(title: 'My App'),
      home: Scaffold(
        appBar: const AppBar(titleText: 'Naki UI'),
        body: Column(
          spacing: 16,
          children: [
            const Heading('Welcome'),
            Button.text('Get started', onTap: () => print('Tapped')),
          ],
        ),
      ),
    );
  }
}
```

With routing, pass `routes` from `jaspr_router` instead of `home`:

```dart
NakiApp.router(
  routes: [
    Route(path: '/', builder: (context, state) => const HomePage()),
    Route(path: '/settings', builder: (context, state) => const SettingsPage()),
  ],
)
```

### When to use `home` vs. `builder`

- **Use `home`** (or `routes` on `NakiApp.router`) to supply your app's page
  content. Wrap the page in a `Builder` component if it needs `NakiApp`'s
  `BuildContext` (e.g. `context.toggleTheme`) directly in its constructor.
- **Use `builder`** (`(context, child)`) to wrap the root `Navigator` and
  overlays with app-wide `InheritedComponent`s or providers so they stay
  accessible across routes, pushed `NakiRoute`s, and overlay portals
  (`showDialog`, `showModalBottomSheet`, `showSnackbar`):

```dart
NakiApp(
  home: const HomePage(),
  builder: (context, child) {
    return MyAppScope(child: child!);
  },
)
```

Always return `child!` inside `builder`. When `home` and `routes` are omitted,
`child` is a `Navigator` wrapping an empty `SizedBox`.

> [!IMPORTANT]
> In Jaspr `static` or `server` mode, mark the top of each interactive subtree
> with `@client`. Event handlers, overlays, controllers and theme switching only
> work inside one. Arguments that cross the boundary must be serializable, so
> don't pass functions or components into a `@client` component.

---

## Dialogs, bottom sheets and snackbars

Show an overlay from any `BuildContext` below a `NakiApp` or `Scaffold`. No
controller, no state, and the future completes with the value it closed with:

```dart
// A dialog configured with Dialog arguments directly; use showCustomDialog(context, builder) for a custom root component.
final delete = await showDialog<bool>(
  context: context,
  title: 'Delete item?',
  barrierDismissible: true,
  actions: (context) => [
    Button.text('Cancel', onTap: () => Navigator.pop(context, false)),
    Button.text('Delete', onTap: () => Navigator.pop(context, true)),
  ],
);

// A modal bottom sheet: the builder returns its content.
final target = await showModalBottomSheet<String>(
  context: context,
  builder: (context) => Column(
    children: [
      Button.text('Messages', onTap: () => Navigator.pop(context, 'messages')),
      Button.text('Mail', onTap: () => Navigator.pop(context, 'mail')),
    ],
  ),
);

// A snackbar. Showing another replaces it; closeSnackbar() closes it early.
showSnackbar(context, const Snackbar(content: NakiText('Saved')));

// Modal date, date-range, and time pickers.
final date = await showDatePicker(
  context: context,
  initialDate: DateTime.now(),
);
final range = await showDateRangePicker(context: context);
final time = await showTimePicker(context: context);
```

Both futures complete with `null` when the barrier or `Escape` key dismisses the
overlay. Pass the builder's `context` to `Navigator.pop(context, result)` (or
the typed `closeDialog`, `closeModalBottomSheet`, `closeDatePicker`,
`closeDateRangePicker`, and `closeTimePicker` helpers), not the page's.

For an overlay that lives in your component tree, pass an `OverlayController`
instead:

```dart
final controller = OverlayController();

Column(
  children: [
    Button.text('Open', onTap: controller.open),
    Dialog(controller: controller, title: 'Hello'),
  ],
)
```

`Drawer`, `Popover` and `Tooltip` complete the overlay set. Popovers and
tooltips flip and slide to stay on screen and clear of the app bars.

---

## Navigation

`NakiApp` mounts a Flutter-style `Navigator` above your app, so you can push and
pop imperative `NakiPageRoute`s or named routes alongside `NakiApp.router`:

```dart
final saved = await Navigator.push<bool>(
  context,
  NakiPageRoute(
    settings: const NakiRouteSettings(name: '/edit', arguments: itemId),
    builder: (context) => EditPage(
      onSave: () => Navigator.pop(context, true),
    ),
  ),
);
```

Calling `Navigator.pop(context, [result])` closes the nearest active overlay
first when inside one, otherwise pops the top imperative route, or delegates to
`RouterState.back()` when inside `NakiApp.router`.

---

## Theming

Pick colors with a seed, then switch modes from anywhere:

```dart
NakiApp(
  themeMode: ThemeMode.system,
  cacheThemeMode: true, // remembers the user's choice
  theme: const NakiThemeData(colorSeed: ColorSeed(tide: Color('#0f766e'))),
  darkTheme: const NakiThemeData(colorSeed: ColorSeed(tide: Color('#14b8a6'))),
  home: const HomePage(),
)

// Anywhere below it:
Button.text('Toggle theme', onTap: context.toggleTheme);
context.setTheme(ThemeMode.dark);
final text = context.textColor; // typed shortcuts for theme tokens
```

Wrap a subtree in `NakiThemeProvider` to give it a different theme.

### Glass

```dart
Card.glass(child: NakiText('Frosted card'));

Dialog(controller: controller, glass: true, title: 'Glass dialog');

BottomNavigationBar(
  type: BottomNavigationBarType.liquidGlass, // or frostedGlass
  items: const [
    BottomNavigationBarItem(icon: LucideIcons.icon_house, label: 'Home'),
    BottomNavigationBarItem(icon: LucideIcons.icon_search, label: 'Search'),
  ],
)
```

Tune them with the `glassTint`, `glassRim`, `glassBlur` and `bottomNavbarGlass*`
theme properties. Liquid glass bends the content behind it in Chromium and falls
back to frosted glass elsewhere.

---

## Layout and scrolling

`Column` and `Row` take a `spacing` argument, so you rarely need spacers:

```dart
Column(
  spacing: 16,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [Heading('Title'), NakiText('Body')],
)
```

`ListView.builder` and `GridView.builder` render large collections in batches:

```dart
ListView.builder(
  itemCount: 1000,
  initialItemCount: 24,
  loadMoreItemCount: 24,
  itemBuilder: (context, index) => NakiText('Item $index'),
)
```

`Scaffold` places its `AppBar`, `BottomNavigationBar`, `Drawer` and `Sidebar`
inside the device's safe areas, and keeps them there while Safari's toolbar
collapses.

---

## Forms and inputs

`TextField`, `FormBuilder`, `AutoCompleteField`, `SegmentedInput` (PINs and
one-time codes), `Checkbox`, `RadioButton`, `Switch`, `Slider`, `Dropdown` and
`Calendar`, all with validation built in. `Calendar` picks dates, times or
ranges:

```dart
Calendar(
  id: 'trip-dates',
  type: CalendarType.range,
  rangeValidator: (days) => days == null ? 'Select your dates' : null,
  onSelectedRange: (days) => print('${days.first} to ${days.last}'),
)
```

---

## Responsive layouts

`ResponsiveLayout` swaps layouts with CSS media queries, so it renders on the
server with no layout shift (`ResponsiveBuilder` is deprecated and will be
removed in `v2.0.0`):

```dart
ResponsiveLayout(
  mobile: const MobileNav(),
  tablet: const TabletNav(),
  desktop: const DesktopNav(),
)
```

Use `BreakPointWrapper(minWidth: 640, maxWidth: 1024, child: ...)` for custom
ranges, `MediaQueryProvider` to measure an element, and `PlatformData()` for the
OS, browser and form factor.

---

## Agent skills

Naki UI ships skills that teach coding agents its API. Activate the CLI and
install them for your agent:

```shell
dart pub global activate naki_ui
naki_ui skills --claude-code   # or --cursor, --antigravity, --copilot, ...
```

It installs `naki-ui-fundamentals`, `naki-ui-framework` and `naki-ui-theming`,
plus the companion Jaspr skills (skip them with `--no-jaspr`).

<details>
<summary><b>Supported agents and CLI options</b></summary>

<br>

| Agent              | CLI Flag                    | Option (`--agent`) | Destination Directory |
| :----------------- | :-------------------------- | :----------------- | :-------------------- |
| **Antigravity**    | `--antigravity`             | `antigravity`      | `.agents/skills`      |
| **Cursor**         | `--cursor`                  | `cursor`           | `.cursor/skills`      |
| **Claude Code**    | `--claude-code`, `--claude` | `claude-code`      | `.claude/skills`      |
| **Cline**          | `--cline`                   | `cline`            | `.cline/skills`       |
| **Codex**          | `--codex`                   | `codex`            | `.agents/skills`      |
| **GitHub Copilot** | `--copilot`                 | `copilot`          | `.github/skills`      |
| **Command Code**   | `--command-code`            | `command-code`     | `.commandcode/skills` |
| **OpenCode**       | `--opencode`                | `opencode`         | `.opencode/skills`    |
| **Continue**       | `--continue`                | `continue`         | `.continue/skills`    |
| **Windsurf**       | `--windsurf`                | `windsurf`         | `.windsurf/skills`    |
| **General**        | `--general`, `--generic`    | `general`          | `.agents/skills`      |

- `--list` / `-l`: List the available skills.
- `--skill <name>`: Install or remove one skill.
- `--target <path>`: Install to a custom directory.
- `--all`: Install for every agent detected in the workspace.
- `--force` / `-f`: Overwrite skills even if unchanged.
- `--dry-run`: Preview the changes.
- `--clean` / `--remove`: Remove installed Naki UI skills.
- `--[no-]jaspr`: Install the companion Jaspr skills (on by default).

</details>

---

## Learn more

- [Documentation](https://docs.page/makanakidev/naki_ui): every component, with
  examples.
- [Live demo](https://demo.nakiui.dev): the showcase app from
  `example/`.
- [Changelog](CHANGELOG.md)

## Contributing

Contributions are welcome, and so are pull requests. Bug reports, fixes, new
components, docs and examples all help. Open an
[issue](https://github.com/makanakidev/naki_ui/issues) to report a bug or
discuss a larger change, and read [CONTRIBUTING.md](CONTRIBUTING.md) for the
local setup and the checks a pull request should pass.

## License

MIT. See [LICENSE](LICENSE).
