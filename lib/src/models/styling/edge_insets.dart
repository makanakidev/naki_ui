part of 'index.dart';

/// Represents spacing attributes (margins or paddings)
/// around a component.
class EdgeInsets {
  /// Spacing on the top side.
  final Dim? top;

  /// Spacing on the right side.
  final Dim? right;

  /// Spacing on the bottom side.
  final Dim? bottom;

  /// Spacing on the left side.
  final Dim? left;

  /// Creates spacing where all four sides have the
  /// same `value`.
  const EdgeInsets.all(Dim value)
    : top = value,
      right = value,
      bottom = value,
      left = value;

  /// Creates spacing with symmetrical vertical and
  /// horizontal offsets.
  const EdgeInsets.symmetric({Dim? vertical, Dim? horizontal})
    : top = vertical,
      bottom = vertical,
      left = horizontal,
      right = horizontal;

  /// Creates spacing with only the specified sides set.
  const EdgeInsets.only({this.top, this.right, this.bottom, this.left});

  /// The default zero spacing.
  static const zero = EdgeInsets.all(Dim.zero);

  /// Converts padding attributes to a CSS style map.
  Map<String, String> get pProps => _props('padding');

  /// Converts margin attributes to a CSS style map.
  Map<String, String> get mProps => _props('margin');

  Map<String, String> _props(String prefix) => {
    if (top != null && top == right && bottom == left && top == bottom) ...{
      prefix: top!.cssText,
    } else if (top != null &&
        right != null &&
        top == bottom &&
        right == left) ...{
      prefix: '${top!.cssText} ${right!.cssText}',
    } else if (top != null &&
        right != null &&
        bottom != null &&
        left != null) ...{
      prefix:
          '${top!.cssText} ${right!.cssText} ${bottom!.cssText} ${left!.cssText}',
    } else ...{
      '$prefix-top': ?top?.cssText,
      '$prefix-right': ?right?.cssText,
      '$prefix-bottom': ?bottom?.cssText,
      '$prefix-left': ?left?.cssText,
    },
  };

  /// Returns the CSS shorthand value of these insets in
  /// top, right, bottom, left order (collapsing to one or
  /// two values when symmetric).
  ///
  /// Unset sides default to `'0'`.
  ///
  /// Example:
  /// ```dart
  /// const EdgeInsets.only(
  ///   top: Dim.px(10),
  ///   right: Dim.px(20),
  ///   bottom: Dim.px(30),
  ///   left: Dim.px(40),
  /// ).value;
  /// // Returns '10px 20px 30px 40px'
  /// ```
  String get value {
    final _top = top?.cssText ?? '0',
        _right = right?.cssText ?? '0',
        _bottom = bottom?.cssText ?? '0',
        _left = left?.cssText ?? '0';

    if (_top == _right && _right == _bottom && _bottom == _left) {
      return _top;
    }

    if (_top == _bottom && _left == _right) {
      return '$_top $_left';
    }

    return '$_top $_right $_bottom $_left';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EdgeInsets &&
          runtimeType == other.runtimeType &&
          top == other.top &&
          right == other.right &&
          bottom == other.bottom &&
          left == other.left;

  @override
  int get hashCode => Object.hash(top, right, bottom, left);
}
