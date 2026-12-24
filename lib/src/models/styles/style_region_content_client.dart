import 'package:jaspr/jaspr.dart';
import 'package:universal_web/web.dart' as web;

import '../../framework/inherited/index.dart' show nakiIslandStylesId;

/// Adopts SSR styles and updates their text without parsing CSS as HTML.
Component styleRegionElement({
  required String id,
  required String Function() read,
  String? nonce,
}) => _BrowserStyleRegion(id: id, read: read, nonce: nonce);

class _BrowserStyleRegion extends StatefulComponent {
  final String id;
  final String Function() read;
  final String? nonce;

  const _BrowserStyleRegion({
    required this.id,
    required this.read,
    this.nonce,
  });

  @override
  State<_BrowserStyleRegion> createState() => _BrowserStyleRegionState();
}

class _BrowserStyleRegionState extends State<_BrowserStyleRegion> {
  /// Mounted regions by element ID, as several
  /// style hosts can share an element.
  static final _mounted = <String, int>{};

  web.HTMLStyleElement? _element;

  @override
  void initState() {
    super.initState();
    _attach();
  }

  /// Reuses the server node to keep styles available throughout hydration.
  void _attach() {
    final existing = web.document.getElementById(component.id);
    if (existing != null && existing.tagName != 'STYLE') {
      assert(false, 'StyleRegion ID "${component.id}" is not a style element.');
      return;
    }

    _element = existing as web.HTMLStyleElement? ?? web.HTMLStyleElement();
    _element!.id = component.id;
    _write();

    _mounted.update(component.id, (count) => count + 1, ifAbsent: () => 1);

    if (existing == null) web.document.head!.appendChild(_element!);
  }

  void _write() {
    final element = _element;
    if (element == null) return;

    final css = component.read();

    if (element.textContent != css) element.textContent = css;

    if (component.nonce case final nonce?) {
      element.setAttribute('nonce', nonce);
    } else {
      element.removeAttribute('nonce');
    }
  }

  @override
  void didUpdateComponent(covariant _BrowserStyleRegion oldComponent) {
    super.didUpdateComponent(oldComponent);

    if (oldComponent.id != component.id) {
      _detach(oldComponent.id);
      _attach();
    } else {
      _write();
    }
  }

  /// Clears CSS before removal, including any SSR node
  /// held by head adapters.
  ///
  /// The element stays while another region with the
  /// same [id] is mounted, and the islands' element alway
  /// keeps its place for the next island.
  void _detach(String id) {
    final element = _element;
    if (element == null) return;

    _element = null;

    final remaining = _mounted[id]! - 1;
    if (remaining > 0) {
      _mounted[id] = remaining;
      return;
    }

    _mounted.remove(id);
    element.textContent = '';
    if (id != nakiIslandStylesId) element.remove();
  }

  @override
  void dispose() {
    _detach(component.id);
    super.dispose();
  }

  @override
  Component build(BuildContext context) => const .empty();
}
