part of 'index.dart';

/// {@template ClipOval}
/// A component that clips its child using an oval/circular shape.
///
/// It adds no component around [child]: `overflow` and `border-radius`
/// go onto [child]'s styles, and a `border-radius` set by [child]
/// itself takes precedence.
///
/// ### Example
/// ```dart
/// ClipOval(
///   child: NakiText('Clipped text'),
/// )
/// ```
/// {@endtemplate}
class ClipOval extends StatelessComponent {
  /// The component to clip.
  final Component child;

  /// Optional CSS classes applied to the clip container.
  final String? classes;

  /// {@macro ClipOval}
  const ClipOval({super.key, required this.child, this.classes});

  @override
  Component build(BuildContext context) {
    return StyleScope(
      id: 'naki.clipOval',
      rules: PaintingStyles.clipOval,
      child: NakiWrapElement(
        key: key,
        classes: joinClasses([?classes, 'naki-clipoval']),
        styles: const Styles(
          raw: {
            '--naki-co-overflow': 'clip',
            '--naki-co-radius': '999px',
          },
        ),
        child: child,
      ),
    );
  }
}
