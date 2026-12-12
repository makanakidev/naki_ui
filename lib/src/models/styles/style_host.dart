part of 'index.dart';

/// Provides one style registry and mounts its [StyleRegion] in [Document.head].
///
/// NakiApp and a standalone Scaffold install this automatically.
class StyleHost extends StatefulComponent {
  /// Application content whose components register styles.
  final Component child;

  /// Externally owned registry, or null to create an owned registry.
  final StyleRegistry? registry;

  /// Stable head element ID, shared between SSR and client hydration.
  final String id;

  /// Optional CSP nonce applied to the style element.
  final String? nonce;

  /// Creates a style host. External registries are not disposed by the host.
  const StyleHost({
    required this.child,
    this.registry,
    this.id = 'naki-styles',
    this.nonce,
    super.key,
  });

  @override
  State<StyleHost> createState() => _StyleHostState();
}

class _StyleHostState extends State<StyleHost> {
  final _owned = StyleRegistry();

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
      registry: component.registry ?? _owned,
      child: NakiFragment([
        Document.head(
          key: ValueKey(this),
          children: [StyleRegion(id: component.id, nonce: component.nonce)],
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
