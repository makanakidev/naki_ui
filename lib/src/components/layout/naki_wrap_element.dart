part of 'index.dart';

/// {@template NakiWrapElement}
/// Adds classes, styles, attributes, and events to [child]'s element without
/// rendering an element of its own, like Jaspr's `Component.wrapElement`, but
/// keeps the props of an enclosing wrapper.
///
/// Jaspr gives a child element only the nearest wrapper, so with
/// `Component.wrapElement` an inner wrapper drops every wrapper above it.
/// Each [NakiWrapElement] merges the wrapper directly above it into its own
/// props, so a chain of them reaches the child in full. Naki UI's painting
/// wrappers (`Opacity`, `Transform`, `ClipRect`, ...) and `Padding` and
/// `Margin` are built on it.
///
/// Use it instead of `Component.wrapElement` when your wrapper should nest
/// with others without losing props.
///
/// When wrappers set the same prop:
/// - `classes` from every wrapper are kept.
/// - Listeners for the same event all run, outermost first.
/// - For the same style, attribute, or `id`, the inner wrapper's value wins.
///
/// Limits:
/// - The child's own props still win over every wrapper, as in Jaspr. A
///   listener the child's element sets for the same event replaces the
///   wrappers' listeners for it.
/// - A plain `Component.wrapElement` in the chain breaks it: it does not
///   merge the wrappers above it, so they are lost below it.
/// - [child] must render one element. A bare text node receives nothing,
///   and every element a fragment renders receives the props.
///
/// It looks up the enclosing wrapper from its own position in the tree and
/// rebuilds when that wrapper changes, so a wrapper placed inside a `td`
/// stops at that `td`.
///
/// See the
/// [**full guide**](https://docs.page/makanakidev/naki_ui/components/layout#nakiwrapelement),
/// with a comparison against `Component.wrapElement`.
///
/// ### Example
/// ```dart
/// NakiWrapElement(
///   classes: 'highlight',
///   child: Opacity(
///     opacity: 0.5,
///     child: Transform.rotate(
///       -30,
///       child: Padding(
///         padding: EdgeInsets.all(Dim.px(8)),
///         child: NakiText('All apply'),
///       ),
///     ),
///   ),
/// )
/// ```
///
/// Renders one element carrying every wrapper's props:
/// ```html
/// <naki-text
///   class="highlight naki-opacity naki-transform naki-text"
///   style="--naki-opacity: 0.5; --naki-transform: rotate(-30deg); padding: 8px"
/// >
///   All apply
/// </naki-text>
/// ```
/// {@endtemplate}
class NakiWrapElement extends StatelessComponent {
  /// {@macro NakiWrapElement}
  const NakiWrapElement({
    super.key,
    this.id,
    this.classes,
    this.styles,
    this.attributes,
    this.events,
    required this.child,
  });

  /// Id applied to [child].
  final String? id;

  /// Classes added to [child]'s classes.
  final String? classes;

  /// Styles merged into [child]'s styles.
  final Styles? styles;

  /// Attributes merged into [child]'s attributes.
  final Map<String, String>? attributes;

  /// Event listeners added to [child]'s events.
  final Map<String, EventCallback>? events;

  /// The component whose element receives the props.
  final Component child;

  @override
  Component build(BuildContext context) {
    DomComponent? outer;

    context.visitAncestorElements((ancestor) {
      final component = ancestor.component;
      if (component is! DomComponent) return true;

      // a wrapper renders no tag; a real element consumes the wrappers above it
      if (component.tag.isEmpty && ancestor is InheritedElement) {
        outer = context.dependOnInheritedElement(ancestor) as DomComponent;
      }

      return false;
    });

    final o = outer;
    if (o == null) {
      return .wrapElement(
        id: id,
        classes: classes,
        styles: styles,
        attributes: attributes,
        events: events,
        child: child,
      );
    }

    final mergedEvents = <String, EventCallback>{...?o.events};
    events?.forEach((name, callback) {
      final previous = mergedEvents[name];
      mergedEvents[name] = previous == null
          ? callback
          : (event) {
              previous(event);
              callback(event);
            };
    });

    final mergedStyles = {...?o.styles?.properties, ...?styles?.properties};
    final mergedAttributes = {...?o.attributes, ...?attributes};

    return .wrapElement(
      id: id ?? o.id,
      classes: joinClasses([?classes, ?o.classes]),
      styles: mergedStyles.isEmpty ? null : Styles(raw: mergedStyles),
      attributes: mergedAttributes.isEmpty ? null : mergedAttributes,
      events: mergedEvents.isEmpty ? null : mergedEvents,
      child: child,
    );
  }
}
