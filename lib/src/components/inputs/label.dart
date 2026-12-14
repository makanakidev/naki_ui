part of 'index.dart';

/// {@template Label}
/// A component that serves as a label for form fields.
///
/// It has a default bottom margin of 12px. To override or remove
/// the bottom margin, modify [TextStyle.margin] property in [style].
/// {@endtemplate}
class Label extends StatelessComponent {
  /// The displayed text.
  final String text;

  /// Unique identifier of the field that the label represents.
  final String? fieldId;

  /// Custom styles applied to the label.
  final TextStyle? style;

  /// Tooltip text displayed next to [text].
  final String? tooltip;

  /// {@macro Label}
  const Label(this.text, {super.key, this.fieldId, this.style, this.tooltip});

  @override
  Component build(BuildContext context) {
    Component child = .text(text);
    final tag = fieldId.isNotNullAndEmpty && tooltip.isNullOrEmpty
        ? 'label'
        : 'span';

    if (tooltip.isNotNullAndEmpty) {
      child = Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 5,
        children: [
          child,
          Tooltip(
            child: Icon(
              MaterialIcons.icon_info,
              size: 20,
              color: context.subtitleColor,
            ),
            position: TooltipPosition.bottom,
            text: tooltip,
          ),
        ],
      );
    }

    return StyleScope(
      id: 'naki.label',
      rules: InputsStyles.label,
      child: .element(
        key: key,
        tag: tag,
        classes: 'naki-label',
        styles: Styles(raw: style?.props),
        attributes: {'for': ?fieldId},
        children: [child],
      ),
    );
  }
}
