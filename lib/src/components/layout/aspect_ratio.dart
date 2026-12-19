part of 'index.dart';

/// {@template AspectRatio}
/// A component that attempts to size its child to a specific
/// aspect ratio.
///
/// ### Example
/// ```dart
/// AspectRatio(
///   ratio: Ratio.stories,
///   child: Image(
///     'https://images.pexels.com/photos/2280571/pexels-photo-2280571.jpeg',
///     fit: ObjectFit.fill,
///   ),
/// )
/// ```
/// {@endtemplate}
class AspectRatio extends StatelessComponent {
  /// Component to apply aspect ratio to.
  final Component child;

  @Deprecated('This will be removed in v2.0.0. Use ratio instead.')
  final AspectRatioType? aspectRatio;

  /// Aspect ratio applied to [child].
  final Ratio ratio;

  /// Additional CSS classes applied to aspect ratio component.
  final String? classes;

  /// {@macro AspectRatio}
  const AspectRatio({
    super.key,
    required this.child,
    @Deprecated('This will be removed in v2.0.0. Use ratio instead.')
    this.aspectRatio,
    this.ratio = Ratio.ratio1_1,
    this.classes,
  });

  @override
  Component build(BuildContext context) {
    return StyleScope(
      id: 'naki.aspectRatio',
      rules: LayoutStyles.aspectRatio,
      child: .element(
        key: key,
        tag: 'naki-aspectratio',
        classes: classes,
        styles: Styles(raw: {'aspect-ratio': (aspectRatio ?? ratio).css}),
        children: [child],
      ),
    );
  }
}
