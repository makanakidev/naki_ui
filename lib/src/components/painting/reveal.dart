part of 'index.dart';

/// {@template Reveal}
/// A component that fades and slides its child in
/// the first time the child scrolls into view.
///
/// It adds no component around [child]: the entrance
/// goes onto [child] itself, so [child] keeps its place
/// in a row, column or grid.
///
/// [child] should be a single component, not a fragment.
///
/// The page stays readable without it:
/// - Server-rendered HTML shows [child] as usual. Only once
///   the page hydrates does a [child] below the fold wait
///   to be revealed.
/// - A [child] already in view when the page hydrates shows
///   at once, with no entrance, so it never disappears
///   and comes back.
/// - With reduced motion asked for, and when printing,
///   [child] never waits.
///
/// ### Example
/// ```dart
/// Reveal(
///   offsetY: Dim.px(48),
///   delay: Duration(milliseconds: 80),
///   child: Card(child: NakiText('Hello')),
/// )
/// ```
/// {@endtemplate}
class Reveal extends StatefulComponent {
  /// The component to reveal.
  final Component child;

  /// How far right [child] starts from its place;
  /// negative values start it on the left.
  final Dim offsetX;

  /// How far down [child] starts from its place;
  /// negative values start it above.
  final Dim offsetY;

  /// The size [child] starts at. `1` is its own size.
  final double scale;

  /// How long the entrance takes.
  final Duration duration;

  /// How long the entrance waits after [child] comes
  /// into view, such as a step between cards
  /// that arrive together.
  final Duration delay;

  /// How much of [child], from 0 to 1, must be in view
  /// before its entrance starts. 0 starts it as soon as
  /// any part shows.
  ///
  /// A [child] larger than the viewport is measured against
  /// the viewport, so 0.5 starts it once it fills half the
  /// screen. A [child] partly in view when the page hydrates
  /// still shows at once.
  final double threshold;

  /// Whether [child] is revealed only the first time.
  /// When `false`, it waits again each time
  /// it leaves the viewport.
  final bool once;

  /// Called when [child] comes into view
  /// and its entrance starts.
  final VoidCallback? onReveal;

  /// CSS classes added to [child].
  final String? classes;

  /// {@macro Reveal}
  const Reveal({
    super.key,
    required this.child,
    this.offsetX = Dim.zero,
    this.offsetY = const Dim.px(32),
    this.scale = 1,
    this.duration = const Duration(milliseconds: 600),
    this.delay = Duration.zero,
    this.threshold = 0,
    this.once = true,
    this.onReveal,
    this.classes,
  }) : assert(
         threshold >= 0 && threshold <= 1,
         'threshold must be from 0 to 1',
       );

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> with NakiStatefulMixin {
  late final String _id = nakiDomId(context, 'reveal');

  /// `waiting`, `playing` or `null` once in place.
  String? _phase;

  /// Clears the entrance once it has played,
  /// so [Reveal.child]'s own transitions apply again.
  Timer? _settle;

  /// Listens for scrolling while [Reveal.child] has left the viewport but
  /// its waiting position would still be in view. See [_hideWhenClear].
  JSFunction? _scrollListener;

  void _setPhase(String? phase) {
    if (mounted && phase != _phase) setState(() => _phase = phase);
  }

  @override
  FutureOr<VoidCallback?> afterRender(BuildContext context) {
    final element = document.querySelector(
      '[data-naki-reveal="$_id"]:not(style)',
    );

    if (element == null ||
        window.matchMedia('(prefers-reduced-motion: reduce)').matches) {
      return null;
    }

    final lifecycle = BrowserLifecycleListeners();
    var hydrating = true;

    void watch() {
      lifecycle.observeComponentVisibility(
        (visible) {
          // the entrance moves the child, which is not the page scrolling
          if (_phase == 'playing') return;

          final first = hydrating;
          hydrating = false;

          if (visible) {
            _stopScrollListener();

            if (_phase == 'waiting') {
              _reveal(() {
                // once in place, measure afresh: the page may have moved on
                // while it played, and that change was ignored
                lifecycle.unobserveComponentVisibility(element: element);
                watch();
              });
            }

            if (component.once) lifecycle.dispose();
          } else if (first) {
            // short of the threshold but partly in view: hiding it now
            // would make it disappear and come back
            if (!_isClear(element)) {
              if (component.once) lifecycle.dispose();
              return;
            }

            // below the fold, so out of sight while it starts waiting
            _setPhase('waiting');
          } else if (!component.once) {
            _hideWhenClear(element);
          }
        },
        element: element as HTMLElement,
        threshold: component.threshold,
      );
    }

    watch();
    lifecycle.register();

    return () {
      _settle?.cancel();
      _stopScrollListener();
      lifecycle.dispose();
    };
  }

  /// Makes [element] wait once neither its place nor its waiting position,
  /// shifted by [Reveal.offsetX] and [Reveal.offsetY], is in view.
  ///
  /// Waiting moves the child, so hiding it just past the edge of the
  /// viewport would move it back in, reveal it, and loop. Until it is clear,
  /// each scroll checks again; scroll events of nested scrollers count too.
  void _hideWhenClear(Element element) {
    if (_isClear(element)) {
      _stopScrollListener();
      _setPhase('waiting');
      return;
    }

    if (_scrollListener != null) return;

    _scrollListener = ((Event _) {
      if (_isClear(element)) {
        _stopScrollListener();
        _setPhase('waiting');
      }
    }).toJS;

    document.addEventListener(
      'scroll',
      _scrollListener,
      AddEventListenerOptions(capture: true, passive: true),
    );
  }

  void _stopScrollListener() {
    if (_scrollListener == null) return;

    document.removeEventListener(
      'scroll',
      _scrollListener,
      EventListenerOptions(capture: true),
    );

    _scrollListener = null;
  }

  /// Whether [element], in its place and at its
  /// waiting position, is out of the viewport.
  bool _isClear(Element element) {
    final box = element.getBoundingClientRect();
    final (dx, dy) = _offsetPx(box);

    final grow = math.max(0.0, component.scale - 1) / 2;
    final growX = box.width * grow;
    final growY = box.height * grow;

    bool inView(double left, double top) =>
        left - growX < window.innerWidth &&
        left + box.width + growX > 0 &&
        top - growY < window.innerHeight &&
        top + box.height + growY > 0;

    return !inView(box.left, box.top) && !inView(box.left + dx, box.top + dy);
  }

  /// [Reveal.offsetX] and [Reveal.offsetY] in pixels.
  /// A percentage is of the child's own size, as `translate`
  /// reads it; other units are measured on a hidden probe.
  (double, double) _offsetPx(DOMRect box) {
    double resolve(Dim dim, double size) {
      if (dim.value != null && dim.unit == 'px') return dim.value!;
      if (dim.value != null && dim.unit == '%') return dim.value! / 100 * size;

      final probe = document.createElement('div') as HTMLElement;
      probe.style.cssText =
          'position: absolute; visibility: hidden; pointer-events: none; '
          'left: ${dim.copyWith(important: false).cssText}';

      document.body?.append(probe);
      final left = double.tryParse(
        window.getComputedStyle(probe).left.replaceAll('px', ''),
      );

      probe.remove();
      return left ?? 0;
    }

    return (
      resolve(component.offsetX, box.width),
      resolve(component.offsetY, box.height),
    );
  }

  /// Plays the entrance, clears it, then calls [settled].
  /// A child in view when the page hydrates never waits,
  /// so it shows at once with no entrance.
  void _reveal(VoidCallback settled) {
    _setPhase('playing');
    component.onReveal?.call();

    _settle?.cancel();
    _settle = Timer(component.delay + component.duration, () {
      _setPhase(null);
      if (!component.once && mounted) settled();
    });
  }

  @override
  void didUpdateComponent(Reveal oldComponent) {
    super.didUpdateComponent(oldComponent);
    if (oldComponent.once != component.once ||
        oldComponent.threshold != component.threshold) {
      refreshAfterRender();
    }
  }

  @override
  void dispose() {
    _settle?.cancel();
    _stopScrollListener();
    super.dispose();
  }

  @override
  Component build(BuildContext context) {
    return StyleScope(
      id: 'naki.reveal',
      rules: PaintingStyles.reveal,
      child: NakiWrapElement(
        classes: joinClasses([?component.classes, 'naki-reveal']),
        attributes: {'data-naki-reveal': _id, 'data-reveal': ?_phase},
        styles: Styles(
          raw: {
            '--naki-reveal-x': component.offsetX.cssText,
            '--naki-reveal-y': component.offsetY.cssText,
            '--naki-reveal-scale': component.scale.toCleanString,
            '--naki-reveal-duration': '${component.duration.inMilliseconds}ms',
            '--naki-reveal-delay': '${component.delay.inMilliseconds}ms',
          },
        ),
        child: component.child,
      ),
    );
  }
}
