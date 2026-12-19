# Contributing to Naki UI

Thank you for contributing to **Naki UI**! This guide covers the repository
layout, local setup, and quality checks expected on pull requests.

## Prerequisites

- **Dart SDK** `>=3.10.0 <4.0.0`
- **Google Chrome** (for `@TestOn('browser')` tests run via
  `dart test -p chrome`)
- **`jaspr_cli`** (optional, for building or serving `example/`):
  ```shell
  dart pub global activate jaspr_cli
  ```

## Repository Structure

```text
naki_ui/
├── bin/               # Thin CLI entrypoints (`naki_ui`, `skills`)
├── docs/              # docs.page MDX documentation (navigation in `docs.json`)
├── example/           # Standalone Jaspr showcase application
├── integration_test/  # VM tests that check a built site, with JS fixtures
├── lib/
│   ├── naki_ui.dart     # Public UI components barrel
│   ├── framework.dart   # Public framework, lifecycle, and model barrel
│   ├── theme.dart       # Public theming and styling barrel
│   └── src/
│       ├── cli/         # CLI implementation and skill installer
│       ├── components/  # UI components (`app/`, `async/`, `basics/`, `inputs/`, `layout/`, `overlays/`, `painting/`, `responsive/`, `scaffold/`, `scrolling/`, `selection/`, `styling/`) with `index.dart` library roots and one public component per file (except paired `State` / `InheritedComponent` classes), plus `StyleScope` and `MediaQueryProvider`
│       ├── framework/   # Lifecycle, `framework/index.dart`, `inherited/index.dart`, `navigator/` (`Navigator`, routes), overlay stack
│       ├── models/      # Animation, gesture, platform, `naki/index.dart`, `overlays/index.dart`, `scrolling/index.dart`, `styles/index.dart` (style registry and head regions), `styling/index.dart`
│       ├── stub/        # Platform conditional exports (client vs server)
│       ├── styles/      # CSS rules, style registry, text styles, stylesheet helpers, and minified `code_block/` assets (highlight.js and its themes)
│       ├── theme/       # Theme provider and config, `NakiThemeData`, tokens and per-mode tokens, palette and colour families, type roles, scale steps, schemes (`schemes/`)
│       └── utilities/   # Constants, debounce, refraction, storage, `enums/index.dart`, `extensions/index.dart`, `helpers/index.dart`
├── skills/            # Bundled AI agent skills installed by the CLI (`naki-ui-fundamentals`, `naki-ui-theming`, `naki-ui-framework`)
└── test/              # Tests mirroring `lib/src/`
```

### Public API Boundaries

- Consumer imports should only require `package:naki_ui/naki_ui.dart`,
  `package:naki_ui/theme.dart`, and `package:naki_ui/framework.dart`.
- Internal implementation belongs under `lib/src/`. Avoid breaking public barrel
  exports without updating `CHANGELOG.md`, `docs/`, and `skills/`.

## Development & Verification

Install dependencies:

```shell
dart pub get
```

Run formatting, static analysis, and tests before opening a PR:

```shell
dart format .
dart analyze
dart test -p vm
dart test -p chrome
```

To verify the showcase application:

```shell
cd example
dart pub get
dart analyze
jaspr build
```

### CodeBlock deployment regression

This integration suite serves the built example under `/codeblock-check/` and
opens Chrome at the app root and nested URLs, including a trailing-slash route.
It checks actual CSS and highlighter requests, content types, light/dark
colors, hydration,
stylesheet deduplication, and strict 404 handling for missing assets.

Run from the repository root:

```shell
(cd example && jaspr build --dart-define=BASE_PATH=/codeblock-check/)
dart test integration_test/code_block_deployment_test.dart
```

The suite uses installed Google Chrome. Set `CHROME_EXECUTABLE` if Chrome is not
at the default macOS path or available as `google-chrome` on Linux. It runs in
the example-build CI job; it is separate from the default `test/` suites because
it requires a fresh deployment build. The CSS, bundled highlight.js library,
and application JavaScript are served directly from the build output, with no
external highlighting CDN or mock highlighter.

## Coding Conventions

Rules are enforced via `analysis_options.yaml` (`lints` + `jaspr_lints`):

- Use **relative imports** inside `lib/` (`prefer_relative_imports`) and
  `package:naki_ui/...` imports inside `bin/` and `test/`.
- Keep directives ordered (`dart:` -> `package:` -> relative) and alphabetically
  sorted.
- Use single quotes, trailing commas, `const` constructors where possible, and
  explicit return types.
- Keep tests in `test/` under the subfolder mirroring the corresponding
  `lib/src/` module.
- Keep `docs/` and `skills/` in sync when adding or changing public components,
  theme tokens, or framework APIs.

## Submitting a Pull Request

1. Branch from `main` with a focused change set.
2. Ensure all checks above pass locally.
3. Fill out the PR template and link any relevant issue.
