import 'package:jaspr/server.dart';

/// The text of the style element [id]. The server has no page to read.
String stylesText(String id) => '';

/// Defers CSS evaluation until the completed server tree is serialized.
///
/// This includes registrations from async body content even when the style
/// region was built first, without scheduling unsupported server frames.
Component styleRegionElement({
  required String id,
  required String Function() read,
  String? nonce,
}) => .element(
  tag: 'style',
  id: id,
  attributes: {'nonce': ?nonce},
  children: [_StyleText(read)],
);

class _StyleText extends Component {
  final String Function() read;

  const _StyleText(this.read);

  @override
  Element createElement() => _StyleTextElement(this);
}

class _StyleTextElement extends LeafRenderObjectElement {
  _StyleTextElement(_StyleText super.component);

  @override
  RenderObject createRenderObject() {
    final parent = parentRenderObjectElement!.renderObject;
    final read = (component as _StyleText).read;

    if (parent is MarkupRenderObject) {
      return _StyleMarkupText(read)..parent = parent;
    }

    // Component unit-test bindings use a non-markup render tree.
    return (parent as RawableRenderObject).createChildRenderText(read(), true);
  }

  @override
  void updateRenderObject(covariant RenderObject renderObject) {
    final read = (component as _StyleText).read;

    if (renderObject is _StyleMarkupText) {
      renderObject.read = read;
    } else {
      (renderObject as RawableRenderText).update(read(), true);
    }
  }
}

class _StyleMarkupText extends MarkupRenderText {
  String Function() read;

  _StyleMarkupText(this.read) : super('', true);

  @override
  String get text => read().replaceAll(
    RegExp('</style', caseSensitive: false),
    r'<\/style',
  );

  @override
  set text(String value) {}
}
