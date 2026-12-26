import 'package:jaspr_test/jaspr_test.dart';

/// Reads what a VM [ComponentTester] rendered, in document order.
///
/// The VM binding renders into [TestRenderObject]s, which keep each element's
/// tag, id, classes, inline styles, attributes and event handlers. Tests that
/// only check rendered output can read them here instead of a browser DOM.
extension RenderedTree on ComponentTester {
  /// Every rendered element, in document order.
  List<TestRenderElement> get elements => [
    for (final node in _walk(
      binding.rootElement!.renderObject as TestRenderObject,
    ))
      if (node is TestRenderElement) node,
  ];

  /// The rendered elements that carry [className].
  List<TestRenderElement> withClass(String className) => [
    for (final element in elements)
      if (element.hasClass(className)) element,
  ];

  /// The single rendered element that carries [className].
  TestRenderElement single(String className) => withClass(className).single;

  /// The rendered element with [id], if any.
  TestRenderElement? byId(String id) {
    for (final element in elements) {
      if (element.id == id) return element;
    }

    return null;
  }

  /// All rendered text, in document order, as a browser's `textContent`.
  String get text =>
      (binding.rootElement!.renderObject as TestRenderObject).text;
}

/// Reads one rendered node on the VM.
extension RenderedNode on TestRenderObject {
  /// Whether this is an element whose class list holds [className].
  bool hasClass(String className) {
    final self = this;
    if (self is! TestRenderElement) return false;

    return (self.classes ?? '').split(' ').contains(className);
  }

  /// The inline style [name], or an empty string, like
  /// `style.getPropertyValue` in a browser.
  String style(String name) {
    final self = this;
    if (self is! TestRenderElement) return '';

    return self.styles?[name] ?? '';
  }

  /// The text under this node, in document order.
  String get text => [
    for (final node in _walk(this))
      if (node is TestRenderText) node.text,
  ].join();
}

/// [root] and every node under it, depth first, in document order.
Iterable<TestRenderObject> _walk(TestRenderObject root) sync* {
  yield root;

  for (final child in root.children) {
    yield* _walk(child);
  }
}
