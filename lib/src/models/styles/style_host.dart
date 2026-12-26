part of 'index.dart';

/// Provides one style registry and mounts its [StyleRegion]
/// into [Document.head].
///
/// NakiApp and a standalone Scaffold install this automatically.
///
/// `@client` components on a page rendered by a server-side
/// NakiApp share one registry and style element, so hydrating
/// one keeps the styles of the content around it. The first
/// one to hydrate adds that element after the head's other
/// styles, and it holds only the rules the app's own element
/// does not.
class StyleHost extends StatefulComponent {
  static const _defaultId = nakiStylesId;

  /// Application content whose components register styles.
  final Component child;

  /// Externally owned registry, or null to create an owned registry.
  final StyleRegistry? registry;

  /// Stable head element ID, shared between SSR and client hydration.
  final String id;

  /// Optional CSP nonce applied to the style element.
  final String? nonce;

  /// Creates a style host.
  /// Note: external [registry] is not disposed by the host.
  const StyleHost({
    required this.child,
    this.registry,
    this.id = _defaultId,
    this.nonce,
    super.key,
  });

  @override
  State<StyleHost> createState() => _StyleHostState();
}

class _StyleHostState extends State<StyleHost> {
  /// Shared by every `@client` component of the page, so it is never
  /// disposed. It leaves out what the server's stylesheet already holds.
  static final _client = StyleRegistry()
    .._skipWritten(stylesText(StyleHost._defaultId));

  final _owned = StyleRegistry();

  bool _isClientComponent = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (component.registry != null || component.id != StyleHost._defaultId) {
      return;
    }

    _isClientComponent = isNakiClientComponent(context);

    // `@client` components read the keys, to skip the rules the server wrote
    _owned._listsKeys = !kIsWeb && AppScope.of(context) != null;
  }

  @override
  void dispose() {
    _owned.dispose();
    super.dispose();
  }

  @override
  Component build(BuildContext context) {
    if (component.registry == null && StyleRegistry.maybeOf(context) != null) {
      return component.child;
    }

    return _StyleRegistryScope(
      registry: component.registry ?? (_isClientComponent ? _client : _owned),
      child: NakiFragment([
        Document.head(
          key: ValueKey(this),
          children: [
            StyleRegion(
              id: _isClientComponent ? nakiClientStylesId : component.id,
              nonce: component.nonce,
            ),
          ],
        ),

        component.child,
      ]),
    );
  }
}

class _StyleRegistryScope extends InheritedComponent {
  final StyleRegistry registry;

  const _StyleRegistryScope({required this.registry, required super.child});

  @override
  bool updateShouldNotify(_StyleRegistryScope oldComponent) =>
      oldComponent.registry != registry;
}
