part of 'index.dart';

/// {@template Draggable}
/// A component that can be moved with a pointer or the arrow keys.
///
/// [child] keeps its place in the layout and is moved with `translate`,
/// so nothing around it shifts. A press on a control inside [child], such
/// as a button or a field, works as usual instead of starting a drag.
///
/// By default, the component keeps its own position. Pass [x] and [y] to
/// own it instead, and set them from [onDragUpdate], to limit or snap
/// the moves.
///
/// Example:
/// ```dart
/// Draggable(
///   keepInParent: true,
///   semanticLabel: 'Note. Move it with the arrow keys.',
///   onDragEnd: (details) => print('Dropped at ${details.x}, ${details.y}'),
///   child: Card(child: const NakiText('Drag me')),
/// )
/// ```
/// {@endtemplate}
class Draggable extends StatefulComponent {
  /// The component that moves.
  final Component child;

  /// How far in horizontal axis [child] sits from its
  /// place, in pixels, when the position is owned outside.
  ///
  /// Set both [x] and [y], or neither for the component to
  /// keep its own position.
  final double? x;

  /// How far in vertical axis [child] sits from its place,
  /// in pixels, when the position is owned outside.
  final double? y;

  /// Whether [child] stays inside its parent.
  final bool keepInParent;

  /// How far, in pixels, an arrow key moves [child].
  final double step;

  /// Whether [child] can be moved.
  final bool enabled;

  /// Called when a drag begins, or before an arrow
  /// key moves [child].
  final void Function(DragDetails details)? onDragStart;

  /// Called with each new position.
  ///
  /// When [x] and [y] are set, [child] moves once they change.
  final void Function(DragDetails details)? onDragUpdate;

  /// Called when the pointer lets go.
  final void Function(DragDetails details)? onDragEnd;

  /// Additional CSS classes applied to the draggable surface.
  final String? classes;

  /// Accessible name, which should say that the arrow keys move it.
  final String? semanticLabel;

  /// Additional attributes applied to the draggable surface.
  ///
  /// A `style` attribute is kept, after the surface's own styles.
  final Map<String, String>? attributes;

  /// {@macro Draggable}
  const Draggable({
    super.key,
    required this.child,
    this.x,
    this.y,
    this.keepInParent = false,
    this.step = 24,
    this.enabled = true,
    this.onDragStart,
    this.onDragUpdate,
    this.onDragEnd,
    this.classes,
    this.semanticLabel,
    this.attributes,
  }) : assert(
         (x == null) == (y == null),
         'Set both x and y, or neither.',
       );

  @override
  State<Draggable> createState() => _DraggableState();
}

class _DraggableState extends State<Draggable> {
  /// The position when the component keeps it.
  double _ownX = 0;
  double _ownY = 0;

  /// Where the pointer holds child, from child's position.
  double _grabX = 0;
  double _grabY = 0;

  bool _isDragging = false;

  /// How far child may go, `(left, right, top, bottom)`,
  /// when it stays inside its parent.
  (double, double, double, double)? _limits;

  double get _x => component.x ?? _ownX;
  double get _y => component.y ?? _ownY;

  /// Presses on these work as usual, and start no drag.
  static const _controls =
      'button, input, select, textarea, a[href], [contenteditable], '
      '[role="button"], [role="slider"]';

  DragDetails _details(Element element) =>
      DragDetails(x: _x, y: _y, element: element);

  /// Measures [_limits] from where child and its parent are now.
  void _measure(Element element) {
    final parent = element.parentElement?.getBoundingClientRect();
    if (!component.keepInParent || parent == null) {
      _limits = null;
      return;
    }

    final box = element.getBoundingClientRect();
    _limits = (
      _x + parent.left - box.left,
      _x + parent.right - box.right,
      _y + parent.top - box.top,
      _y + parent.bottom - box.bottom,
    );
  }

  void _moveTo(Element element, double x, double y) {
    if (_limits case (final left, final right, final top, final bottom)) {
      // a child larger than its parent keeps its start edge inside
      x = math.max(left, math.min(x, math.max(left, right)));
      y = math.max(top, math.min(y, math.max(top, bottom)));
    }

    if (component.x == null) {
      setState(() {
        _ownX = x;
        _ownY = y;
      });
    }

    component.onDragUpdate?.call(DragDetails(x: x, y: y, element: element));
  }

  void _grab(PointerEvent event) {
    final element = event.currentTarget as Element?;
    final target = event.target as Element?;

    // a press on a control is the control's,
    // and only the main button drags
    if (element == null ||
        !event.isPrimary ||
        event.button != 0 ||
        target?.closest(_controls) != null) {
      return;
    }

    element.setPointerCapture(event.pointerId);
    _grabX = event.x - _x;
    _grabY = event.y - _y;
    _measure(element);

    setState(() => _isDragging = true);
    component.onDragStart?.call(_details(element));
  }

  void _drag(PointerEvent event) {
    if (!_isDragging) return;

    final element = event.currentTarget as Element?;
    if (element == null) return;

    _moveTo(element, event.x - _grabX, event.y - _grabY);
  }

  void _drop(PointerEvent event) {
    if (!_isDragging) return;

    setState(() => _isDragging = false);

    final element = event.currentTarget as Element?;
    if (element != null) component.onDragEnd?.call(_details(element));
  }

  void _nudge(KeyboardEvent event) {
    final element = event.currentTarget as Element?;
    if (element == null || event.target != element) return;

    final step = component.step;
    final (dx, dy) = switch (event.key) {
      'ArrowLeft' => (-step, 0.0),
      'ArrowRight' => (step, 0.0),
      'ArrowUp' => (0.0, -step),
      'ArrowDown' => (0.0, step),
      _ => (0.0, 0.0),
    };

    if (dx == 0 && dy == 0) return;

    event.preventDefault();
    _measure(element);

    component.onDragStart?.call(_details(element));
    _moveTo(element, _x + dx, _y + dy);
    component.onDragEnd?.call(_details(element));
  }

  @override
  Component build(BuildContext context) {
    final enabled = component.enabled;

    return StyleScope(
      id: 'naki.draggable',
      rules: BasicsStyles.draggable,
      child: GestureDetector(
        classes: joinClasses([?component.classes, 'naki-draggable']),
        semanticLabel: component.semanticLabel,
        attributes: {
          if (enabled) ...{
            'role': 'group',
            'tabindex': '0',
            'data-draggable': '',
          },
          if (_isDragging) 'data-dragging': '',
          ...?component.attributes,
          'style': [
            'translate: ${_x}px ${_y}px',
            ?component.attributes?['style'],
          ].join('; '),
        },
        gestures: enabled
            ? Gestures(
                onPointerDown: _grab,
                onPointerMove: _drag,
                onPointerUp: _drop,
                onPointerCancel: _drop,
                onKeyDown: _nudge,
              )
            : const Gestures(),
        child: component.child,
      ),
    );
  }
}
