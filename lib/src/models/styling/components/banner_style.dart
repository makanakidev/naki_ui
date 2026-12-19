part of '../index.dart';

/// Overrides [Banner]'s theme tokens for one Banner
/// and its descendants.
///
/// Each value replaces the matching `ComponentScheme` token,
/// set as an inline CSS variable. A [Banner] property that
/// sets the same value takes precedence.
class BannerStyle implements NakiStylable {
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

  /// Creates a [BannerStyle].
  const BannerStyle({
    this.backgroundColor,
    this.foregroundColor,
    this.borderRadius,
    this.borderColor,
    this.padding,
  });

  /// Creates a copy of this [BannerStyle] with the
  /// given fields replaced.
  BannerStyle copyWith({
    Color? backgroundColor,
    Color? foregroundColor,
    BorderRadiusData? borderRadius,
    Color? borderColor,
    EdgeInsets? padding,
  }) => BannerStyle(
    backgroundColor: backgroundColor ?? this.backgroundColor,
    foregroundColor: foregroundColor ?? this.foregroundColor,
    borderRadius: borderRadius ?? this.borderRadius,
    borderColor: borderColor ?? this.borderColor,
    padding: padding ?? this.padding,
  );

  /// The CSS variables this style overrides.
  @override
  Map<String, String> get props => {
    Tokens.current.bannerBgColor.name: ?backgroundColor?.value,
    Tokens.current.bannerForegroundColor.name: ?foregroundColor?.value,
    Tokens.current.bannerBorderRadius.name: ?borderRadius?.value,
    Tokens.current.bannerBorderColor.name: ?borderColor?.value,
    Tokens.current.bannerPadding.name: ?padding?.value,
  };

  @override
  String get cssText => props.cssText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BannerStyle &&
          other.backgroundColor == backgroundColor &&
          other.foregroundColor == foregroundColor &&
          other.borderRadius == borderRadius &&
          other.borderColor == borderColor &&
          other.padding == padding;

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    foregroundColor,
    borderRadius,
    borderColor,
    padding,
  );
}
