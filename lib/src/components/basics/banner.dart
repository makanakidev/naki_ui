part of 'index.dart';

/// {@template Banner}
/// A component for presenting callout notifications, banners,
/// or inline feedback messages with severity color coding.
///
/// ### Example
/// ```dart
/// Banner(
///   primary: NakiText('Success'),
///   secondary: NakiText('Your changes have been saved.'),
///   severity: BannerType.success,
/// )
/// ```
/// {@endtemplate}
class Banner extends StatelessComponent {
  /// This is the main component that is always displayed.
  ///
  /// It is usually a text component but can be any other component.
  final Component? primary;

  /// Optional component displayed below [primary].
  final Component? secondary;

  /// Optional list of action components such as buttons or icons.
  ///
  /// They sit at the trailing edge below [primary] and [secondary], or beside
  /// them once the banner is at least 560px wide.
  final List<Component>? actions;

  /// Severity status (info, success, warning, error, neutral).
  final BannerType severity;

  /// Optional leading icon component.
  final Icon? icon;

  /// Whether the banner can be dismissed via a close icon.
  final bool dismissible;

  /// Callback executed when the close icon is clicked.
  final VoidCallback? onClose;

  /// Background color of the banner.
  final Color? backgroundColor;

  /// Background gradient of the banner.
  ///
  /// ### Example
  /// ```dart
  /// Banner(
  ///   primary: NakiText('Welcome!'),
  ///   gradient: Gradient()..applyLinear(colors: [Colors.indigo, Colors.teal]),
  /// )
  /// ```
  final Gradient? gradient;

  /// Color applied on the banner content.
  final Color? foregroundColor;

  /// Close icon color (default: red).
  final Color? closeIconColor;

  /// Border attributes of the banner container.
  final BorderData? border;

  /// Padding inside the banner container.
  final EdgeInsets? padding;

  /// Size constraints of the banner container.
  final SizeConstraints? sizeConstraints;

  /// Additional CSS classes applied to the banner.
  final String? classes;

  /// Theme token overrides for this Banner and its descendants.
  ///
  /// A property of this Banner that sets the same value takes precedence.
  final BannerStyle? style;

  /// {@macro Banner}
  const Banner({
    this.severity = BannerType.info,
    this.dismissible = false,
    this.actions,
    this.icon,
    this.onClose,
    this.backgroundColor,
    this.gradient,
    this.foregroundColor,
    this.border,
    this.padding,
    this.classes,
    super.key,
    this.style,
    this.primary,
    this.secondary,
    this.closeIconColor,
    this.sizeConstraints,
  });

  @override
  Component build(BuildContext context) {
    final effectiveStyles = {
      ...?style?.props,
      Tokens.current.bannerBgColor.name: ?backgroundColor?.value,
      Tokens.current.bannerForegroundColor.name: ?foregroundColor?.value,
      Tokens.current.bannerPadding.name: ?padding?.value,
      ...?sizeConstraints?.props,
      ...?border?.props,
      ...?gradient?.props,
    };

    final hasActions = actions?.isNotEmpty ?? false;

    final baseClass = 'naki-banner banner-${severity.name}';
    final effectiveClasses = joinClasses([
      ?classes,
      baseClass,
      if (hasActions) 'banner-has-actions',
    ]);

    final effectiveChildren = hasActions
        ? [_buildActionsLayout(context)]
        : _buildRow(context);

    return StyleScope(
      id: 'naki.banner',
      rules: BasicsStyles.banner,
      child: .element(
        tag: 'naki-banner',
        key: key,
        classes: effectiveClasses,
        attributes: const {'role': 'alert'},
        styles: Styles(raw: effectiveStyles),
        children: effectiveChildren,
      ),
    );
  }

  /// Builds the single row used without actions: icon, content and close.
  List<Component> _buildRow(BuildContext context) => [
    // leading icon
    ?icon,

    // content area
    span(classes: 'banner-content', [
      // primary component (e.g title)
      ?primary,

      // secondary component (e.g subtitle)
      ?secondary,
    ]),

    // trailing close button
    if (dismissible) _buildCloseIcon(context),
  ];

  /// Builds the grid used with actions.
  ///
  /// The banner is a size container, so the grid can put the actions under
  /// the content at the trailing edge, or beside it on a wide banner, from
  /// the banner's own width rather than the viewport's.
  Component _buildActionsLayout(BuildContext context) {
    return span(classes: 'banner-layout', [
      // leading icon
      if (icon != null) span(classes: 'banner-icon', [icon!]),

      // content area
      span(classes: 'banner-content', [?primary, ?secondary]),

      // action buttons
      span(classes: 'banner-actions', actions!),

      // trailing close button
      if (dismissible)
        span(classes: 'banner-close', [_buildCloseIcon(context)]),
    ]);
  }

  /// Builds the close icon that calls [onClose].
  Component _buildCloseIcon(BuildContext context) => Icon(
    MaterialIcons.icon_round_close,
    size: 20,
    color: closeIconColor ?? context.red,
    onTap: onClose,
    semanticLabel: 'Dismiss banner',
  );
}
