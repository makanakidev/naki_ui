part of 'index.dart';

/// Renders the nearest [StyleRegistry] into one reactive style element.
///
/// Mount inside [Document.head], normally through [StyleHost].
/// On the server, CSS is read during final serialization,
/// after asynchronous descendants have registered.
///
/// In the browser, batched registry notifications update
/// the text. Structured rules use compact CSS while
/// preserving selectors and values.
class StyleRegion extends StatefulComponent {
  /// Stable style element ID used to reconcile
  /// the server-rendered element.
  final String id;

  /// Optional CSP nonce for this inline stylesheet.
  final String? nonce;

  /// Creates a region for the nearest registry.
  const StyleRegion({
    this.id = 'naki-styles',
    this.nonce,
    super.key,
  });

  @override
  State<StyleRegion> createState() => _StyleRegionState();
}

class _StyleRegionState extends State<StyleRegion> {
  StyleRegistry? _registry;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final registry = StyleRegistry.maybeOf(context);
    if (identical(registry, _registry)) return;

    _registry?.removeListener(_changed);
    _registry = registry;

    // SSR cannot schedule frames.
    // Its lazy render text reads the final CSS.
    if (kIsWeb) registry?.addListener(_changed);
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _registry?.removeListener(_changed);
    super.dispose();
  }

  @override
  Component build(BuildContext context) {
    return styleRegionElement(
      id: component.id,
      nonce: component.nonce,
      read: () => _registry?.css ?? '',
    );
  }
}
