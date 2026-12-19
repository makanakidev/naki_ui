part of '../../theme_data.dart';

/// Represents customizable tokens for `Banner`.
class BannerScheme {
  /// Banner background color.
  final Color? backgroundColor;

  /// Banner foreground color.
  final Color? foregroundColor;

  /// Banner border radius.
  final BorderRadiusData? borderRadius;

  /// Banner border color.
  final Color? borderColor;

  /// Banner padding.
  final EdgeInsets? padding;

  /// Creates optional overrides for `Banner` tokens.
  const BannerScheme({
    this.backgroundColor,
    this.foregroundColor,
    this.borderRadius,
    this.borderColor,
    this.padding,
  });

  /// Returns a copy of this scheme with the given fields replaced.
  BannerScheme copyWith({
    Color? backgroundColor,
    Color? foregroundColor,
    BorderRadiusData? borderRadius,
    Color? borderColor,
    EdgeInsets? padding,
  }) => BannerScheme(
    backgroundColor: backgroundColor ?? this.backgroundColor,
    foregroundColor: foregroundColor ?? this.foregroundColor,
    borderRadius: borderRadius ?? this.borderRadius,
    borderColor: borderColor ?? this.borderColor,
    padding: padding ?? this.padding,
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BannerScheme &&
        other.backgroundColor == backgroundColor &&
        other.foregroundColor == foregroundColor &&
        other.borderRadius == borderRadius &&
        other.borderColor == borderColor &&
        other.padding == padding;
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    foregroundColor,
    borderRadius,
    borderColor,
    padding,
  );
}
