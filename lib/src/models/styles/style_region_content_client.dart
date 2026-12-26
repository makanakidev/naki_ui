import 'package:jaspr/jaspr.dart' hide Element;
import 'package:universal_web/web.dart';

import '../../framework/inherited/index.dart' show nakiClientStylesId;

/// The text of the style element [id], or an empty string.
String stylesText(String id) => document.getElementById(id)?.textContent ?? '';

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

  HTMLStyleElement? _element;

  @override
  void initState() {
    super.initState();
    _attach();
  }

  /// Reuses the server node to keep styles available throughout hydration.
  void _attach() {
    final existing = document.getElementById(component.id);
    if (existing != null && existing.tagName != 'STYLE') {
      assert(false, 'StyleRegion ID "${component.id}" is not a style element.');
      return;
    }

    _element = existing as HTMLStyleElement? ?? HTMLStyleElement();
    _element!.id = component.id;
    _write();

    _mounted.update(component.id, (count) => count + 1, ifAbsent: () => 1);
    if (existing == null) _insert(_element!);
  }

  /// Adds a new [element] to the head.
  ///
  /// The `@client` components' element goes right after
  /// the section of the head that Jaspr manages (up to its
  /// closing `<!--/-->` comment). Jaspr removes any element
  /// in that section it did not render, but leaves the nodes
  /// after it alone. The element stays ahead of what the page
  /// writes there (such as its own stylesheet), so that still
  /// overrides their rules.
  void _insert(HTMLStyleElement element) {
    final head = document.head!;
    final end = component.id == nakiClientStylesId ? _jasprEnd(head) : null;
    head.insertBefore(element, end?.nextSibling);
  }

  /// The comment that closes the section of [head]
  /// Jaspr manages, or null. Jaspr takes the last
  /// such comment, so this does too.
  static Node? _jasprEnd(Element head) {
    for (var node = head.lastChild; node != null; node = node.previousSibling) {
      if (node.nodeType == Node.COMMENT_NODE && node.nodeValue == '/') {
        return node;
      }
    }

    return null;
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
  /// held by head adapters. The element stays while
  /// another region with the same [id] is mounted.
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
    element.remove();
  }

  @override
  void dispose() {
    _detach(component.id);
    super.dispose();
  }

  @override
  Component build(BuildContext context) => const .empty();
}
