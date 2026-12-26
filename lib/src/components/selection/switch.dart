part of 'index.dart';

/// {@template Switch}
/// A component that displays a toggle switch, with support
/// for an optional text label placed on either the left
/// or the right side.
///
/// ### Example
/// ```dart
/// Switch(
///   label: 'Enable Notifications',
///   isActive: true,
///   labelPosition: Position.left,
///   expand: true,
///   onChange: (active) {
///     print('Switch is active: $active');
///   },
/// )
/// ```
///
/// Give [activeIcon] and [inactiveIcon] to draw an icon on the thumb, for
/// example a theme toggle:
///
/// ```dart
/// Switch(
///   isActive: isDark,
///   activeIcon: MaterialSymbols.icon_dark_mode,
///   inactiveIcon: MaterialSymbols.icon_light_mode,
///   onChange: (dark) => setThemeMode(dark),
/// )
/// ```
/// {@endtemplate}
class Switch extends StatelessComponent {
  /// The label text displayed next to the switch.
  final String? label;

  /// Unique identifier of the switch.
  final String? id;

  /// Name used when this switch participates in a native form.
  final String? name;

  /// Value submitted when the switch is active.
  final String? value;

  /// Style applied to [label].
  final TextStyle? labelStyle;

  /// Position of the [label] relative to the switch
  /// (defaults to [Position.left]).
  final Position labelPosition;

  /// Custom color applied to the switch thumb.
  final Color? thumbColor;

  /// Icon drawn on the thumb while the switch is active.
  final IconData? activeIcon;

  /// Icon drawn on the thumb while the switch is inactive.
  final IconData? inactiveIcon;

  /// Whether the switch is currently active (toggled `on`).
  final bool isActive;

  /// Callback invoked when the user toggles the switch.
  final ValueChanged<bool> onChange;

  /// Whether the switch is disabled (non-interactive).
  final bool disabled;

  /// Additional CSS classes applied to the switch component.
  final String? classes;

  /// Accessible name announced by screen readers.
  /// Wins over [label] for the accessible name.
  final String? semanticLabel;

  /// Force this component to occupy the entire available horizontal
  /// space (the `label` and `switch` will be evenly spaced).
  final bool expand;

  /// Theme token overrides for this Switch and its descendants.
  ///
  /// A property of this Switch that sets the same value takes precedence.
  final SwitchStyle? style;

  /// {@macro Switch}
  Switch({
    super.key,
    this.style,
    required this.onChange,
    this.labelPosition = Position.left,
    this.disabled = false,
    this.expand = false,
    this.isActive = false,
    this.id,
    this.name,
    this.value,
    this.classes,
    this.semanticLabel,
    this.label,
    this.thumbColor,
    this.activeIcon,
    this.inactiveIcon,
    this.labelStyle,
  }) : assert(
         labelPosition == Position.left || labelPosition == Position.right,
         'Unsupported label position: $labelPosition',
       );

  @override
  Component build(BuildContext context) {
    final String _id = nakiDomId(context, 'switch', id: id);
    final bool shouldExpand = label.isNotNullAndEmpty && expand;
    final List<Component> children = [];

    const String baseClass = 'naki-switch';
    final String effectiveClasses = joinClasses([?classes, baseClass]);
    final bool hasIcons = activeIcon != null || inactiveIcon != null;

    // Add switch
    final control = input<bool>(
      id: _id,
      key: key,
      name: name,
      value: value,
      type: InputType.checkbox,
      classes: effectiveClasses,
      attributes: {
        'role': 'switch',
        'fcs': ?(!disabled ? '' : null),
        if (hasIcons) 'data-icons': '',
        'aria-label': ?(semanticLabel ?? label),
      },
      checked: isActive,
      disabled: disabled,
      onChange: disabled ? null : onChange,
    );

    // Add icons
    children.add(
      !hasIcons
          ? control
          : span(classes: 'naki-switch__control', [
              control,
              _buildThumbIcons(),
            ]),
    );

    // Add label
    if (label.isNotNullAndEmpty) {
      final style = labelStyle ?? const TextStyle();
      final cleanedStyle = style.copyWith(margin: EdgeInsets.zero);
      final labelUi = Label(label!, fieldId: _id, style: cleanedStyle);

      if (labelPosition == Position.right) {
        children.add(labelUi);
      } else if (labelPosition == Position.left) {
        children.insert(0, labelUi);
      }
    }

    return StyleScope(
      id: 'naki.switch',
      rules: SelectionStyles.nakiSwitch,
      child: .element(
        tag: 'naki-switch',
        styles: Styles(
          justifyContent: shouldExpand ? .spaceBetween : null,
          raw: {
            ...?style?.props,
            Tokens.current.switchThumbColor.name: ?thumbColor?.value,
          },
        ),
        children: children,
      ),
    );
  }

  /// Builds a decorative layer laid over the input on the same grid as its
  /// thumb, so each icon sits on the thumb and slides with it.
  Component _buildThumbIcons() {
    Component slot(IconData? icon, String state) => span(
      classes: 'naki-switch__icon',
      attributes: {'data-state': state},
      [if (icon != null) Icon(icon, size: 18)],
    );

    return span(
      classes: 'naki-switch__icons',
      attributes: const {'aria-hidden': 'true'},
      [
        span(classes: 'naki-switch__icon-slot', [
          slot(activeIcon, 'active'),
          slot(inactiveIcon, 'inactive'),
        ]),
      ],
    );
  }
}
