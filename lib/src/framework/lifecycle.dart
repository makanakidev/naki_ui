import 'dart:async';
import 'package:jaspr/jaspr.dart' hide Element;
import 'package:universal_web/js_interop.dart'
    show
        DoubleToJSNumber,
        FunctionToJSExportedDartFunction,
        JSAny,
        JSArray,
        JSArrayToList,
        JSFunction,
        ListToJSArray;
import 'package:universal_web/web.dart';

import '../models/styling/index.dart';
import '../utilities/constants.dart';
import '../utilities/debounce.dart';
import '../utilities/enums/index.dart';
import '../utilities/extensions/index.dart';
import '../utilities/helpers/index.dart';

typedef LifecycleCallback = void Function();

typedef LifecycleValueCallback<T> = void Function(T value);

typedef LifecycleResizeCallback =
    void Function(
      Dim height,
      Dim width,
      Orientation orientation,
    );

/// {@template BrowserLifecycle}
/// Client-side utility for observing browser and component
/// lifecycle events.
///
/// Provides callbacks and overridable lifecycle hooks for page
/// visibility, theme changes, tab closures, component or tab resizing,
/// and more.
///
/// Call [register] to attach event listeners to the browser window
/// or a specific component, and call [dispose] when done to clean up
/// subscriptions to prevent memory leaks.
///
/// **NOTE: The [dispose] method MUST be called in the [StatefulComponent]'s
/// `dispose` method to prevent memory leaks.**
///
/// ### Usage:
/// ```dart
/// class MyComponentState extends State<MyComponent> {
///   final _lifecycle = BrowserLifecycleListeners();
///   final _containerKey = GlobalNodeKey<HTMLElement>();
///
///   @override
///   void initState() {
///     super.initState();
///
///     _lifecycle.whenVisible = () {
///       print('Browser tab active');
///     };
///
///     _lifecycle.whenResized = (height, width, orientation) {
///       print('Window size: ${width.cssText} x ${height.cssText}');
///     };
///
///     _lifecycle.observeComponentSize((height, width, orientation) {
///       print('Container size: ${width.cssText} x ${height.cssText}');
///     }, key: _containerKey);
///
///     _lifecycle.register();
///   }
///
///   @override
///   void dispose() {
///     _lifecycle.dispose();
///     super.dispose();
///   }
/// }
/// ```
/// {@endtemplate}
class BrowserLifecycleListeners {
  // Public APIs //

  LifecycleCallback? _whenVisible;

  /// ### Callback fired when the page becomes visible.
  /// ============================
  ///
  /// {@macro BrowserLifecycle}
  LifecycleCallback? get whenVisible => _whenVisible;
  set whenVisible(LifecycleCallback? callback) {
    _whenVisible = callback;
    _syncVisibilityListener();
  }

  LifecycleCallback? _whenInactive;

  /// ### Callback fired when the page loses focus (e.g. user switched to another browser tab, minimized the window, or switched to another app).
  /// ============================
  ///
  /// {@macro BrowserLifecycle}
  LifecycleCallback? get whenInactive => _whenInactive;
  set whenInactive(LifecycleCallback? callback) {
    _whenInactive = callback;
    _syncVisibilityListener();
  }

  LifecycleCallback? _whenClosed;

  /// ### Callback fired when the page is closed, reloaded or navigated away from.
  /// ============================
  ///
  /// {@macro BrowserLifecycle}
  LifecycleCallback? get whenClosed => _whenClosed;
  set whenClosed(LifecycleCallback? callback) {
    _whenClosed = callback;
    _syncClosedListener();
  }

  LifecycleResizeCallback? _whenResized;

  /// ### Callback fired when the page is resized.
  /// ============================
  ///
  /// {@macro BrowserLifecycle}
  LifecycleResizeCallback? get whenResized => _whenResized;
  set whenResized(LifecycleResizeCallback? callback) {
    _whenResized = callback;
    _syncResizeListener();
  }

  LifecycleValueCallback<ThemeMode>? _whenSystemThemeChanged;

  /// ### Callback fired when the device's system theme changes.
  /// ============================
  ///
  /// {@macro BrowserLifecycle}
  LifecycleValueCallback<ThemeMode>? get whenSystemThemeChanged =>
      _whenSystemThemeChanged;
  set whenSystemThemeChanged(
    LifecycleValueCallback<ThemeMode>? callback,
  ) {
    _whenSystemThemeChanged = callback;
    _syncThemeListener();
  }

  LifecycleValueCallback<bool>? _whenConnectivityChanged;

  /// ### Callback fired when the browser gains or loses internet connectivity.
  /// ============================
  ///
  /// {@macro BrowserLifecycle}
  LifecycleValueCallback<bool>? get whenConnectivityChanged =>
      _whenConnectivityChanged;
  set whenConnectivityChanged(
    LifecycleValueCallback<bool>? callback,
  ) {
    _whenConnectivityChanged = callback;
    _syncConnectivityListener();
  }

  LifecycleValueCallback<Orientation>? _whenOrientationChanged;

  /// ### Callback fired when the device screen orientation changes.
  /// ============================
  ///
  /// {@macro BrowserLifecycle}
  LifecycleValueCallback<Orientation>? get whenOrientationChanged =>
      _whenOrientationChanged;
  set whenOrientationChanged(
    LifecycleValueCallback<Orientation>? callback,
  ) {
    _whenOrientationChanged = callback;
    _syncOrientationListener();
  }

  LifecycleCallback? _whenFrozen;

  /// ### Callback fired when the browser tab is frozen by the OS/browser.
  /// ============================
  ///
  /// {@macro BrowserLifecycle}
  LifecycleCallback? get whenFrozen => _whenFrozen;
  set whenFrozen(LifecycleCallback? callback) {
    _whenFrozen = callback;
    _syncFreezeListener();
  }

  LifecycleCallback? _whenResumed;

  /// ### Callback fired when the browser tab is resumed from frozen state.
  /// ============================
  ///
  /// {@macro BrowserLifecycle}
  LifecycleCallback? get whenResumed => _whenResumed;
  set whenResumed(LifecycleCallback? callback) {
    _whenResumed = callback;
    _syncResumeListener();
  }

  /// ### Observes user idle state and triggers [onIdle] callback after [timeout] duration of inactivity.
  /// ============================
  ///
  /// {@macro BrowserLifecycle}
  void observeIdleState(
    LifecycleCallback? onIdle, {
    Duration timeout = const Duration(seconds: 30),
  }) {
    _idleCallback = onIdle;
    _idleTimeout = timeout;
    _syncIdleListeners();
  }

  /// ### Stops observing user idle state.
  /// ============================
  ///
  /// {@macro BrowserLifecycle}
  void unobserveIdleState() {
    _idleCallback = null;
    _unlistenIdle();
  }

  /// ### Observes size changes of a component. The observed node is [element] when given, otherwise the node with [id] or the node of [key].
  /// ============================
  ///
  /// {@macro BrowserLifecycle}
  void observeComponentSize(
    LifecycleResizeCallback onResize, {
    GlobalNodeKey<HTMLElement>? key,
    String? id,
    HTMLElement? element,
  }) {
    if (element == null && id.isNullOrEmpty && key == null) {
      printLog('Component key, id or element must be provided');
      return;
    }

    onComponentRendered(() {
      final target =
          element ??
          (id.isNotNullAndEmpty
              ? document.getElementById(id!)
              : key?.currentNode);

      if (target == null) {
        printLog('The component to observe for size change is not found.');
        return;
      }

      _elementResizeCallbacks[target] = onResize;

      if (_isRegistered) {
        _ensureResizeObserver();
        _resizeObserver?.observe(target);
      }
    });
  }

  /// ### Stops observing size changes of a component.
  /// ============================
  ///
  /// {@macro BrowserLifecycle}
  void unobserveComponentSize({
    GlobalNodeKey<HTMLElement>? key,
    String? id,
    HTMLElement? element,
  }) {
    if (element == null && id.isNullOrEmpty && key == null) {
      printLog('Component key, id or element must be provided');
      return;
    }

    final target =
        element ??
        (id.isNotNullAndEmpty
            ? document.getElementById(id!)
            : key?.currentNode);

    if (target != null) {
      _cancelSettle(_elementTag(target));
      _elementResizeCallbacks.remove(target);
      _lastElementSizes.remove(target);
      _resizeObserver?.unobserve(target);

      if (_elementResizeCallbacks.isEmpty) {
        _unlistenResizeObserver();
      }
    }
  }

  /// ### Observes viewport visibility state of a component.
  /// ============================
  ///
  /// [threshold], from 0 to 1, is how much of the component must be in
  /// the viewport for it to count as visible. 0 counts any part of it.
  /// A component larger than the viewport is measured against the
  /// viewport instead, so it can still reach 1 by filling the viewport.
  ///
  /// {@macro BrowserLifecycle}
  void observeComponentVisibility<T extends HTMLElement>(
    LifecycleValueCallback<bool> onVisible, {
    GlobalNodeKey<T>? key,
    String? id,
    HTMLElement? element,
    double threshold = 0,
  }) {
    assert(
      threshold >= 0 && threshold <= 1,
      'threshold must be from 0 to 1, but was $threshold',
    );

    if (id.isNullOrEmpty && key == null && element == null) {
      printLog('Component key, id or element must be provided');
      return;
    }

    onComponentRendered(() {
      final target =
          element ??
          (id.isNotNullAndEmpty
              ? document.getElementById(id!)
              : key?.currentNode);

      if (target == null) {
        printLog('The component to observe for visibility is not found.');
        return;
      }

      // observed afresh, in case it moves to another threshold
      _intersectionObservers[_elementVisibilityThresholds[target]]?.unobserve(
        target,
      );
      _lastElementVisibility.remove(target);

      _elementVisibilityCallbacks[target] = onVisible;
      _elementVisibilityThresholds[target] = threshold;

      if (_isRegistered) _observeVisibility(target);
    });
  }

  /// ### Stops observing viewport visibility state of a component.
  /// ============================
  ///
  /// {@macro BrowserLifecycle}
  void unobserveComponentVisibility<T extends HTMLElement>({
    GlobalNodeKey<T>? key,
    String? id,
    HTMLElement? element,
  }) {
    if (id.isNullOrEmpty && key == null && element == null) {
      printLog('Component key, id or element must be provided');
      return;
    }

    final target =
        element ??
        (id.isNotNullAndEmpty
            ? document.getElementById(id!)
            : key?.currentNode);

    if (target != null) {
      _elementVisibilityCallbacks.remove(target);
      _lastElementVisibility.remove(target);
      final threshold = _elementVisibilityThresholds.remove(target);
      _intersectionObservers[threshold]?.unobserve(target);

      if (_elementVisibilityCallbacks.isEmpty) {
        _unlistenIntersectionObserver();
      }
    }
  }

  // Subclass APIs //

  /// Called when the page is visible on screen
  /// (e.g. user switch back to the tab).
  @protected
  void handleVisible() => whenVisible?.call();

  /// Called when the page is minimized or hidden from screen
  /// (e.g. user switch to another tab).
  @protected
  void handleInactive() => whenInactive?.call();

  /// Called when the page is closed,
  /// reloaded or navigated away from.
  @protected
  void handleClosed() => whenClosed?.call();

  /// Called when the page is resized.
  @protected
  void handleResize(
    Dim height,
    Dim width,
    Orientation orientation,
  ) => whenResized?.call(height, width, orientation);

  /// Called when the system theme changes.
  @protected
  void handleSystemThemeChange(ThemeMode mode) =>
      whenSystemThemeChanged?.call(mode);

  /// Called when the device comes online or offline.
  @protected
  void handleConnectivityChanged(bool isOnline) =>
      whenConnectivityChanged?.call(isOnline);

  /// Called when the device screen orientation changes.
  @protected
  void handleOrientationChange(Orientation orientation) =>
      whenOrientationChanged?.call(orientation);

  /// Called when the page is frozen by the OS/browser.
  @protected
  void handleFrozen() => whenFrozen?.call();

  /// Called when the page is resumed from a frozen state.
  @protected
  void handleResumed() => whenResumed?.call();

  // Private Fields //

  /// How long resizing must pause before a resize callback runs.
  static const _resizeSettle = Duration(milliseconds: 150);

  /// Debounce tags of resize callbacks waiting to run.
  final Set<String> _pendingTags = {};

  final List<void Function()> _cleanups = [];
  final List<StreamSubscription<Event>> _subscriptions = [];

  ResizeObserver? _resizeObserver;
  final Map<Element, LifecycleResizeCallback> _elementResizeCallbacks = {};
  final Map<Element, (double, double)> _lastElementSizes = {};

  /// One per threshold, as an observer's thresholds are set when it is made.
  final Map<double, IntersectionObserver> _intersectionObservers = {};
  final Map<Element, bool> _lastElementVisibility = {};
  final Map<Element, double> _elementVisibilityThresholds = {};
  final Map<Element, LifecycleValueCallback<bool>> _elementVisibilityCallbacks =
      {};

  double? _lastWindowWidth;
  double? _lastWindowHeight;

  Timer? _idleTimer;
  LifecycleCallback? _idleCallback;
  Duration _idleTimeout = const Duration(seconds: 30);

  bool _isRegistered = false;

  JSFunction? _visibilityListener;
  StreamSubscription<BeforeUnloadEvent>? _beforeUnloadSub;
  StreamSubscription<Event>? _resizeSub;
  MediaQueryList? _themeQuery;
  JSFunction? _themeListener;
  StreamSubscription<Event>? _onlineSub;
  StreamSubscription<Event>? _offlineSub;
  MediaQueryList? _orientationQuery;
  JSFunction? _orientationListener;
  JSFunction? _freezeListener;
  JSFunction? _resumeListener;
  JSFunction? _resetIdleListener;

  static const _userEvents = [
    'mousemove',
    'keydown',
    'scroll',
    'touchstart',
    'click',
  ];

  void _resetIdleTimer() {
    _idleTimer?.cancel();

    if (_idleCallback != null) {
      _idleTimer = Timer(
        _idleTimeout,
        () => _idleCallback?.call(),
      );
    }
  }

  void _syncVisibilityListener() {
    if (!_isRegistered) return;

    final needsListener = _whenVisible != null || _whenInactive != null;

    if (needsListener && _visibilityListener == null) {
      _visibilityListener = (() {
        if (document.visibilityState == 'visible') {
          handleVisible();
        } else {
          handleInactive();
        }
      }).toJS;

      document.addEventListener(
        'visibilitychange',
        _visibilityListener!,
      );
      _cleanups.add(_unlistenVisibility);
    } else if (!needsListener && _visibilityListener != null) {
      _unlistenVisibility();
    }
  }

  void _unlistenVisibility() {
    if (_visibilityListener != null) {
      document.removeEventListener(
        'visibilitychange',
        _visibilityListener!,
      );
      _cleanups.remove(_unlistenVisibility);
      _visibilityListener = null;
    }
  }

  void _syncClosedListener() {
    if (!_isRegistered) return;

    if (_whenClosed != null && _beforeUnloadSub == null) {
      _beforeUnloadSub = EventStreamProviders.beforeUnloadEvent
          .forTarget(window)
          .listen((_) => handleClosed());

      _subscriptions.add(_beforeUnloadSub!);
    } else if (_whenClosed == null && _beforeUnloadSub != null) {
      _beforeUnloadSub?.cancel();
      _subscriptions.remove(_beforeUnloadSub);
      _beforeUnloadSub = null;
    }
  }

  /// Runs [action] on the next frame, once layout has settled, unless this
  /// listener is disposed first.
  void _nextFrame(VoidCallback action) => onComponentRendered(() {
    if (_isRegistered) action();
  });

  /// Runs [action] once resizing for [tag] pauses for [_resizeSettle], on the
  /// frame after. Tags are scoped to this listener, so two listeners
  /// observing the same element don't cancel each other.
  void _afterSettle(String tag, VoidCallback action) {
    final key = _settleKey(tag);
    _pendingTags.add(key);

    NakiDebounce.run(key, _resizeSettle, () {
      _pendingTags.remove(key);
      _nextFrame(action);
    });
  }

  /// Cancels a pending [_afterSettle] for [tag].
  void _cancelSettle(String tag) {
    final key = _settleKey(tag);
    _pendingTags.remove(key);
    NakiDebounce.cancel(key);
  }

  String _settleKey(String tag) => 'naki_lifecycle_${hashCode}_$tag';

  /// Debounce tag of an observed element's resizes.
  String _elementTag(Element element) => 'element_${element.hashCode}';

  void _dispatchWindowResize() {
    final width = window.innerWidth.roundDown * 1.0;
    final height = window.innerHeight.roundDown * 1.0;

    if (_lastWindowWidth == width && _lastWindowHeight == height) return;

    _lastWindowWidth = width;
    _lastWindowHeight = height;

    final orientation = width >= height
        ? Orientation.landscape
        : Orientation.portrait;

    handleResize(
      Dim.px(height),
      Dim.px(width),
      orientation,
    );
  }

  void _syncResizeListener() {
    if (!_isRegistered) return;

    if (_whenResized != null && _resizeSub == null) {
      _nextFrame(_dispatchWindowResize);

      _resizeSub = EventStreamProviders.resizeEvent
          .forTarget(window)
          .listen((_) => _afterSettle('window', _dispatchWindowResize));

      _subscriptions.add(_resizeSub!);
    } else if (_whenResized == null && _resizeSub != null) {
      _resizeSub?.cancel();
      _subscriptions.remove(_resizeSub);
      _resizeSub = null;
    }
  }

  void _syncThemeListener() {
    if (!_isRegistered) return;

    if (_whenSystemThemeChanged != null && _themeListener == null) {
      _themeQuery = window.matchMedia(
        '(prefers-color-scheme: dark)',
      );

      handleSystemThemeChange(
        _themeQuery!.matches ? ThemeMode.dark : ThemeMode.light,
      );

      _themeListener = ((MediaQueryList event) {
        handleSystemThemeChange(
          event.matches ? ThemeMode.dark : ThemeMode.light,
        );
      }).toJS;

      _themeQuery!.addEventListener(
        'change',
        _themeListener!,
      );
      _cleanups.add(_unlistenTheme);
    } else if (_whenSystemThemeChanged == null && _themeListener != null) {
      _unlistenTheme();
    }
  }

  void _unlistenTheme() {
    if (_themeQuery != null && _themeListener != null) {
      _themeQuery!.removeEventListener(
        'change',
        _themeListener!,
      );
      _cleanups.remove(_unlistenTheme);

      _themeQuery = null;
      _themeListener = null;
    }
  }

  void _syncConnectivityListener() {
    if (!_isRegistered) return;

    if (_whenConnectivityChanged != null && _onlineSub == null) {
      _onlineSub = EventStreamProviders.onlineEvent
          .forTarget(window)
          .listen((_) => handleConnectivityChanged(true));

      _offlineSub = EventStreamProviders.offlineEvent
          .forTarget(window)
          .listen((_) => handleConnectivityChanged(false));

      _subscriptions.add(_onlineSub!);
      _subscriptions.add(_offlineSub!);
    } else if (_whenConnectivityChanged == null && _onlineSub != null) {
      _onlineSub?.cancel();
      _offlineSub?.cancel();

      _subscriptions.remove(_onlineSub);
      _subscriptions.remove(_offlineSub);

      _onlineSub = null;
      _offlineSub = null;
    }
  }

  void _syncOrientationListener() {
    if (!_isRegistered) return;

    if (_whenOrientationChanged != null && _orientationListener == null) {
      _orientationQuery = window.matchMedia(
        '(orientation: landscape)',
      );

      handleOrientationChange(
        _orientationQuery!.matches
            ? Orientation.landscape
            : Orientation.portrait,
      );

      _orientationListener = ((MediaQueryList event) {
        handleOrientationChange(
          event.matches ? Orientation.landscape : Orientation.portrait,
        );
      }).toJS;

      _orientationQuery!.addEventListener(
        'change',
        _orientationListener!,
      );
      _cleanups.add(_unlistenOrientation);
    } else if (_whenOrientationChanged == null &&
        _orientationListener != null) {
      _unlistenOrientation();
    }
  }

  void _unlistenOrientation() {
    if (_orientationQuery != null && _orientationListener != null) {
      _orientationQuery!.removeEventListener(
        'change',
        _orientationListener!,
      );
      _cleanups.remove(_unlistenOrientation);

      _orientationQuery = null;
      _orientationListener = null;
    }
  }

  void _syncFreezeListener() {
    if (!_isRegistered) return;

    if (_whenFrozen != null && _freezeListener == null) {
      _freezeListener = (() => handleFrozen()).toJS;
      document.addEventListener('freeze', _freezeListener!);
      _cleanups.add(_unlistenFreeze);
    } else if (_whenFrozen == null && _freezeListener != null) {
      _unlistenFreeze();
    }
  }

  void _unlistenFreeze() {
    if (_freezeListener != null) {
      document.removeEventListener(
        'freeze',
        _freezeListener!,
      );
      _cleanups.remove(_unlistenFreeze);
      _freezeListener = null;
    }
  }

  void _syncResumeListener() {
    if (!_isRegistered) return;

    if (_whenResumed != null && _resumeListener == null) {
      _resumeListener = (() => handleResumed()).toJS;
      document.addEventListener('resume', _resumeListener!);
      _cleanups.add(_unlistenResume);
    } else if (_whenResumed == null && _resumeListener != null) {
      _unlistenResume();
    }
  }

  void _unlistenResume() {
    if (_resumeListener != null) {
      document.removeEventListener(
        'resume',
        _resumeListener!,
      );
      _cleanups.remove(_unlistenResume);
      _resumeListener = null;
    }
  }

  void _syncIdleListeners() {
    if (!_isRegistered) return;

    if (_idleCallback != null && _resetIdleListener == null) {
      _resetIdleTimer();

      _resetIdleListener = (() => _resetIdleTimer()).toJS;

      for (final evt in _userEvents) {
        window.addEventListener(evt, _resetIdleListener!);
      }

      _cleanups.add(_unlistenIdle);
    } else if (_idleCallback == null && _resetIdleListener != null) {
      _unlistenIdle();
    }
  }

  void _unlistenIdle() {
    if (_resetIdleListener != null) {
      for (final evt in _userEvents) {
        window.removeEventListener(
          evt,
          _resetIdleListener!,
        );
      }

      _cleanups.remove(_unlistenIdle);
      _resetIdleListener = null;
      _idleTimer?.cancel();
      _idleTimer = null;
    }
  }

  void _ensureResizeObserver() {
    if (_resizeObserver != null) return;

    _resizeObserver = ResizeObserver(
      ((JSArray<ResizeObserverEntry> entries) {
        final list = entries.toDart;

        for (final entry in list) {
          final element = entry.target;
          final rect = entry.contentRect;

          final width = rect.width.roundDown * 1.0;
          final height = rect.height.roundDown * 1.0;

          final lastSize = _lastElementSizes[element];

          if (lastSize != null &&
              lastSize.$1 == width &&
              lastSize.$2 == height) {
            continue;
          }

          _lastElementSizes[element] = (width, height);

          final orientation = width >= height
              ? Orientation.landscape
              : Orientation.portrait;

          void dispatch() => _elementResizeCallbacks[element]?.call(
            Dim.px(height),
            Dim.px(width),
            orientation,
          );

          // a first size, or one to or from nothing (the element was shown
          // or hidden), is a one-off change rather than a resize in
          // progress, so it skips the debounce
          final shownOrHidden =
              lastSize == null ||
              (lastSize.$1 == 0 && lastSize.$2 == 0) ||
              (width == 0 && height == 0);

          if (shownOrHidden) {
            _cancelSettle(_elementTag(element));
            _nextFrame(dispatch);
          } else {
            _afterSettle(_elementTag(element), dispatch);
          }
        }
      }).toJS,
    );

    _cleanups.add(_unlistenResizeObserver);
  }

  void _unlistenResizeObserver() {
    if (_resizeObserver != null) {
      _resizeObserver?.disconnect();
      _cleanups.remove(_unlistenResizeObserver);
      _resizeObserver = null;
    }
  }

  /// Observes [element] with the observer for its threshold.
  void _observeVisibility(Element element) {
    final threshold = _elementVisibilityThresholds[element] ?? 0;
    _intersectionObserverFor(threshold).observe(element);
  }

  IntersectionObserver _intersectionObserverFor(double threshold) {
    if (_intersectionObservers[threshold] case final observer?) {
      return observer;
    }

    if (_intersectionObservers.isEmpty) {
      _cleanups.add(_unlistenIntersectionObserver);
    }

    return _intersectionObservers[threshold] = IntersectionObserver(
      ((JSArray<IntersectionObserverEntry> entries) {
        final list = entries.toDart;

        for (final entry in list) {
          final element = entry.target;
          final isVisible =
              entry.isIntersecting && _visibleShare(entry) >= threshold;

          final lastVisibility = _lastElementVisibility[element];
          if (lastVisibility == isVisible) continue;

          _lastElementVisibility[element] = isVisible;
          _elementVisibilityCallbacks[element]?.call(
            isVisible,
          );
        }
      }).toJS,
      IntersectionObserverInit(threshold: _steps(threshold)),
    );
  }

  /// The ratios an observer for [threshold] reports at.
  ///
  /// 0 needs only the moment it enters and leaves. Otherwise it reports
  /// every 5% as well, since a component larger than the viewport reaches
  /// [threshold] of the viewport at a ratio of its own that can't be known
  /// ahead, and changes as the window is resized.
  JSAny _steps(double threshold) {
    if (threshold == 0) return 0.0.toJS;

    return [
      for (var step = 0; step <= 20; step++) step / 20,
      threshold,
    ].map((ratio) => ratio.toJS).toList().toJS;
  }

  /// How much of [entry]'s component is in view, from 0 to 1: on each
  /// axis, the share of the component, or of the viewport if the
  /// component is larger, and the smaller of the two axes.
  double _visibleShare(IntersectionObserverEntry entry) {
    final box = entry.boundingClientRect;
    final seen = entry.intersectionRect;
    final viewportWidth = entry.rootBounds?.width ?? window.innerWidth;
    final viewportHeight = entry.rootBounds?.height ?? window.innerHeight;

    double share(double seen, double size, double viewport) {
      final whole = size < viewport ? size : viewport;
      return whole <= 0 ? 1 : (seen / whole).clamp(0, 1).toDouble();
    }

    final across = share(seen.width, box.width, viewportWidth.toDouble());
    final down = share(seen.height, box.height, viewportHeight.toDouble());
    return across < down ? across : down;
  }

  void _unlistenIntersectionObserver() {
    if (_intersectionObservers.isEmpty) return;

    for (final observer in _intersectionObservers.values) {
      observer.disconnect();
    }
    _intersectionObservers.clear();
    _cleanups.remove(_unlistenIntersectionObserver);
  }

  /// Start listening to browser and component events.
  ///
  /// This must not be called within the builder of a component.
  /// It should be called once in the main entry point of a
  /// stateful component or main entry point of the application.
  ///
  /// #### NOTE: Calling this in server-side will do nothing.
  void register() {
    if (kIsServer) {
      printLog('BrowserLifecycle will not be registered in server-side');
      return;
    }

    if (_isRegistered) {
      printLog('BrowserLifecycle is already registered');
      return;
    }

    _isRegistered = true;

    _syncIdleListeners();
    _syncVisibilityListener();
    _syncClosedListener();
    _syncResizeListener();
    _syncThemeListener();
    _syncConnectivityListener();
    _syncOrientationListener();
    _syncFreezeListener();
    _syncResumeListener();

    if (_elementResizeCallbacks.isNotEmpty) {
      _ensureResizeObserver();

      for (final element in _elementResizeCallbacks.keys) {
        _resizeObserver?.observe(element);
      }
    }

    for (final element in _elementVisibilityCallbacks.keys) {
      _observeVisibility(element);
    }
  }

  /// Stops listening to page and component lifecycle events
  /// and cleans up resources.
  ///
  /// **NOTE:** This method must be called in the [StatefulComponent]'s
  /// `dispose` method.
  void dispose() {
    if (kIsServer || !_isRegistered) return;

    _isRegistered = false;

    for (final key in _pendingTags) NakiDebounce.cancel(key);
    _pendingTags.clear();

    for (final subscription in List.of(_subscriptions)) subscription.cancel();
    for (final cleanup in List.of(_cleanups)) cleanup();

    _elementVisibilityCallbacks.clear();
    _elementVisibilityThresholds.clear();
    _elementResizeCallbacks.clear();
    _lastElementVisibility.clear();
    _lastElementSizes.clear();
    _subscriptions.clear();
    _idleTimer?.cancel();
    _cleanups.clear();

    _idleTimer = null;
    _lastWindowWidth = null;
    _lastWindowHeight = null;
    _beforeUnloadSub = null;
    _resizeSub = null;
    _themeQuery = null;
    _onlineSub = null;
    _offlineSub = null;

    _themeListener = null;
    _visibilityListener = null;
    _orientationListener = null;
    _freezeListener = null;
    _resumeListener = null;
    _resetIdleListener = null;
    _orientationQuery = null;
    _resizeObserver = null;
    _intersectionObservers.clear();
  }
}
