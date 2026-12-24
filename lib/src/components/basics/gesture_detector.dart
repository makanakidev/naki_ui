part of 'index.dart';

/// {@template GestureDetector}
/// A component that detects and handles gestures on its child.
///
/// Example:
/// ```dart
/// GestureDetector(
///   gestures: GestureRecognizer(
///     onClick: (event) => print('Tapped!'),
///   ),
///   child: const NakiText('Click me'),
/// )
/// ```
/// {@endtemplate}
class GestureDetector extends StatelessComponent {
  /// Child component that receives the gestures.
  final Component child;

  /// Set of gestures to recognize.
  final Gestures gestures;

  /// Additional CSS classes applied to the gesture detector.
  final String? classes;

  /// Accessible name for an interactive gesture surface.
  final String? semanticLabel;

  /// ARIA role for the gesture surface. Defaults to `button` when clickable.
  final String? semanticRole;

  /// Additional attributes applied to the gesture surface.
  ///
  /// A `style` attribute is kept, after the surface's own styles.
  final Map<String, String>? attributes;

  /// {@macro GestureDetector}
  const GestureDetector({
    super.key,
    required this.child,
    required this.gestures,
    this.classes,
    this.semanticLabel,
    this.semanticRole,
    this.attributes,
  });

  @override
  Component build(BuildContext context) {
    final isClickable = gestures.onClick != null;
    final events = {...gestures.toMap};

    // enable keyboard clicks for web accessibility
    if (isClickable) {
      final onKeyDown = events.remove('keydown');
      events['keydown'] = (event) {
        onKeyDown?.call(event);
        final key = (event as KeyboardEvent).key;
        if (key == 'Enter' || key == ' ') {
          event.preventDefault();
          gestures.onClick!.call(event);
        }
      };
    }

    // set as an attribute, so a style in attributes adds to it
    final style = [
      if (isClickable) 'cursor: pointer',
      ?attributes?['style'],
    ].join('; ');

    return StyleScope(
      id: 'naki.gestureDetector',
      rules: BasicsStyles.gestureDetector,
      child: span(
        key: key,
        classes: joinClasses([?classes, 'naki-gesture-detector']),
        attributes: {
          if (isClickable) ...{
            'role': semanticRole ?? 'button',
            'tabindex': '0',
          },
          'aria-label': ?semanticLabel,
          ...?attributes,
          if (style.isNotEmpty) 'style': style,
        },
        events: events,
        [child],
      ),
    );
  }
}
