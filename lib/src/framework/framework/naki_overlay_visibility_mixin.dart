part of 'index.dart';

// Visible overlays share one stack, so the one opened last sits on top
// whatever its kind (a sheet opened from a dialog shows above it). The
// order restarts once none is visible, which keeps it small.
int _visibleOverlays = 0;
int _lastStackOrder = 0;

/// Above every fixed layer but snackbars (5000), which stay on top.
const _stackBase = 2000;
const _stackMax = 2999;

/// Shared open / exit-animation state machine for overlays.
///
/// Exit state is owned by Dart and rendered through attributes,
/// so reopening during an exit animation cancels it instead of
/// leaving a stale `data-exiting` attribute on a reused DOM node.
mixin NakiOverlayVisibilityMixin<T extends StatefulComponent> on State<T> {
  bool _visible = false;
  bool _exiting = false;

  Timer? _exitTimer;

  int _stackOrder = 0;

  /// Styles that place this overlay above those opened before it. Apply
  /// them to the overlay's outermost fixed element.
  Map<String, String> get stackStyles => _stackOrder == 0
      ? const {}
      : {'z-index': '${_stackBase + _stackOrder}'};

  void _takeStackPlace() {
    if (_lastStackOrder < _stackMax) _lastStackOrder++;
    _stackOrder = _lastStackOrder;
  }

  void _leaveStack() {
    if (_stackOrder == 0) return;
    _stackOrder = 0;
    _visibleOverlays--;
    if (_visibleOverlays <= 0) {
      _visibleOverlays = 0;
      _lastStackOrder = 0;
    }
  }

  /// Duration of the exit animation (matches the CSS keyframes).
  Duration get exitDuration;

  /// Whether the overlay is rendered, including while it animates out.
  bool get isVisible => _visible;

  /// Whether the overlay is open and not animating out.
  bool get isInteractive => _visible && !_exiting;

  /// Attributes applied to animated elements while exiting.
  Map<String, String> get exitAttributes =>
      _exiting ? const {'data-exiting': 'true', 'inert': ''} : const {};

  /// Updates visibility; pass `rebuild: false` from lifecycle
  /// methods that are already followed by a build.
  void syncVisibility(bool open, {bool rebuild = true}) {
    void update(VoidCallback fn) => rebuild ? setState(fn) : fn();

    if (open) {
      _exitTimer?.cancel();
      _exitTimer = null;

      if (_visible && !_exiting) return;

      update(() {
        // a new opening joins the stack; one reopened while exiting
        // moves back to the top
        if (_stackOrder == 0) _visibleOverlays++;
        _takeStackPlace();
        _visible = true;
        _exiting = false;
      });

      return;
    }

    if (!_visible || _exiting) return;

    // nothing to animate on the server
    if (!kIsWeb) {
      _visible = false;
      _leaveStack();
      return;
    }

    update(() => _exiting = true);

    _exitTimer = Timer(exitDuration, () {
      _exitTimer = null;

      setState(() {
        _visible = false;
        _exiting = false;
        _leaveStack();
      });
    });
  }

  @override
  void dispose() {
    _exitTimer?.cancel();
    _leaveStack();
    super.dispose();
  }
}
