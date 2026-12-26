part of 'index.dart';

/// Turns wheel and trackpad gestures on a [PageView] into one page each,
/// for [PageScrollPhysics].
///
/// A wheel has no lift, and a trackpad keeps sending momentum for a second
/// or more after a flick, so a gesture ends at a pause, a change of
/// direction or a clear rise in speed. Momentum left over is swallowed.
///
/// Listens on the page view's own element, so the rest of the page scrolls
/// as usual.
class _PageWheel {
  _PageWheel({
    required this.element,
    required this.controller,
    required this.direction,
    required this.reverse,
  }) {
    // browsers make some wheel listeners passive unless told not to
    element.addEventListener(
      'wheel',
      _listener,
      AddEventListenerOptions(passive: false),
    );
  }

  final HTMLElement element;
  final PageController controller;
  final ScrollDirection direction;
  final bool reverse;

  /// A pause this long, in milliseconds, ends a gesture.
  static const _pause = 160;

  /// How long a page turn keeps the wheel, in milliseconds.
  static const _hold = 620;

  /// How far a gesture travels, in pixels, before it turns a page.
  static const _threshold = 16;

  late final JSFunction _listener = _onWheel.toJS;

  int _last = 0;
  int _heldUntil = 0;
  int _direction = 0;
  double _travel = 0;
  double _previous = 0;

  /// The gesture's speed, smoothed, and the slowest it has been since the
  /// gesture began. Momentum only fades, so a clear rise is a new flick.
  double _speed = 0;
  double _slowest = double.infinity;

  /// Whether this gesture has turned a page, or belongs to an inner list.
  bool _isSpent = false;
  bool _isInner = false;

  bool get _isHorizontal => direction == ScrollDirection.horizontal;

  static int get _now => DateTime.now().millisecondsSinceEpoch;

  void dispose() => element.removeEventListener('wheel', _listener);

  void _onWheel(WheelEvent event) {
    final along = _isHorizontal ? event.deltaX : event.deltaY;
    final across = _isHorizontal ? event.deltaY : event.deltaX;

    // pinch zoom, and scrolling across the pages, are not ours
    if (event.ctrlKey || along.abs() <= across.abs()) return;

    final pageSize = _isHorizontal ? element.clientWidth : element.clientHeight;
    final delta = switch (event.deltaMode) {
      1 => along * 20, // lines
      2 => along * pageSize, // pages
      _ => along.toDouble(),
    };

    final size = delta.abs();
    final direction = delta > 0 ? 1 : -1;
    final now = _now;

    if (now < _heldUntil) {
      event.preventDefault();
      _last = now;
      _previous = size;
      _speed = (_speed + size) / 2;
      return;
    }

    final speed = (_speed + size) / 2;
    if (speed < _slowest) _slowest = speed;

    // a mouse wheel turns in equal notches; momentum never repeats a big one
    final isNotch = size >= 60 && size == _previous;

    final isNew =
        now - _last > _pause ||
        direction != _direction ||
        (_isSpent && (isNotch || speed > _slowest * 2 + 10));

    _last = now;
    _previous = size;
    _speed = isNew ? size : speed;

    if (isNew) {
      _direction = direction;
      _travel = 0;
      _slowest = double.infinity;
      _isSpent = _isInner = false;
    }

    if (!_isSpent) {
      if (_innerScrolls(event.target as Element?, direction)) {
        _isInner = true;
        return;
      }

      // past the first or last page, the page around scrolls instead
      if (!_hasPage(direction)) {
        _isInner = true;
        return;
      }
    }

    event.preventDefault();
    if (_isSpent || _isInner) return;

    _travel += size;
    if (_travel < _threshold) return;

    _heldUntil = now + _hold;
    _last = _heldUntil;
    _isSpent = true;
    _slowest = double.infinity;

    // a reversed page view lays its next page out the other way
    if ((direction > 0) != reverse) {
      controller.nextPage();
    } else {
      controller.previousPage();
    }
  }

  /// Whether the page view can scroll further toward [direction].
  bool _hasPage(int direction) {
    // a reversed layout counts its scroll position down from zero
    final position = (_isHorizontal ? element.scrollLeft : element.scrollTop)
        .abs();

    final forward = (direction > 0) != reverse;
    final room = _isHorizontal
        ? element.scrollWidth - element.clientWidth
        : element.scrollHeight - element.clientHeight;

    return forward ? position < room - 1 : position > 1;
  }

  /// Whether something between [target] and the page
  /// view can still scroll toward [direction].
  bool _innerScrolls(Element? target, int direction) {
    for (
      var box = target;
      box != null && box != element;
      box = box.parentElement
    ) {
      final room = _isHorizontal
          ? box.scrollWidth - box.clientWidth
          : box.scrollHeight - box.clientHeight;
      if (room <= 1) continue;

      final style = window.getComputedStyle(box);
      final overflow = _isHorizontal ? style.overflowX : style.overflowY;
      if (overflow != 'auto' && overflow != 'scroll') continue;

      final position = _isHorizontal ? box.scrollLeft : box.scrollTop;
      if (direction > 0 ? position < room - 1 : position > 1) return true;
    }

    return false;
  }
}
