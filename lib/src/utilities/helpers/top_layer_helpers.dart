part of 'index.dart';

/// Lifts an open anchored overlay (a menu, popover, tooltip or picker) into
/// the browser's top layer, so no ancestor's `overflow`, `transform`,
/// `filter`, `contain` or `z-index` clips it or paints over it.
///
/// [lift] pins the overlay where it is drawn at that moment, as a manual
/// popover, then keeps it on its anchor while anything scrolls. It hides the
/// overlay while the anchor is scrolled out of a clipping ancestor, as the
/// clipped overlay would have been. Browsers without the Popover API keep it
/// where it is.
///
/// Rendering replaces any inline style or attribute it didn't render itself,
/// so the overlay's component must also spread [styles] into its inline
/// styles and [attributes] into its attributes.
class TopLayerLift {
  /// Creates a lift. With [freezeWidth], the overlay keeps the width it had
  /// in place: needed when that width is a percentage of its anchor.
  TopLayerLift({this.freezeWidth = false, this.followResize = true});

  /// Whether the lifted overlay keeps the width it had in place.
  final bool freezeWidth;

  /// Whether a viewport resize lifts the overlay again from its anchor.
  /// Leave it off when the owner places the overlay again itself.
  final bool followResize;

  /// Inline styles that pin the lifted overlay.
  Map<String, String> get styles => _styles;
  Map<String, String> _styles = const {};

  /// Attributes that keep the lifted overlay in the top layer.
  Map<String, String> get attributes =>
      _overlay == null ? const {} : const {'popover': 'manual', _marker: ''};

  /// The overlay currently lifted, if any.
  HTMLElement? get overlay => _overlay;

  static const _marker = 'data-naki-lifted';

  HTMLElement? _overlay;
  HTMLElement? _anchor;
  final _saved = <String, String>{};
  ({double top, double left})? _anchorAt;
  ({double top, double left, double bottom})? _pinnedAt;
  bool _above = false;

  StreamSubscription<Event>? _scrollSubscription;
  StreamSubscription<Event>? _resizeSubscription;
  Timer? _lowerTimer;
  bool _frameQueued = false;

  /// Moves [overlay] into the top layer where it is drawn now, pinned against
  /// [anchor] (its parent by default). Returns whether it is lifted.
  ///
  /// Lifting the overlay that is already lifted keeps it where it is.
  bool lift(HTMLElement overlay, [HTMLElement? anchor]) {
    _lowerTimer?.cancel();
    _lowerTimer = null;

    if (identical(overlay, _overlay) && _isShowing(overlay)) return true;
    lower();

    anchor ??= overlay.parentElement as HTMLElement?;
    if (!kIsWeb || anchor == null || !overlay.isConnected) return false;

    final rect = overlay.getBoundingClientRect();
    final anchorRect = anchor.getBoundingClientRect();

    _above = rect.bottom <= anchorRect.top + 0.5;
    _anchorAt = (
      top: anchorRect.top.toDouble(),
      left: anchorRect.left.toDouble(),
    );
    _pinnedAt = (
      top: rect.top.toDouble(),
      left: rect.left.toDouble(),
      bottom: _viewportHeight - rect.bottom,
    );

    final styles = {
      ..._pin(_pinnedAt!),
      'position': 'fixed',
      'margin': '0',
      'right': 'auto',
      // the placement is in the pinned edges now
      'transform': 'none',
      'translate': 'none',
      if (freezeWidth) ...{
        'width': '${rect.width}px',
        'box-sizing': 'border-box',
      },
    };

    try {
      _apply(overlay, styles);
      overlay.setAttribute('popover', 'manual');
      overlay.setAttribute(_marker, '');
      overlay.showPopover();
    } catch (_) {
      // no Popover API: it stays clipped where it was
      _restore(overlay);
      overlay.removeAttribute('popover');
      overlay.removeAttribute(_marker);
      return false;
    }

    _overlay = overlay;
    _anchor = anchor;
    _styles = styles;

    // a scroll never bubbles, so only capturing sees every scroller
    _scrollSubscription = const EventStreamProvider<Event>(
      'scroll',
    ).forTarget(document, useCapture: true).listen((_) => _queueFollow());

    if (followResize) {
      _resizeSubscription = EventStreamProviders.resizeEvent
          .forTarget(window)
          .listen((_) => _queueFollow(relift: true));
    }

    _follow();
    return true;
  }

  /// Lowers the overlay after [delay], so it can finish fading out where it
  /// was. Lifting it again in the meantime cancels this.
  ///
  /// An overlay still showing by then stays lifted: one event ending, such as
  /// the pointer leaving, doesn't hide what another, such as focus, keeps
  /// open. The event that does hide it calls this again.
  void lowerLater([Duration delay = const Duration(milliseconds: 300)]) {
    if (_overlay == null) return;
    _lowerTimer?.cancel();
    _lowerTimer = Timer(delay, () {
      _lowerTimer = null;
      final overlay = _overlay;
      if (overlay != null && overlay.isConnected && _isVisible(overlay)) {
        return;
      }
      lower();
    });
  }

  /// Whether [overlay] is drawn at all, after any fade.
  static bool _isVisible(HTMLElement overlay) {
    final style = window.getComputedStyle(overlay);
    return style.getPropertyValue('display') != 'none' &&
        style.getPropertyValue('visibility') != 'hidden' &&
        (double.tryParse(style.getPropertyValue('opacity')) ?? 1) > 0;
  }

  /// Puts the overlay back where its own styles place it.
  void lower() {
    _lowerTimer?.cancel();
    _lowerTimer = null;
    _scrollSubscription?.cancel();
    _scrollSubscription = null;
    _resizeSubscription?.cancel();
    _resizeSubscription = null;

    final overlay = _overlay;
    _overlay = null;
    _anchor = null;
    _styles = const {};
    if (overlay == null) return;

    try {
      if (_isShowing(overlay)) overlay.hidePopover();
    } catch (_) {}

    overlay.removeAttribute('popover');
    overlay.removeAttribute(_marker);
    _restore(overlay);
  }

  void _queueFollow({bool relift = false}) {
    if (relift) {
      final overlay = _overlay;
      final anchor = _anchor;
      if (overlay == null || anchor == null) return;

      lower();
      lift(overlay, anchor);
      return;
    }

    if (_frameQueued) return;
    _frameQueued = true;

    window.requestAnimationFrame(
      ((num _) {
        _frameQueued = false;
        _follow();
      }).toJS,
    );
  }

  /// Moves the pinned overlay by as much as its anchor has moved.
  void _follow() {
    final overlay = _overlay;
    final anchor = _anchor;
    final anchorAt = _anchorAt;
    final pinnedAt = _pinnedAt;
    if (overlay == null || anchor == null) return;
    if (anchorAt == null || pinnedAt == null) return;

    if (!overlay.isConnected || !anchor.isConnected) {
      lower();
      return;
    }

    final anchorRect = anchor.getBoundingClientRect();
    final dx = anchorRect.left - anchorAt.left;
    final dy = anchorRect.top - anchorAt.top;

    final styles = {
      ..._styles,
      ..._pin((
        top: pinnedAt.top + dy,
        left: pinnedAt.left + dx,
        bottom: pinnedAt.bottom - dy,
      )),
    };

    if (_isClippedAway(anchor)) {
      styles['visibility'] = 'hidden';
    } else {
      styles.remove('visibility');
      if (_styles.containsKey('visibility')) {
        overlay.style.removeProperty('visibility');
        final saved = _saved.remove('visibility');
        if (saved != null && saved.isNotEmpty) {
          overlay.style.setProperty('visibility', saved);
        }
      }
    }

    _apply(overlay, styles);
    _styles = styles;
  }

  Map<String, String> _pin(({double top, double left, double bottom}) at) => {
    'left': '${at.left}px',
    'top': _above ? 'auto' : '${at.top}px',
    'bottom': _above ? '${at.bottom}px' : 'auto',
  };

  /// Sets [styles] inline, remembering what each replaced the first time.
  void _apply(HTMLElement overlay, Map<String, String> styles) {
    final style = overlay.style;
    styles.forEach((name, value) {
      _saved.putIfAbsent(name, () => style.getPropertyValue(name));
      style.setProperty(name, value);
    });
  }

  /// Puts back the inline styles [_apply] replaced.
  void _restore(HTMLElement overlay) {
    final style = overlay.style;
    _saved.forEach((name, value) {
      if (value.isEmpty) {
        style.removeProperty(name);
      } else {
        style.setProperty(name, value);
      }
    });
    _saved.clear();
  }

  static bool _isShowing(HTMLElement overlay) {
    try {
      return overlay.matches(':popover-open');
    } catch (_) {
      return false;
    }
  }

  static double get _viewportHeight =>
      (document.documentElement?.clientHeight ?? window.innerHeight).toDouble();

  /// Whether a clipping ancestor has scrolled [anchor] fully out of view.
  static bool _isClippedAway(HTMLElement anchor) {
    final rect = anchor.getBoundingClientRect();

    for (
      var node = anchor.parentElement;
      node != null;
      node = node.parentElement
    ) {
      final style = window.getComputedStyle(node);
      final clipsX = style.getPropertyValue('overflow-x') != 'visible';
      final clipsY = style.getPropertyValue('overflow-y') != 'visible';
      if (!clipsX && !clipsY) continue;

      final box = node.getBoundingClientRect();
      if (clipsY && (rect.bottom <= box.top || rect.top >= box.bottom)) {
        return true;
      }
      if (clipsX && (rect.right <= box.left || rect.left >= box.right)) {
        return true;
      }
    }

    return false;
  }
}
