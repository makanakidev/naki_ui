part of 'index.dart';

/// {@template ColoredBox}
/// A component that paints a background color or gradient
/// behind its child.
///
/// It adds no component around [child]: the color or gradient
/// goes onto [child]'s styles, and a background set by
/// [child] itself takes precedence.
///
/// ### Example: Box with solid red background
/// ```dart
/// ColoredBox(
///   color: Colors.red,
///   child: NakiText('I am red'),
/// )
/// ```
///
/// ### Example: Box with linear gradient background
/// ```dart
/// ColoredBox(
///   gradient: Gradient()..applyLinear(colors: [Colors.red, Colors.blue]),
///   child: NakiText('I am red'),
/// )
/// ```
/// {@endtemplate}
class ColoredBox extends StatelessComponent {
  /// The component to display inside the colored box.
  final Component child;

  /// Background color of the box.
  final Color? color;

  /// Background gradient of the box.
  final Gradient? gradient;

  /// Optional CSS classes applied to the colored box component.
  final String? classes;

  /// {@macro ColoredBox}
  const ColoredBox({
    super.key,
    required this.child,
    this.gradient,
    this.color,
    this.classes,
  }) : assert(
         color != null || gradient != null,
         'ColoredBox must have a color or gradient',
       );

  @override
  Component build(BuildContext context) {
    return StyleScope(
      id: 'naki.coloredBox',
      rules: PaintingStyles.coloredBox,
      child: NakiWrapElement(
        key: key,
        classes: joinClasses([?classes, 'naki-coloredbox']),
        styles: Styles(
          raw: {
            '--naki-cb-color': ?color?.value,
            '--naki-cb-gradient': ?gradient?.cssText,
          },
        ),
        child: child,
      ),
    );
  }
}
