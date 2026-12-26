part of 'index.dart';

/// {@template RotatedBox}
/// A component that rotates its child by integral numbers
/// of quarter turns.
///
/// It adds no component around [child]: the rotation goes
/// onto [child]'s styles, and a `transform` set by [child]
/// itself takes precedence.
///
/// ### Example
/// ```dart
/// RotatedBox(
///   quarterTurns: 1,
///   child: NakiText('I am rotated'),
/// )
/// ```
/// {@endtemplate}
class RotatedBox extends StatelessComponent {
  /// The component to display inside the rotated box.
  final Component child;

  /// Number of quarter turns (90 degree increments) to rotate.
  final int quarterTurns;

  /// Optional CSS classes applied to the rotated box component.
  final String? classes;

  /// {@macro RotatedBox}
  const RotatedBox({
    super.key,
    required this.quarterTurns,
    required this.child,
    this.classes,
  });

  @override
  Component build(BuildContext context) {
    final degrees = (quarterTurns % 4) * 90;
    return StyleScope(
      id: 'naki.rotatedBox',
      rules: PaintingStyles.rotatedBox,
      child: NakiWrapElement(
        key: key,
        classes: joinClasses([?classes, 'naki-rotatedbox']),
        styles: Styles(raw: {'--naki-rb-transform': 'rotate(${degrees}deg)'}),
        child: child,
      ),
    );
  }
}
