part of 'index.dart';

/// Provides one style registry and mounts its [StyleRegion]
/// into [Document.head].
///
/// NakiApp and a standalone Scaffold install this automatically.
///
/// Islands (`@client` components on a page rendered by a
/// server-side NakiApp) share one registry and style element,
/// so hydrating an island keeps the styles of the content
/// around it. The server leaves that element after the app's
/// own, so the stylesheets linked after it still win.
class StyleHost extends StatefulComponent {
  static const _defaultId = 'naki-styles';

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
  /// Shared by every island of the page, so it is never disposed.
  static final _island = StyleRegistry();

  final _owned = StyleRegistry();

  bool _isIsland = false;

  /// Whether this is a server-side NakiApp's host.
  bool _hostsIslands = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (component.registry != null || component.id != StyleHost._defaultId) {
      return;
    }

    _isIsland = isNakiIsland(context);
    _hostsIslands = !kIsWeb && AppScope.of(context) != null;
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
      registry: component.registry ?? (_isIsland ? _island : _owned),
      child: NakiFragment([
        Document.head(
          key: ValueKey(this),
          children: [
            StyleRegion(
              id: _isIsland ? nakiIslandStylesId : component.id,
              nonce: component.nonce,
            ),

            if (_hostsIslands)
              const Component.element(tag: 'style', id: nakiIslandStylesId),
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
