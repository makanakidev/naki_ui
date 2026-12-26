part of 'index.dart';

/// {@template Checkbox}
/// A component that displays a standard checkbox with
/// an optional text label placed on either the left
/// or right side.
///
/// ### Example
/// ```dart
/// Checkbox(
///   label: 'Accept Terms & Conditions',
///   isChecked: true,
///   labelPosition: Position.right,
///   onChange: (checked) {
///     print('Checkbox is now: $checked');
///   },
/// )
/// ```
/// {@endtemplate}
class Checkbox extends StatelessComponent {
  /// The label text displayed beside the checkbox.
  final String? label;

  /// Unique identifier of the checkbox.
  final String? id;

  /// Name used when this checkbox participates
  /// in a native form.
  final String? name;

  /// Value submitted when this checkbox is checked.
  final String? value;

  /// Style applied to [label].
  final TextStyle? labelStyle;

  /// Position of the [label] relative to the checkbox
  /// (defaults to [Position.left]).
  final Position labelPosition;

  /// Checkbox color when checked.
  final Color? color;

  /// When `true`, the checkbox will use a fully rounded
  /// shape instead of the default square shape.
  @Deprecated('This will be removed in v2.0.0. Use shape instead.')
  final bool rounded;

  /// The shape of the checkbox.
  final CheckboxShape shape;

  /// Custom height and width of the checkbox (in pixels).
  final double? size;

  /// Whether the checkbox is currently checked.
  final bool isChecked;

  /// Callback invoked when the user toggles the checkbox.
  final ValueChanged<bool> onChange;

  /// Whether the checkbox is disabled (non-interactive).
  final bool disabled;

  /// Additional CSS classes applied to the checkbox.
  final String? classes;

  /// Accessible name announced by screen readers.
  /// Wins over [label] for the accessible name.
  final String? semanticLabel;

  /// Force this component to occupy the entire
  /// horizontal space. Both [label] and the
  /// checkbox will be evenly spaced.
  final bool expand;

  /// Theme token overrides for this Checkbox.
  /// A property of this Checkbox that sets
  /// the same value takes precedence.
  final CheckboxStyle? style;

  /// {@macro Checkbox}
  Checkbox({
    super.key,
    this.style,
    required this.onChange,
    this.labelPosition = Position.left,
    @Deprecated('This will be removed in v2.0.0. Use shape instead.')
    this.rounded = false,
    this.disabled = false,
    this.isChecked = false,
    this.expand = false,
    this.shape = CheckboxShape.square,
    this.id,
    this.name,
    this.value,
    this.classes,
    this.semanticLabel,
    this.label,
    this.size,
    this.color,
    this.labelStyle,
  }) : assert(
         labelPosition == Position.left || labelPosition == Position.right,
         'Unsupported label position: $labelPosition',
       );

  @override
  Component build(BuildContext context) {
    final String _id = nakiDomId(context, 'checkbox', id: id);
    final bool shouldExpand = label.isNotNullAndEmpty && expand;
    final bool showRounded = rounded || shape == CheckboxShape.round;

    const String baseClass = 'naki-checkbox';
    final String effectiveClasses = joinClasses([?classes, baseClass]);

    final List<Component> children = [];

    // Input
    children.add(
      input<bool>(
        key: key,
        id: _id,
        name: name,
        value: value,
        type: InputType.checkbox,
        attributes: {
          'shape': showRounded ? 'round' : 'square',
          'aria-label': ?(semanticLabel ?? label),
        },
        classes: effectiveClasses,
        styles: Styles(
          raw: {
            ...?style?.props,
            Tokens.current.checkboxColor.name: ?color?.value,
            Tokens.current.checkboxSize.name: ?size?.toPx,
          },
        ),
        checked: isChecked,
        disabled: disabled,
        onChange: disabled ? null : onChange,
      ),
    );

    // Label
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
      id: 'naki.checkbox',
      rules: SelectionStyles.checkbox,
      child: .element(
        tag: 'naki-checkbox',
        styles: shouldExpand
            ? const Styles(justifyContent: JustifyContent.spaceBetween)
            : null,
        children: children,
      ),
    );
  }
}
