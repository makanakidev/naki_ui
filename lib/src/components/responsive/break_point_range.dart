part of 'index.dart';

/// One set of bounds, in pixels, for [BreakPointWrapper.any].
///
/// Every bound that is set must hold, so
/// `BreakPointRange(minWidth: 600, maxWidth: 899)`
/// holds from 600px to 899px wide.
class BreakPointRange {
  /// Minimum width (in px).
  final double? minWidth;

  /// Maximum width (in px).
  final double? maxWidth;

  /// Minimum height (in px).
  final double? minHeight;

  /// Maximum height (in px).
  final double? maxHeight;

  /// Creates a set of bounds. Set at least one of them.
  const BreakPointRange({
    this.minWidth,
    this.maxWidth,
    this.minHeight,
    this.maxHeight,
  }) : assert(
         minWidth != null ||
             maxWidth != null ||
             minHeight != null ||
             maxHeight != null,
         'Either provide a minWidth, maxWidth, minHeight or maxHeight',
       ),
       assert(
         minWidth == null || maxWidth == null || minWidth < maxWidth,
         'minWidth must be less than maxWidth',
       ),
       assert(
         minHeight == null || maxHeight == null || minHeight < maxHeight,
         'minHeight must be less than maxHeight',
       );

  /// Whether the bounds are set and can hold.
  bool get _isValid =>
      (minWidth != null ||
          maxWidth != null ||
          minHeight != null ||
          maxHeight != null) &&
      (minWidth == null || maxWidth == null || minWidth! < maxWidth!) &&
      (minHeight == null || maxHeight == null || minHeight! < maxHeight!);

  /// Whether a bound is on the height.
  bool get _measuresHeight => minHeight != null || maxHeight != null;

  /// Names the bounds in a breakpoint's class.
  String get _id => [
    if (minWidth case final value?) 'mn${value.roundDown}',
    if (maxWidth case final value?) 'mx${value.roundDown}',
    if (minHeight case final value?) 'hmn${value.roundDown}',
    if (maxHeight case final value?) 'hmx${value.roundDown}',
  ].join();
}
