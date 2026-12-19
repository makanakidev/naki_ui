part of 'index.dart';

/// {@template Image}
/// A component that displays an image.
///
/// ### Example
/// ```dart
/// Image(
///   'https://example.com/image.png',
///   alt: 'Image',
///   size: SizeConstraints(
///     width: Dim.px(100),
///     height: Dim.px(100),
///   ),
///   cache: true,
///   lazyLoad: true,
///   fit: ObjectFit.cover,
/// )
/// ```
///
/// ### Theme-aware source
/// ```dart
/// Image(
///   'assets/screenshot-light.png',
///   darkSrc: 'assets/screenshot-dark.png',
///   alt: 'The app home screen',
/// )
/// ```
/// {@endtemplate}
class Image extends StatelessComponent with NakiStatelessMixin {
  /// Image source can be a remote url, base64 encoded string
  /// or an asset path.
  final String src;

  /// Image source shown instead of [src] while the dark theme is active.
  ///
  /// Both sources render, each as an `<img>`, and CSS hides the one that
  /// does not match the theme. The choice is made before hydration, so the
  /// server-rendered page shows the right image with no swap, and it follows
  /// theme changes without a rebuild. Both images load lazily, so the hidden
  /// one is not downloaded.
  final String? darkSrc;

  /// Semantic description of the image for accessibility.
  ///
  /// When omitted, the image is rendered with an empty `alt`
  /// attribute and is treated as decorative by assistive
  /// technologies.
  final String? alt;

  /// Image size.
  final SizeConstraints? size;

  /// When `true` and [src] is a remote URL, the image will be
  /// cached. Future rendering will use the cached source
  /// provided that cache is enabled.
  final bool cache;

  /// How to inscribe the image into the space allocated.
  final ImageFit? fit;

  /// Defines the alignment of the image within its container.
  ///
  /// When provided, it controls how the image is positioned when its
  /// dimensions do not match the container's dimensions
  /// (and `object-fit` is set to a value other than `fill`).
  ///
  /// Defaults to `ImagePosition.center`, ensuring the image is
  /// centered within its container.
  final ImagePosition position;

  /// Additional CSS classes applied to the image.
  final String? classes;

  /// Radius of the image corners.
  final BorderRadiusData? radius;

  /// Background color applied to the image container.
  final Color? backgroundColor;

  /// Background gradient applied to the image container.
  ///
  /// ### Example
  /// ```dart
  /// Image(
  ///   'https://example.com/avatar.png',
  ///   gradient: Gradient()..applyLinear(colors: [Colors.purple, Colors.blue]),
  /// )
  /// ```
  final Gradient? gradient;

  /// When `true`, image loading will be deferred until
  /// it is scrolled into view.
  final bool lazyLoad;

  /// Padding applied to the image container when
  /// [backgroundColor] or [gradient] is set.
  final EdgeInsets? padding;

  /// Additional attributes applied to the image.
  final Map<String, String>? attributes;

  /// {@macro Image}
  const Image(
    this.src, {
    super.key,
    this.darkSrc,
    this.lazyLoad = false,
    this.cache = false,
    this.position = ImagePosition.center,
    this.fit,
    this.size,
    this.alt,
    this.backgroundColor,
    this.gradient,
    this.radius,
    this.padding,
    this.classes,
    this.attributes,
  });

  @override
  FutureOr<VoidCallback?> afterRender(BuildContext context) {
    if (cache) {
      cacheImage(src, PlatformData.current.baseUrl);
      if (darkSrc case final dark?) {
        cacheImage(dark, PlatformData.current.baseUrl);
      }
    }
    return null;
  }

  @override
  Component build(BuildContext context) {
    final shouldWrap =
        backgroundColor != null || gradient != null || padding != null;

    Component image(String source, {String? shadeClass, Key? imageKey}) {
      final cachedSource = NakiStorage.get<String>(
        nakiStableKey('image', source),
      );

      return img(
        key: imageKey,
        src: cachedSource ?? source,
        alt: alt,
        classes: joinClasses([?classes, 'naki-image', ?shadeClass]),
        loading: lazyLoad || shadeClass != null
            ? MediaLoading.lazy
            : MediaLoading.eager,
        attributes: attributes,
        styles: Styles(
          raw: {
            'object-fit': ?fit?.css,
            'object-position': position.css,
            ...?size?.props,
            if (!shouldWrap) ...?radius?.props,
          },
        ),
      );
    }

    final Component content = switch (darkSrc) {
      final dark? => NakiFragment(key: shouldWrap ? null : key, [
        image(src, shadeClass: 'naki-image-light'),
        image(dark, shadeClass: 'naki-image-dark'),
      ]),
      null => image(src, imageKey: shouldWrap ? null : key),
    };

    return StyleScope(
      id: 'naki.image',
      rules: BasicsStyles.image,
      child: shouldWrap
          ? Container(
              key: key,
              child: content,
              decoration: BoxDecoration(
                borderRadius: radius,
                color: backgroundColor,
                gradient: gradient,
                padding: padding,
                alignment: Alignment.center,
              ),
            )
          : content,
    );
  }
}
