part of 'index.dart';

/// {@template Snackbar}
/// A component that displays a snackbar / toast notification
/// positioned dynamically on the screen.
///
/// ### Example
/// ```dart
/// final controller = OverlayController();
///
/// Column(children: [
///   Button(
///     child: NakiText('Show Snackbar'),
///     onPressed: () {
///       controller.open();
///     },
///   ),
/// ])
///
/// Snackbar(
///   controller: controller,
///   content: NakiText('Item saved'),
///   position: SnackbarPosition.bottom,
///   duration: Duration(seconds: 3),
/// )
/// ```
/// {@endtemplate}
class Snackbar extends StatefulComponent {
  /// Content displayed in the snackbar.
  ///
  /// Usually a [NakiText] component, but can be any other component.
  final Component content;

  /// Duration before the snackbar closes (default: 5 seconds).
  final Duration duration;

  /// Snackbar position (default: bottom center).
  final SnackbarPosition position;

  /// Whether to display a close icon (default: `false`).
  final bool showCloseIcon;

  /// Callback invoked when the snackbar is closed.
  final VoidCallback? onClose;

  /// Controller for managing the snackbar's open/close state.
  ///
  /// Leave it out when showing the snackbar with [showSnackbar],
  /// which automatically controls it.
  final OverlayController? controller;

  /// Snackbar background color.
  final Color? backgroundColor;

  /// Snackbar background gradient.
  ///
  /// ### Example
  /// ```dart
  /// Snackbar(
  ///   content: NakiText('Gradient Snackbar'),
  ///   controller: controller,
  ///   gradient: Gradient()
  ///     ..applyLinear(colors: [Colors.purple, Colors.indigo]),
  /// )
  /// ```
  final Gradient? gradient;

  /// Color applied on the snackbar [content].
  final Color? foregroundColor;

  /// Color applied on the close icon.
  final Color? closeIconColor;

  /// Snackbar border radius.
  final BorderRadiusData? borderRadius;

  /// Snackbar content padding.
  final EdgeInsets? padding;

  /// Size constraints of the snackbar.
  final SizeConstraints? sizeConstraints;

  /// Optional CSS classes applied to the snackbar.
  final String? classes;

  /// Theme token overrides for this Snackbar and its descendants.
  ///
  /// A property of this Snackbar that sets the same value takes precedence.
  final SnackbarStyle? style;

  /// {@macro Snackbar}
  const Snackbar({
    super.key,
    this.style,
    required this.content,
    this.position = SnackbarPosition.bottom,
    this.showCloseIcon = false,
    this.duration = const Duration(seconds: 5),
    this.controller,
    this.sizeConstraints,
    this.onClose,
    this.backgroundColor,
    this.gradient,
    this.foregroundColor,
    this.closeIconColor,
    this.borderRadius,
    this.padding,
    this.classes,
  });

  @override
  State<Snackbar> createState() => _SnackbarState();
}

class _SnackbarState extends State<Snackbar>
    with NakiOverlayVisibilityMixin<Snackbar> {
  Timer? _timer;

  late final _id = nakiDomId(context, 'snackbar');

  /// Controller used when neither the component nor a host provides one.
  final _ownController = OverlayController();

  late OverlayController _controller = _resolveController();

  OverlayController _resolveController() =>
      component.controller ??
      OverlayEntryScope.maybeOf(context) ??
      _ownController;

  @override
  Duration get exitDuration => const Duration(milliseconds: 200);

  @override
  void setState(VoidCallback fn) {
    if (mounted && kIsWeb) super.setState(fn);
  }

  @override
  void initState() {
    super.initState();

    final isOpen = _controller.isOpen;
    syncVisibility(isOpen, rebuild: false);

    if (isOpen) SnackbarRegistry.onOpen(_controller, deferClose: true);
    _controller.addListener(_onControllerChanged);

    _scheduleAutoDismiss();
  }

  @override
  void didUpdateComponent(Snackbar oldComponent) {
    super.didUpdateComponent(oldComponent);

    final controller = _resolveController();
    if (controller != _controller) {
      _controller.removeListener(_onControllerChanged);
      SnackbarRegistry.onClose(_controller);

      _controller = controller..addListener(_onControllerChanged);
      syncVisibility(controller.isOpen, rebuild: false);

      if (controller.isOpen) {
        SnackbarRegistry.onOpen(controller, deferClose: true);
        _scheduleAutoDismiss();
      }
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.removeListener(_onControllerChanged);
    SnackbarRegistry.onClose(_controller);
    super.dispose();
  }

  /// Handles controller changes
  void _onControllerChanged() {
    final isOpen = _controller.isOpen;
    if (isOpen == isInteractive) return;

    if (isOpen) {
      SnackbarRegistry.onOpen(_controller);
      _scheduleAutoDismiss();
    } else {
      _timer?.cancel();
      _timer = null;
      SnackbarRegistry.onClose(_controller);
    }

    syncVisibility(isOpen);
  }

  /// Schedules the auto-dismiss timer
  void _scheduleAutoDismiss() {
    _timer?.cancel();
    final isOpen = _controller.isOpen;
    if (isOpen && kIsWeb) _timer = Timer(component.duration, _close);
  }

  /// Closes the snackbar
  void _close() {
    _timer?.cancel();
    _timer = null;
    component.onClose?.call();
    _controller.close();
  }

  /// Returns offset properties when appbar or bottom navbar is present
  Map<String, String>? get _offsetProps {
    final scaffold = Scaffold.maybeOf(context);

    if (scaffold != null) {
      String appbarHeight = Tokens.current.appbarHeight.name;
      String bottomNavbarHeight = Tokens.current.bottomNavbarHeight.name;

      appbarHeight = 'var($appbarHeight, ${Tokens.current.appbarHeight.value})';
      bottomNavbarHeight =
          'var($bottomNavbarHeight, ${Tokens.current.bottomNavbarHeight.value})';

      final appbarOffset =
          'var(${Tokens.current.appbarOffset}, '
          'calc($appbarHeight + ${Css.safeAreaTop}))';

      final bottomNavbarOffset =
          'var(${Tokens.current.bottomNavbarOffset}, '
          'calc($bottomNavbarHeight + ${Css.safeAreaBottom}))';

      final isTopPosition =
          component.position == .top ||
          component.position == .topLeft ||
          component.position == .topRight;

      final isBottomPosition =
          component.position == .bottom ||
          component.position == .bottomLeft ||
          component.position == .bottomRight;

      if (isTopPosition && scaffold.hasAppbar) {
        return {
          Tokens.current.snackbarOffset.name: 'calc($appbarOffset + 5px)',
        };
      }

      if (isBottomPosition && scaffold.hasBottomNavbar) {
        return {
          Tokens.current.snackbarOffset.name: 'calc($bottomNavbarOffset + 5px)',
        };
      }
    }

    return null;
  }

  @override
  Component build(BuildContext context) {
    if (!isVisible) return const SizedBox();

    final effectiveStyles = {
      ...?component.style?.props,
      Tokens.current.snackbarBgColor.name: ?component.backgroundColor?.value,
      Tokens.current.snackbarForegroundColor.name:
          ?component.foregroundColor?.value,
      Tokens.current.snackbarBorderRadius.name: ?component.borderRadius?.value,
      Tokens.current.snackbarPadding.name: ?component.padding?.value,
      ...?component.sizeConstraints?.props,
      // an offset set in the style replaces the one fitted to the scaffold
      if (component.style?.offset == null) ...?_offsetProps,
      ...?component.gradient?.props,
    };

    final baseClass = 'naki-snackbar ${component.position.className}';
    final effectiveClasses = joinClasses([?component.classes, baseClass]);

    final List<Component> effectiveChildren = [
      // main content
      component.content,

      // optional close icon
      if (component.showCloseIcon)
        Icon(
          MaterialIcons.icon_round_close,
          size: 20,
          color: component.closeIconColor ?? context.red,
          onTap: _close,
          semanticLabel: 'Close notification',
        ),
    ];

    final Component _snackbar = .element(
      tag: 'naki-snackbar',
      id: _id,
      key: component.key,
      classes: effectiveClasses,
      attributes: {
        'role': 'status',
        'aria-live': 'polite',
        ...exitAttributes,
      },
      styles: Styles(raw: effectiveStyles),
      children: effectiveChildren,
    );

    return StyleScope(
      id: 'naki.snackbar',
      rules: OverlaysStyles.snackbar,
      child: OverlayEntryScope.maybeOf(context) != null
          ? _snackbar
          : OverlayScope(id: _id, child: _snackbar),
    );
  }
}
