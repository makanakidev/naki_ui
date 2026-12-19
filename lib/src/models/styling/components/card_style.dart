part of '../index.dart';

/// Overrides [Card]'s theme tokens for one Card and
/// its descendants.
///
/// Each value replaces the matching `ComponentScheme` token,
/// set as an inline CSS variable. A [Card] property that
/// sets the same value takes precedence.
class CardStyle implements NakiStylable {
  /// Card background color.
  final Color? backgroundColor;

  /// Border color of an outlined card.
  final Color? borderColor;

  /// Card border radius.
  final BorderRadiusData? borderRadius;

  /// Shadow of an elevated card.
  final Shadow? shadow;

  /// Shadow shown while the card is hovered.
  final Shadow? hoverShadow;

  /// Backdrop blur for glass cards.
  final Dim? glassBlur;

  /// Creates a [CardStyle].
  const CardStyle({
    this.backgroundColor,
    this.borderColor,
    this.borderRadius,
    this.shadow,
    this.hoverShadow,
    this.glassBlur,
  });

  /// Creates a copy of this [CardStyle] with the
  /// given fields replaced.
  CardStyle copyWith({
    Color? backgroundColor,
    Color? borderColor,
    BorderRadiusData? borderRadius,
    Shadow? shadow,
    Shadow? hoverShadow,
    Dim? glassBlur,
  }) => CardStyle(
    backgroundColor: backgroundColor ?? this.backgroundColor,
    borderColor: borderColor ?? this.borderColor,
    borderRadius: borderRadius ?? this.borderRadius,
    shadow: shadow ?? this.shadow,
    hoverShadow: hoverShadow ?? this.hoverShadow,
    glassBlur: glassBlur ?? this.glassBlur,
  );

  /// The CSS variables this style overrides.
  @override
  Map<String, String> get props => {
    Tokens.current.cardBgColor.name: ?backgroundColor?.value,
    Tokens.current.cardBorderColor.name: ?borderColor?.value,
    Tokens.current.cardBorderRadius.name: ?borderRadius?.value,
    Tokens.current.cardShadow.name: ?shadow?.value,
    Tokens.cardHoverShadowVariable: ?hoverShadow?.value,
    Tokens.current.cardGlassBlur.name: ?glassBlur?.cssText,
  };

  @override
  String get cssText => props.cssText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CardStyle &&
          other.backgroundColor == backgroundColor &&
          other.borderColor == borderColor &&
          other.borderRadius == borderRadius &&
          other.shadow == shadow &&
          other.hoverShadow == hoverShadow &&
          other.glassBlur == glassBlur;

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    borderColor,
    borderRadius,
    shadow,
    hoverShadow,
    glassBlur,
  );
}
