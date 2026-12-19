# Layout components

## Align

Position one child within the available box.

```dart
const Align(
  alignment: Alignment.bottomRight,
  widthFactor: 1,
  heightFactor: 1,
  child: NakiText('Bottom right'),
)
```

Use `widthFactor` and `heightFactor` only when the aligned box should size relative to its child. Give the parent explicit constraints when alignment needs visible free space.

## AspectRatio

Constrain a child to a predefined ratio.

```dart
const AspectRatio(
  aspectRatio: AspectRatioType.ratio16_9,
  child: Image('images/video-cover.webp', fit: ObjectFit.cover),
)
```

Available ratios include 16:9, 4:3, 1:1, 3:2, 9:16, 4:5, 21:9, and 1:2, plus descriptive aliases such as `youtubeVideo`, `stories`, and `cinematic`.

## Flexible

Allow a direct child of `Row` or `Column` to use available main-axis space without requiring it to fill that space.

```dart
const Row(
  children: [
    Flexible(
      flex: 2,
      fit: FlexFit.loose,
      child: NakiText('Flexible content'),
    ),
    NakiText('Fixed content'),
  ],
)
```

`flex` must be greater than zero. `Flexible` must be a direct child of a non-scrollable `Row` or `Column` because a scrollable main axis is unbounded.

## Expanded

Force a direct flex child to fill its allocated main-axis space.

```dart
const Row(
  children: [
    Expanded(child: NakiText('Fills remaining width')),
    NakiText('Trailing'),
  ],
)
```

`Expanded` is equivalent to `Flexible(fit: FlexFit.tight)`. Do not use it in a scrollable flex container.

## Padding

Inset a child within its box.

```dart
const Padding(
  padding: EdgeInsets.symmetric(
    horizontal: Dim.px(24),
    vertical: Dim.px(12),
  ),
  child: NakiText('Padded content'),
)
```

Use `Padding` for internal spacing and `Margin` for external separation.

## Margin

Add space outside a child.

```dart
const Margin(
  margin: EdgeInsets.only(bottom: Dim.px(16)),
  child: Card(child: NakiText('Card with outer spacing')),
)
```

Avoid stacking adjacent margins when a parent `spacing` or `gap` expresses the layout more clearly.

## SizedBox

Give a child explicit width or height, or insert fixed space.

```dart
const Row(
  children: [
    NakiText('Leading'),
    SizedBox.width(Dim.px(12)),
    SizedBox(
      width: Dim.px(120),
      height: Dim.px(40),
      child: NakiText('Sized'),
    ),
  ],
)
```

Use `SizedBox.square(size: ...)` for a square (`SizedBox.fromSize` is deprecated) and `.height` or `.width` for one-axis spacing.

## Stack

Layer children in one positioning context. Supports alignment, sizing constraints (`fit`), and explicit dimensions.

```dart
Stack(
  alignment: Alignment.center,
  fit: StackFit.loose,
  width: Dim.px(320),
  height: Dim.px(200),
  children: [
    Image('images/cover.webp', alt: 'Coastal landscape'),
    Positioned.badge(
      child: Container(
        decoration: BoxDecoration(
          color: const Color('rgba(15, 23, 42, 0.8)'),
          padding: const EdgeInsets.symmetric(horizontal: Dim.px(8), vertical: Dim.px(4)),
          borderRadius: BorderRadiusData.all(const Dim.px(4)),
        ),
        child: const NakiText('New', style: TextStyle(color: Colors.white)),
      ),
    ),
    Positioned.bottom(
      child: Card(child: NakiText('Featured')),
    ),
  ],
)
```

- `alignment`: Controls placement of non-positioned children (`Alignment.topLeft` by default).
- `fit`: Sizing constraint behavior using `StackFit`:
  - `StackFit.loose` (default): Children size to their content/intrinsic size.
  - `StackFit.expand`: Children stretch to fill 100% width and height.
  - `StackFit.passthrough`: Inherits sizing constraints unmodified.
- `width` / `height`: Optional explicit dimensions on the stack container.

## Positioned

Place one stack child by edges, explicit size, or transform offsets.

```dart
// Standard insets
const Positioned(
  top: Dim.px(8),
  right: Dim.px(8),
  width: Dim.px(96),
  transform: 'translate(50%, -50%)',
  child: NakiText('Top right'),
)

// Convenient named constructors
Positioned.fill(child: BackdropFilter(...))
Positioned.center(child: Spinner())
Positioned.centerHorizontal(top: Dim.px(16), child: NakiText('Centered Title'))
Positioned.centerVertical(left: Dim.px(16), child: Icon(MaterialIcons.icon_round_arrow_back))
Positioned.badge(child: NotificationDot())
Positioned.topLeft(child: Icon(MaterialIcons.menu))
Positioned.topRight(child: Icon(MaterialIcons.close))
Positioned.bottomLeft(child: NakiText('Bottom Left'))
Positioned.bottomRight(child: NakiText('Bottom Right'))
Positioned.top(height: Dim.px(56), child: HeaderBar())
Positioned.bottom(height: Dim.px(48), child: ActionBar())
```

Use only as a direct `Stack` child. Avoid setting conflicting edge and size combinations unless the intended stretch behavior is clear.

## Wrap

Move children onto additional runs when the main axis has insufficient space.

```dart
const Wrap(
  direction: Direction.horizontal,
  spacing: 8,
  runSpacing: 8,
  children: [
    Card(child: NakiText('Design')),
    Card(child: NakiText('Engineering')),
    Card(child: NakiText('Research')),
  ],
)
```

Use `alignment` for placement along each run and `crossAxisAlignment` within a run. Prefer `Row` when wrapping must never occur.

## SafeArea

Apply browser environment safe-area insets around content.

```dart
const SafeArea(
  left: true,
  top: true,
  right: true,
  bottom: true,
  child: Scaffold(body: NakiText('Safe content')),
)
```

Disable an edge only when another layout layer already handles that inset.

## Container

Combine constraints and a typed `BoxDecoration` around one child.

```dart
Container(
  constraints: const SizeConstraints(
    width: Dim.percent(100),
    maxWidth: Dim.px(720),
  ),
  decoration: BoxDecoration(
    color: context.surfaceColor,
    borderRadius: BorderRadiusData.all(Dim.px(12)),
    padding: const EdgeInsets.all(Dim.px(20)),
  ),
  child: const NakiText('Container content'),
)
```

## Card

Create an elevated, outlined, or filled Material-inspired surface.

```dart
Card.outlined(
  padding: const EdgeInsets.all(Dim.px(16)),
  decoration: BoxDecoration(borderRadius: BorderRadiusData.all(Dim.px(12))),
  onTap: openInvoice,
  child: const Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 4,
    children: [
      Bold('Invoice #1042'),
      NakiText('Due 30 September'),
    ],
  ),
)
```

Use `Card()` for elevation, `Card.outlined` for a flat bordered surface, `Card.filled` for a tonal surface, and `Card.glass` for a translucent surface over an image or gradient. If `onTap` makes the whole card interactive, ensure the content and surrounding context expose its role and accessible name; prefer a naki Button when appropriate.

`Card.glass` tints and blurs what is behind it, so place it over an image or a gradient. `color` sets the tint:

```dart
Card.glass(
  padding: const EdgeInsets.all(Dim.px(16)),
  child: const NakiText('Featured'),
)
```

A glass surface nested inside the card only sees the card, not the page. `Dialog(glass: true)` uses the same surface, and both read these `ComponentSchemes` fields:

| `ComponentSchemes` field | CSS variable        | Default                |
| ----------------------- | ------------------- | ---------------------- |
| `glassTint`             | `--naki-glass-tint` | `60%`                  |
| `glassRim`              | `--naki-glass-rim`  | `100%` (`40%` in dark) |
| `glassBlur`             | `--naki-glass-blur` | `16px`                 |

Both turn opaque for `prefers-reduced-transparency` and `prefers-contrast: more`, and fall back to an outline for `forced-colors`. `Card.glass` reads its blur from `cardGlassBlur` and `Dialog(glass: true)` from `dialogGlassBlur`; both default to `glassBlur`.

Cards have no hover state unless `hoverShadow` (or `CardStyle.hoverShadow`) is set. Theme tokens: `cardBackgroundColor` (`--naki-card-bg`, default `--naki-pane`), `cardBorderColor` (`--naki-card-border-color`, outlined cards, default `--naki-seam`), `cardBorderRadius` (`--naki-card-border-radius`, default `--naki-radius-md`), `cardGlassBlur` (`--naki-card-glass-blur`). `style: CardStyle(...)` overrides them for one card; `Card` properties such as `color` and `borderRadius` win over both.

## ExpansionPanel

Configure one item consumed by `ExpansionPanelList`. It is a data object rather than a standalone rendered component.

```dart
const ExpansionPanel(
  header: NakiText('Shipping details'),
  body: NakiText('Delivery takes two to four business days.'),
  isExpanded: true,
)
```

Provide either `header` or `headerBuilder`. Use `headerBuilder` when header content changes with expansion state. Use `ExpansionPanel.radio(value: ...)` with a radio list and provide a unique value.

## ExpansionPanelList

Render controlled or internally managed accordion panels.

```dart
ExpansionPanelList(
  allowMultiple: true,
  expansionCallback: (index, expanded) {
    logExpansion(index, expanded);
  },
  children: const [
    ExpansionPanel(
      header: NakiText('Account'),
      body: NakiText('Account settings'),
    ),
    ExpansionPanel(
      header: NakiText('Privacy'),
      body: NakiText('Privacy settings'),
    ),
  ],
)
```

Use `ExpansionPanelList.radio(initialOpenPanelValue: ...)` with `ExpansionPanel.radio` when exactly one item can be open and items have stable values. Use `allowMultiple` only on the default constructor.

## ExpansionTile

Create one self-contained disclosure with optional leading, subtitle, trailing, and child content.

```dart
const ExpansionTile(
  title: NakiText('Advanced settings'),
  subtitle: NakiText('Network and cache controls'),
  childrenPadding: EdgeInsets.all(Dim.px(16)),
  children: [
    NakiText('Advanced content'),
  ],
)
```

Use `initiallyExpanded` only for initial state. Observe changes with `onExpansionChanged`. Use `ExpansionPanelList` when coordinating several related panels.

## NakiFragment

> `FragmentScope` is deprecated and will be removed in `v2.0.0`. Use `NakiFragment` instead.

Group multiple child components directly under the parent without inserting any HTML or custom wrapper element, while safely supporting nesting, reordering, removal, and replacement.

```dart
const NakiFragment(
  [
    NakiText('Hello'),
    Container(
      child: Column(
        children: [
          NakiText('About Us'),
        ],
      ),
    ),
  ],
)
```

Pass the child list positionally (`NakiFragment([...])`). Use `const SizedBox()` when you need an empty placeholder. Children attach straight into the parent DOM node, so flex and grid layouts apply natively.

## NakiWrapElement

Use `NakiWrapElement` (not Jaspr's `Component.wrapElement`) to build custom wrapper components. Like `wrapElement` it adds `classes`, `styles`, `attributes`, `id` and `events` to the child's element without rendering one of its own; unlike it, it keeps the props of an enclosing wrapper, so it nests with `Opacity`, `Transform`, `Padding` and the other Naki wrappers.

```dart
class Highlight extends StatelessComponent {
  const Highlight({required this.child});

  final Component child;

  @override
  Component build(BuildContext context) =>
      NakiWrapElement(classes: 'highlight', child: child);
}
```

Verified server output for `Opacity(0.5) > Transform.rotate(-30) > Highlight > Padding(8px) > NakiText('All apply')`:

| `Highlight` built with | Rendered `<naki-text>` | Outer `Opacity` / `Transform` |
| --- | --- | --- |
| `Component.wrapElement` | `class="highlight naki-text" style="padding: 8px"` | lost |
| `NakiWrapElement` | `class="naki-opacity naki-transform highlight naki-text" style="--naki-opacity: 0.5; --naki-transform: rotate(-30deg); padding: 8px"` | kept |

- Gains: every wrapper's props survive a chain; all `classes` are kept; listeners for the same event all run, outermost first.
- Tradeoffs: for the same style, attribute or `id`, the inner wrapper wins (`Padding(8)` around `Padding(4)` gives 4px, not 12px); the child's own props and listeners win over all wrappers; one plain `Component.wrapElement` in the chain breaks it; the child must render exactly one element (a bare text node gets nothing, a fragment spreads the props to every element).

## StyleScope

Wrap a custom component in `StyleScope` to add its CSS rules to the page while it is shown, without a wrapper element. Naki components gather their rules this way into one `<style id="naki-styles">` in the head under `NakiApp` or a standalone `Scaffold`.

```dart
StyleScope(
  id: 'price-tag',
  rules: [css('.price-tag').styles(raw: {'padding': '2px 8px'})],
  child: span(classes: 'price-tag', [Component.text(price)]),
)
```

Scopes with the same `id` share one copy of their rules until the last one unmounts; `priority` orders the cascade (higher later, default 0). Keep per-instance values inline, not in `rules`.
