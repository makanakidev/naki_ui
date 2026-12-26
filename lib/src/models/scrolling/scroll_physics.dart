part of 'index.dart';

/// Defines scrolling physics rules for scroll views.
abstract class ScrollPhysics {
  /// Creates a new [ScrollPhysics] configuration.
  const ScrollPhysics();

  /// Gets the physics type enumeration.
  ScrollPhysicsType get type;

  /// Returns CSS properties corresponding to this physics rule.
  Map<String, String> props(ScrollDirection direction) {
    final isHoriz = direction == ScrollDirection.horizontal;

    switch (type) {
      case ScrollPhysicsType.neverScrollable:
        return {'overflow': 'hidden'};
      case ScrollPhysicsType.bouncing:
        return {
          'overflow-x': isHoriz ? 'auto' : 'hidden',
          'overflow-y': !isHoriz ? 'auto' : 'hidden',
          'overscroll-behavior': 'auto',
          '-webkit-overflow-scrolling': 'touch',
        };
      case ScrollPhysicsType.clamping:
        return {
          'overflow-x': isHoriz ? 'auto' : 'hidden',
          'overflow-y': !isHoriz ? 'auto' : 'hidden',
          'overscroll-behavior-${isHoriz ? 'x' : 'y'}': 'none',
        };
      case ScrollPhysicsType.snapping || ScrollPhysicsType.page:
        return {
          'overflow-x': isHoriz ? 'auto' : 'hidden',
          'overflow-y': !isHoriz ? 'auto' : 'hidden',
          'scroll-snap-type': isHoriz ? 'x mandatory' : 'y mandatory',
        };
      case ScrollPhysicsType.adaptive:
        return {
          'overflow-x': isHoriz ? 'scroll' : 'hidden',
          'overflow-y': !isHoriz ? 'scroll' : 'hidden',
        };
    }
  }
}

/// Scroll physics that prevents user scrolling.
class NeverScrollableScrollPhysics extends ScrollPhysics {
  /// Creates a scroll physics that prevents user scrolling.
  const NeverScrollableScrollPhysics();

  @override
  ScrollPhysicsType get type => ScrollPhysicsType.neverScrollable;
}

/// Scroll physics that allows bounce effect at boundaries (iOS-style).
class BouncingScrollPhysics extends ScrollPhysics {
  /// Creates a scroll physics that allows bounce effect
  /// at boundaries (iOS-style).
  const BouncingScrollPhysics();

  @override
  ScrollPhysicsType get type => ScrollPhysicsType.bouncing;
}

/// Scroll physics that clamps content strictly inside
/// boundaries (Android-style).
class ClampingScrollPhysics extends ScrollPhysics {
  /// Creates a scroll physics that clamps content strictly inside
  /// boundaries (Android-style).
  const ClampingScrollPhysics();

  @override
  ScrollPhysicsType get type => ScrollPhysicsType.clamping;
}

/// Scroll physics that always allows scrolling even if content fits.
class AlwaysScrollableScrollPhysics extends ScrollPhysics {
  /// Creates a scroll physics that always allows scrolling
  /// even if content fits.
  const AlwaysScrollableScrollPhysics();

  @override
  ScrollPhysicsType get type => ScrollPhysicsType.adaptive;
}

/// Scroll physics that snaps scrolling to the nearest item.
class SnappingScrollPhysics extends ScrollPhysics {
  /// Creates a scroll physics that snaps scrolling to the nearest item.
  const SnappingScrollPhysics();

  @override
  ScrollPhysicsType get type => ScrollPhysicsType.snapping;
}

/// Scroll physics that moves a `PageView` one page per gesture.
///
/// ### Example: a feed of full-screen sections
/// ```dart
/// PageView(
///   direction: ScrollDirection.vertical,
///   physics: const PageScrollPhysics(level: PageScrollLevel.global),
///   children: [
///     Section1(),
///     Section2(),
///   ],
/// )
/// ```
class PageScrollPhysics extends ScrollPhysics {
  /// What moves one page at a time (default: [PageScrollLevel.pageView]).
  ///
  /// With [PageScrollLevel.global] the document scrolls instead of the
  /// page view, and a page taller than the screen scrolls through before
  /// the next one. The page's wheel handling is a script that `NakiApp`
  /// loads, so it works on a server-rendered page too.
  final PageScrollLevel level;

  /// Creates a scroll physics that moves one page per gesture.
  const PageScrollPhysics({this.level = PageScrollLevel.pageView});

  @override
  ScrollPhysicsType get type => ScrollPhysicsType.page;

  /// Whether this moves the document in [direction].
  bool isGlobal(ScrollDirection direction) =>
      level == PageScrollLevel.global && direction == ScrollDirection.vertical;

  // the document scrolls, so the page view itself does not
  @override
  Map<String, String> props(ScrollDirection direction) =>
      isGlobal(direction) ? const {} : super.props(direction);
}
