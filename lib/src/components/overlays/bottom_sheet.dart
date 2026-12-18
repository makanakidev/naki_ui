part of 'index.dart';

/// {@template BottomSheet}
/// A component that renders a sheet anchored to the bottom edge of
/// the viewport, featuring an optional top drag handle and backdrop
/// barrier dismissal.
///
/// Following Material 3, the sheet opens at no more than half the screen
/// so its top content stays in reach. Taller content expands the sheet to
/// [maxHeight] when the content is scrolled, the handle is dragged up, or
/// the handle is selected; inside, the content scrolls. Dragging the
/// handle down, or swiping down on the content while it is scrolled to the
/// top, collapses an expanded sheet and closes a collapsed one (when
/// [barrierDismissible] is true). Selecting the handle toggles between the
/// two heights, or closes a sheet that has only one.
///
/// ### Example
/// ```dart
/// final controller = OverlayController();
///
/// Column(
///   children: [
///     Button.text(
///       'Open Bottom Sheet',
///       onTap: () => controller.open(),
///     ),
///     Button.text(
///       'Close Bottom Sheet',
///       onTap: () => controller.close(),
///     ),
///   ],
/// )
///
/// BottomSheet(
///   controller: controller,
///   showHandle: true,
///   child: NakiText('Actions menu'),
/// )
/// ```
/// {@endtemplate}
class BottomSheet extends StatefulComponent {
  /// Component to render in the bottom sheet.
  final Component child;

  /// Whether to show a pill handle at the top of the [child].
  final bool showHandle;

  /// Whether clicking the backdrop, or swiping the sheet down,
  /// dismisses the bottom sheet.
  final bool barrierDismissible;

  /// Callback executed after the bottom sheet is closed.
  final VoidCallback? onClose;

  /// Controller for managing the bottom sheet's open/close state.
  final OverlayController? controller;

  /// Maximum height of the bottom sheet once expanded. It first opens at
  /// no more than half the screen, or this height if smaller (default:
  /// the full height less a 72px top margin).
  final Dim? maxHeight;

  /// Maximum width of the bottom sheet.
  final Dim? maxWidth;

  /// Background color of the bottom sheet.
  final Color? backgroundColor;

  /// Background gradient of the bottom sheet.
  ///
  /// ### Example
  /// ```dart
  /// BottomSheet(
  ///   controller: controller,
  ///   gradient: Gradient()..applyLinear(colors: [Colors.purple, Colors.blue]),
  ///   child: NakiText('Sheet Content'),
  /// )
  /// ```
  final Gradient? gradient;

  /// Border radius of the bottom sheet.
  final BorderRadiusData? borderRadius;

  /// Optional CSS classes applied to the bottom sheet.
  final String? classes;

  /// Accessible name announced for the bottom-sheet dialog.
  final String semanticLabel;

  /// Theme token overrides for this BottomSheet and its descendants.
  ///
  /// A property of this BottomSheet that sets the same value
  /// takes precedence.
  final BottomSheetStyle? style;

  /// {@macro BottomSheet}
  const BottomSheet({
    super.key,
    this.style,
    required this.child,
    this.showHandle = true,
    this.barrierDismissible = true,
    this.semanticLabel = 'Bottom sheet',
    this.controller,
    this.onClose,
    this.maxHeight,
    this.maxWidth,
    this.backgroundColor,
    this.gradient,
    this.borderRadius,
    this.classes,
  });

  @override
  State<BottomSheet> createState() => _BottomSheetState();
}

class _BottomSheetState extends State<BottomSheet>
    with
        NakiAccessibleOverlayMixin<BottomSheet>,
        NakiOverlayVisibilityMixin<BottomSheet> {
  late final _id = nakiDomId(context, 'bottomsheet');

  /// Controller used when neither the component nor a host provides one.
  final _ownController = OverlayController();

  late OverlayController _controller = _resolveController();

  OverlayController _resolveController() =>
      component.controller ??
      OverlayEntryScope.maybeOf(context) ??
      _ownController;

  @override
  Duration get exitDuration => const Duration(milliseconds: 190);

  @override
  void setState(VoidCallback fn) {
    if (mounted && kIsWeb) super.setState(fn);
  }

  @override
  void initState() {
    super.initState();
    syncVisibility(_controller.isOpen, rebuild: false);
    _controller.addListener(_onControllerChanged);
  }

  @override
  void didUpdateComponent(BottomSheet oldComponent) {
    super.didUpdateComponent(oldComponent);

    final controller = _resolveController();
    if (controller != _controller) {
      _controller.removeListener(_onControllerChanged);
      _controller = controller..addListener(_onControllerChanged);
      syncVisibility(controller.isOpen, rebuild: false);
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onControllerChanged);
    super.dispose();
  }

  void _onControllerChanged() {
    // every opening starts at the collapsed height
    if (_controller.isOpen && !isVisible) _expanded = false;
    syncVisibility(_controller.isOpen);
  }

  /// Whether the sheet is at its full height (M3 expanded state).
  bool _expanded = false;

  /// Whether the content is taller than the collapsed height,
  /// so the sheet has a second, expanded height.
  bool _expandable = false;

  // drag state, in CSS pixels; offsets and velocity are positive downward
  double? _dragStartY;
  double _dragOffset = 0;
  double _lastY = 0;
  double _lastTime = 0;
  double _velocity = 0;
  bool _dragMoved = false;

  // touch swipe on the content, which only drags once it moves down
  // from the top of the scroll
  double? _touchStartY;
  bool _touchDragging = false;

  /// Measures whether the content overflows the collapsed height.
  void _measure() {
    final surface = overlaySurfaceKey.currentNode;
    if (surface == null || _expanded) return;
    final expandable = surface.scrollHeight > surface.clientHeight + 1;
    if (expandable != _expandable) setState(() => _expandable = expandable);
  }

  void _setExpanded(bool expanded) {
    if (expanded == _expanded || (expanded && !_expandable)) return;
    // keep the top content in reach once collapsed
    if (!expanded) overlaySurfaceKey.currentNode?.scrollTop = 0;
    setState(() => _expanded = expanded);
  }

  /// Expands the sheet once its content is scrolled.
  void _onScroll() {
    final surface = overlaySurfaceKey.currentNode;
    if (surface == null || _expanded || surface.scrollTop <= 0) return;
    _expandable = true;
    _setExpanded(true);
  }

  void _setOffset(double y) {
    final surface = overlaySurfaceKey.currentNode;
    if (surface == null) return;
    if (y == 0) {
      surface.style.removeProperty('translate');
    } else {
      surface.style.setProperty('translate', '0 ${y}px');
    }
  }

  void _dragStart(double y) {
    _dragStartY = y;
    _dragOffset = 0;
    _lastY = y;
    _lastTime = window.performance.now();
    _velocity = 0;
    _dragMoved = false;
    overlaySurfaceKey.currentNode?.setAttribute('data-dragging', 'true');
  }

  void _dragUpdate(double y) {
    final start = _dragStartY;
    if (start == null) return;

    final now = window.performance.now();
    if (now > _lastTime) _velocity = (y - _lastY) / (now - _lastTime);
    _lastY = y;
    _lastTime = now;

    _dragOffset = y - start;
    if (_dragOffset.abs() > 4) _dragMoved = true;

    // the sheet follows a downward drag; an upward one only expands it
    _setOffset(_dragOffset > 0 ? _dragOffset : 0);
  }

  void _dragEnd() {
    if (_dragStartY == null) return;
    _dragStartY = null;

    final surface = overlaySurfaceKey.currentNode;
    surface?.removeAttribute('data-dragging');
    final height = surface?.offsetHeight ?? 0;
    final offset = _dragOffset;
    final fling = _velocity.abs() > 0.5;

    // upward: expand
    if (offset < 0) {
      _setOffset(0);
      if (offset < -24 || fling) _setExpanded(true);
      return;
    }

    final flingDown = fling && _velocity > 0 && offset > 8;

    // expanded: a short drag collapses, a long one closes
    if (_expanded && offset < height / 2) {
      _setOffset(0);
      if (offset > 64 || flingDown) _setExpanded(false);
      return;
    }

    // collapsed (or dragged past half): close, or spring back
    if (component.barrierDismissible && (offset > height * 0.35 || flingDown)) {
      _close();
    } else {
      _setOffset(0);
    }
  }

  /// Selecting the handle cycles the preset heights (M3): it toggles
  /// between collapsed and expanded, or closes a sheet with one height.
  void _onHandleSelect() {
    if (_expandable) {
      _setExpanded(!_expanded);
    } else if (component.barrierDismissible) {
      _close();
    }
  }

  String? get _handleLabel => _expandable
      ? (_expanded ? 'Collapse bottom sheet' : 'Expand bottom sheet')
      : (component.barrierDismissible ? 'Close bottom sheet' : null);

  Map<String, EventCallback> get _handleEvents => {
    'pointerdown': (event) {
      final e = event as PointerEvent;
      if (e.button != 0) return;
      // keeps the drag when the pointer leaves the handle; throws for a
      // pointer that is no longer active
      try {
        (e.currentTarget as Element?)?.setPointerCapture(e.pointerId);
      } catch (_) {}
      _dragStart(e.clientY.toDouble());
    },
    'pointermove': (event) =>
        _dragUpdate((event as PointerEvent).clientY.toDouble()),
    'pointerup': (_) => _dragEnd(),
    'pointercancel': (_) => _dragEnd(),
    'click': (_) {
      // a drag ends with a click on the handle; only a tap selects it
      if (_dragMoved) {
        _dragMoved = false;
        return;
      }
      _onHandleSelect();
    },
    'keydown': (event) {
      final e = event as KeyboardEvent;
      if (e.key != 'Enter' && e.key != ' ') return;
      e.preventDefault();
      _onHandleSelect();
    },
  };

  bool _fromHandle(Event event) =>
      (event.target as Element?)?.closest('.naki-bottomsheet-handle') != null;

  Map<String, EventCallback> get _contentEvents => {
    'scroll': (_) => _onScroll(),
    'touchstart': (event) {
      final e = event as TouchEvent;
      final surface = overlaySurfaceKey.currentNode;

      if (_fromHandle(e) || e.touches.length != 1 || surface == null) return;

      _touchStartY = surface.scrollTop <= 0
          ? e.touches.item(0)!.clientY.toDouble()
          : null;
    },
    'touchmove': (event) {
      final e = event as TouchEvent;
      final start = _touchStartY;

      if (start == null || e.touches.length != 1) return;

      final y = e.touches.item(0)!.clientY.toDouble();

      if (!_touchDragging) {
        // an upward move is a scroll; leave it to the browser
        if (y < start) {
          _touchStartY = null;
          return;
        }

        if (y - start < 6) return;

        _touchDragging = true;
        _dragStart(start);
      }

      // the content is at the top: move the sheet instead of scrolling
      e.preventDefault();
      _dragUpdate(y);
    },
    'touchend': (_) => _endTouch(),
    'touchcancel': (_) => _endTouch(),
  };

  void _endTouch() {
    _touchStartY = null;
    if (!_touchDragging) return;
    _touchDragging = false;
    _dragEnd();
    _dragMoved = false;
  }

  void _close() {
    component.onClose?.call();
    _controller.close();
  }

  @override
  Component build(BuildContext context) {
    syncOverlayAccessibility(isInteractive, _close);

    if (!isVisible) return const SizedBox();

    final effectiveStyles = {
      ...?component.style?.props,
      ...stackStyles,
      Tokens.current.bottomSheetBgColor.name: ?component.backgroundColor?.value,
      Tokens.current.bottomSheetMaxHeight.name: ?component.maxHeight?.cssText,
      Tokens.current.bottomSheetBorderRadius.name:
          ?component.borderRadius?.value,
    };

    const baseClass = 'naki-bottomsheet';
    final effectiveClasses = joinClasses([?component.classes, baseClass]);

    // measure once laid out, to know if the sheet can expand
    if (kIsWeb) context.binding.addPostFrameCallback(_measure);

    final handleLabel = _handleLabel;

    final effectiveChildren = [
      if (component.showHandle)
        span(
          classes: 'naki-bottomsheet-handle',
          attributes: handleLabel == null
              ? {'aria-hidden': 'true'}
              : {
                  'role': 'button',
                  'tabindex': '0',
                  'aria-label': handleLabel,
                  if (_expandable) 'aria-expanded': '$_expanded',
                },
          events: _handleEvents,
          const [div([])],
        ),
      component.child,
    ];

    final Component _bottomSheet = .element(
      tag: 'naki-bottomsheet',
      id: _id,
      key: component.key,
      classes: effectiveClasses,
      attributes: exitAttributes,
      styles: Styles(raw: effectiveStyles),
      events: component.barrierDismissible
          ? {'click': (e) => _onBarrierClick(e, _close)}
          : null,
      children: [
        div(
          key: overlaySurfaceKey,
          classes: 'naki-bottomsheet-content',
          attributes: {
            'role': 'dialog',
            'aria-modal': 'true',
            'aria-label': component.semanticLabel,
            'tabindex': '-1',
            if (_expanded) 'data-expanded': 'true',
            ...exitAttributes,
          },
          events: _contentEvents,
          styles: Styles(
            raw: {
              'max-width': ?component.maxWidth?.cssText,
              ...?component.gradient?.props,
            },
          ),
          effectiveChildren,
        ),
      ],
    );

    return StyleScope(
      id: 'naki.bottomSheet',
      rules: OverlaysStyles.bottomSheet,
      child: OverlayEntryScope.maybeOf(context) != null
          ? _bottomSheet
          : OverlayEntryScope(
              controller: OverlayCallbackController(_close),
              child: OverlayScope(id: _id, child: _bottomSheet),
            ),
    );
  }
}
