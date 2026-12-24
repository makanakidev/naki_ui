part of 'index.dart';

/// {@template Tooltip}
/// A component that displays contextual tooltip text or content when
/// hovering or focusing over the [child] component. On touch screens a tap
/// on [child] shows it until a tap elsewhere, or for three seconds.
///
/// It opens at [position] and stays anchored to [child]
/// inside the safe areas and the Scaffold's bars: it flips to the
/// opposite side when only that side fits, and slides along [child]
/// when it would cross an edge, its arrow still pointing at [child].
///
/// ### Example
/// ```dart
/// Tooltip(
///   text: 'Settings',
///   position: TooltipPosition.bottom,
///   child: Button(child: NakiText('Open')),
/// )
/// ```
/// {@endtemplate}
class Tooltip extends StatefulComponent {
  /// Target component wrapped by the tooltip.
  final Component child;

  /// Text displayed in the tooltip when [content] is not defined.
  final String? text;

  /// Custom content that overrides [text].
  final Component? content;

  /// Tooltip placement (top, bottom, left, right).
  final TooltipPosition position;

  /// Tooltip background color.
  final Color? backgroundColor;

  /// Tooltip background gradient.
  ///
  /// ### Example
  /// ```dart
  /// Tooltip(
  ///   text: 'Info tooltip',
  ///   gradient: Gradient()..applyLinear(colors: [Colors.blue, Colors.teal]),
  ///   child: Icon(Icons.info),
  /// )
  /// ```
  final Gradient? gradient;

  /// Color applied to the tooltip content.
  final Color? foregroundColor;

  /// Tooltip border radius.
  final BorderRadiusData? borderRadius;

  /// Tooltip content padding.
  final EdgeInsets? padding;

  /// Size constraints of the tooltip content.
  final SizeConstraints? sizeConstraints;

  /// Whether the tooltip's wrapper fills its
  /// parent's width, so a [child] that stretches
  /// can span it. By default the wrapper hugs [child].
  final bool expand;

  /// Optional CSS classes applied to the tooltip content.
  final String? classes;

  /// Unique identifier used to connect the target
  /// and tooltip content.
  final String? id;

  /// Theme token overrides for this Tooltip and its descendants.
  ///
  /// A property of this Tooltip that sets the same value takes precedence.
  final TooltipStyle? style;

  /// {@macro Tooltip}
  const Tooltip({
    super.key,
    this.style,
    required this.child,
    this.position = TooltipPosition.top,
    this.text,
    this.content,
    this.backgroundColor,
    this.gradient,
    this.foregroundColor,
    this.borderRadius,
    this.padding,
    this.sizeConstraints,
    this.expand = false,
    this.classes,
    this.id,
  }) : assert(
         text != null || content != null,
         'Either text or content must be provided',
       );

  @override
  State<Tooltip> createState() => _TooltipState();
}

class _TooltipState extends State<Tooltip>
    with NakiStatefulMixin, NakiPlacementMixin {
  /// How long a tooltip shown by a tap stays up,
  /// unless a tap outside hides it first.
  static const _touchShowDuration = Duration(seconds: 3);

  /// How far, in CSS pixels, a touch may move and still be a tap.
  static const _touchSlop = 10.0;

  late final tooltipId = nakiDomId(context, 'tooltip', id: component.id);

  /// Whether a tap shows the tooltip on a touch screen.
  bool _touchOpen = false;

  /// Whether Escape dismissed the tooltip.
  bool _dismissed = false;

  /// Hides a tooltip shown by a tap after [_touchShowDuration].
  Timer? _touchHideTimer;

  /// Sets the root's `touch-open` attribute at once, so the content shows
  /// and can be measured, and keeps it in state: a rebuild, such as one
  /// from a browser toolbar resizing the page, would otherwise remove it.
  void _setTouchOpen(HTMLElement root, bool open) {
    open
        ? root.setAttribute('touch-open', '')
        : root.removeAttribute('touch-open');
    if (mounted && _touchOpen != open) setState(() => _touchOpen = open);
  }

  /// Sets the root's `dismissed` attribute at once and
  /// keeps it in state, as [_setTouchOpen] does.
  void _setDismissed(HTMLElement root, bool dismissed) {
    dismissed
        ? root.setAttribute('dismissed', '')
        : root.removeAttribute('dismissed');
    if (mounted && _dismissed != dismissed) {
      setState(() => _dismissed = dismissed);
    }
  }

  /// Parses the maximum border radius from a given string.
  double _parseMaxRadius(String? radiusStr, {double fallback = 12.0}) {
    if (radiusStr.isNullOrEmpty) return fallback;

    final parts = radiusStr!.trim().split(RegExp(r'\s+'));
    final radii = <double>[];

    for (final part in parts) {
      final cleaned = part.replaceAll(RegExp(r'[^0-9.]'), '');
      final val = double.tryParse(cleaned);
      if (val != null) radii.add(val);
    }

    if (radii.isEmpty) return fallback;

    return radii.reduce((a, b) => a > b ? a : b);
  }

  @override
  Map<String, String> computePlacement(
    HTMLElement overlay,
    HTMLElement anchor,
    ({double top, double right, double bottom, double left}) bounds,
  ) {
    const gap = 8.0;
    const arrowLength = 8.0;
    const arrowHalfBase = 6.0;
    const arrowOverlap = 1.0;

    final maxCornerRadius = _parseMaxRadius(component.borderRadius?.value);
    final arrowInset = maxCornerRadius + arrowHalfBase;

    final position = component.position;
    final tip = elementEdges(overlay);
    final target = elementEdges(anchor);

    final placed = placePopover(
      position: switch (position) {
        TooltipPosition.top => PopoverPosition.top,
        TooltipPosition.bottom => PopoverPosition.bottom,
        TooltipPosition.left => PopoverPosition.left,
        TooltipPosition.right => PopoverPosition.right,
      },
      popover: tip,
      anchor: target,
      safe: bounds,
      gap: gap,
    );

    if (placed.shiftX == 0 && placed.shiftY == 0) return const {};

    final vertical =
        position == TooltipPosition.top || position == TooltipPosition.bottom;
    final sideShift = vertical ? placed.shiftY : placed.shiftX;
    final slide = vertical ? placed.shiftX : placed.shiftY;

    final width = tip.right - tip.left;
    final height = tip.bottom - tip.top;
    final size = vertical ? height : width;
    final across = vertical ? width : height;
    final targetSize = vertical
        ? target.bottom - target.top
        : target.right - target.left;

    final flipped = sideShift.abs() >= size + targetSize;
    final startsBefore =
        position == TooltipPosition.top || position == TooltipPosition.left;

    final limit = max(0.0, across / 2 - arrowInset);
    final arrowSlide = (-slide).clamp(-limit, limit).roundDown;

    final crossing = (size + arrowLength - 2 * arrowOverlap).roundDown;
    final arrowSide = !flipped ? 0 : (startsBefore ? -crossing : crossing);

    return {
      'translate':
          '${placed.shiftX.roundDown.toPx} ${placed.shiftY.roundDown.toPx}',
      kTooltipArrowXVar: '${vertical ? arrowSlide : arrowSide}px',
      kTooltipArrowYVar: '${vertical ? arrowSide : arrowSlide}px',
      if (flipped) kTooltipArrowRotateVar: '180deg',
    };
  }

  @override
  FutureOr<VoidCallback?> afterRender(BuildContext context) {
    final root = document.getElementById(tooltipId) as HTMLElement?;

    final target =
        root?.querySelector(
              '.naki-tooltip-target *'
              ':is(a[href], button, input, select, textarea, [tabindex])',
            )
            as HTMLElement?;

    final pressTarget =
        root?.querySelector('.naki-tooltip-target') as HTMLElement?;

    if (root == null || pressTarget == null) return null;

    final contentId = '${tooltipId}_content';
    target?.setAttribute('aria-describedby', contentId);

    final touch = _touchTap(root, pressTarget);
    if (target == null) return touch;

    final subscriptions = [
      EventStreamProviders.keyDownEvent.forTarget(root).listen((event) {
        if (event.key != 'Escape') return;
        event.preventDefault();
        _setDismissed(root, true);
        (document.activeElement as HTMLElement?)?.blur();
      }),

      EventStreamProviders.mouseLeaveEvent.forTarget(root).listen((_) {
        _setDismissed(root, false);
      }),

      EventStreamProviders.focusEvent.forTarget(target).listen((_) {
        _setDismissed(root, false);
      }),
    ];

    return () {
      touch();

      if (target.getAttribute('aria-describedby') == contentId) {
        target.removeAttribute('aria-describedby');
      }

      for (final subscription in subscriptions) {
        subscription.cancel();
      }
    };
  }

  /// Shows the tooltip from a tap and hides it after [_touchShowDuration].
  ///
  /// A tap again while it shows restarts the time.
  void _showTouch(HTMLElement root) {
    _setDismissed(root, false);
    _setTouchOpen(root, true);
    place();

    _touchHideTimer?.cancel();
    _touchHideTimer = Timer(_touchShowDuration, () => _hideTouch(root));
  }

  /// Hides a tooltip shown by a tap.
  void _hideTouch(HTMLElement root) {
    _touchHideTimer?.cancel();
    _setTouchOpen(root, false);
    stopPlacing();
  }

  @override
  void onTapOutside(Event event) {
    final root = document.getElementById(tooltipId) as HTMLElement?;
    if (root != null && _touchOpen) _hideTouch(root);
  }

  /// Shows the tooltip when [pressTarget] is tapped, as touch screens can't
  /// hover. Returns a callback that cancels the listeners and the timer.
  VoidCallback _touchTap(HTMLElement root, HTMLElement pressTarget) {
    (double, double)? start;

    void onStart(TouchEvent event) {
      start = null;

      // a second finger is a pinch, not a tap
      if (event.touches.length != 1) return;

      final touch = event.touches.item(0)!;
      start = (touch.clientX, touch.clientY);
    }

    // a touch that moves past the slop is a scroll, not a tap; touch events
    // keep reporting moves after the browser takes the touch over
    void onMove(TouchEvent event) {
      final origin = start;
      if (origin == null || event.touches.length != 1) return;

      final touch = event.touches.item(0)!;
      final dx = touch.clientX - origin.$1;
      final dy = touch.clientY - origin.$2;
      if (dx * dx + dy * dy > _touchSlop * _touchSlop) start = null;
    }

    void onEnd(TouchEvent event) {
      final tapped = start != null;
      start = null;
      if (tapped) _showTouch(root);
    }

    final subscriptions = [
      const EventStreamProvider<TouchEvent>(
        'touchstart',
      ).forTarget(pressTarget).listen(onStart),

      const EventStreamProvider<TouchEvent>(
        'touchmove',
      ).forTarget(pressTarget).listen(onMove),

      for (final type in ['touchend', 'touchcancel'])
        EventStreamProvider<TouchEvent>(
          type,
        ).forTarget(pressTarget).listen(onEnd),
    ];

    return () {
      _touchHideTimer?.cancel();
      for (final subscription in subscriptions) {
        subscription.cancel();
      }
    };
  }

  @override
  Component build(BuildContext context) {
    if (component.content == null && component.text.isNullOrEmpty) {
      return component.child;
    }

    final effectiveStyles = {
      ...?component.style?.props,
      Tokens.current.tooltipBgColor.name: ?component.backgroundColor?.value,
      Tokens.current.tooltipTextColor.name: ?component.foregroundColor?.value,
      Tokens.current.tooltipBorderRadius.name: ?component.borderRadius?.value,
      Tokens.current.tooltipPadding.name: ?component.padding?.value,
      ...?component.gradient?.props,
      if (component.expand) 'width': '100%',
    };

    final baseClass = 'naki-tooltip-content tooltip-${component.position.name}';
    final effectiveClasses = joinClasses([?component.classes, baseClass]);

    return StyleScope(
      id: 'naki.tooltip',
      rules: OverlaysStyles.tooltip,
      child: .element(
        tag: 'naki-tooltip',
        id: tooltipId,
        key: component.key,
        classes: 'naki-tooltip',
        attributes: {
          if (_touchOpen) 'touch-open': '',
          if (_dismissed) 'dismissed': '',
        },
        styles: Styles(raw: effectiveStyles),
        children: [
          // Target
          span(
            classes: 'naki-tooltip-target',
            events: {
              'mouseenter': (_) => place(),
              'focusin': (_) => place(),
              'pointerdown': (_) => place(),
              'mouseleave': (_) => stopPlacing(),
              'focusout': (_) => stopPlacing(),
            },
            [component.child],
          ),

          // Content
          div(
            key: placementKey,
            id: '${tooltipId}_content',
            classes: effectiveClasses,
            attributes: {'role': 'tooltip', ...placementAttributes},
            styles: Styles(
              raw: {...?component.sizeConstraints?.props, ...placement},
            ),
            [component.content ?? .text(component.text!)],
          ),
        ],
      ),
    );
  }
}
