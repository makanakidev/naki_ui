part of 'index.dart';

/// {@template ClipRect}
/// A component that clips its child to a rectangular border bounds.
///
/// It adds no component around [child]: `overflow` and `border-radius`
/// go onto [child]'s styles, and `border-radius` set by [child]
/// itself takes precedence.
///
/// ### Example
/// ```dart
/// ClipRect(
///   borderRadius: BorderRadiusData.all(Dim.px(8)),
///   child: NakiText('Clipped text'),
/// )
/// ```
/// {@endtemplate}
class ClipRect extends StatelessComponent {
  /// The component to clip.
  final Component child;

  /// Radius data for curved clipping edges.
  final BorderRadiusData borderRadius;

  /// Optional CSS classes added to the clip rect component.
  final String? classes;

  /// {@macro ClipRect}
  const ClipRect({
    super.key,
    required this.child,
    this.borderRadius = BorderRadiusData.none,
    this.classes,
  });

  @override
  Component build(BuildContext context) {
    return StyleScope(
      id: 'naki.clipRect',
      rules: PaintingStyles.clipRect,
      child: NakiWrapElement(
        key: key,
        classes: joinClasses([?classes, 'naki-cliprect']),
        styles: Styles(
          raw: {
            '--naki-cr-overflow': 'clip',
            '--naki-cr-radius': borderRadius.value,
          },
        ),
        child: child,
      ),
    );
  }
}
