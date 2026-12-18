part of '../theme_data.dart';

/// Represents customizable global border color and width variables.
class BorderScheme {
  /// Default border color.
  final Color? borderColor;

  /// Default border width.
  final Dim? borderWidth;

  /// Has no effect: hover is opt-in.
  @Deprecated(
    'Hover borders are 1px. Will be removed in 2.0.',
  )
  final Dim? fieldHoverBorderWidth;

  /// Focus border width.
  final Dim? focusBorderWidth;

  /// Error border width.
  final Dim? errorBorderWidth;

  const BorderScheme({
    this.borderColor,
    this.borderWidth,
    @Deprecated(
      'Hover borders are 1px. Will be removed in 2.0.',
    )
    this.fieldHoverBorderWidth,
    this.focusBorderWidth,
    this.errorBorderWidth,
  });

  BorderScheme copyWith({
    Color? borderColor,
    Dim? borderWidth,
    @Deprecated(
      'Hover borders are 1px. Will be removed in 2.0.',
    )
    Dim? fieldHoverBorderWidth,
    Dim? focusBorderWidth,
    Dim? errorBorderWidth,
  }) {
    return BorderScheme(
      borderColor: borderColor ?? this.borderColor,
      borderWidth: borderWidth ?? this.borderWidth,
      // ignore: deprecated_member_use_from_same_package
      fieldHoverBorderWidth:
          // ignore: deprecated_member_use_from_same_package
          fieldHoverBorderWidth ?? this.fieldHoverBorderWidth,
      focusBorderWidth: focusBorderWidth ?? this.focusBorderWidth,
      errorBorderWidth: errorBorderWidth ?? this.errorBorderWidth,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BorderScheme &&
        other.borderColor == borderColor &&
        other.borderWidth == borderWidth &&
        // ignore: deprecated_member_use_from_same_package
        other.fieldHoverBorderWidth == fieldHoverBorderWidth &&
        other.focusBorderWidth == focusBorderWidth &&
        other.errorBorderWidth == errorBorderWidth;
  }

  @override
  int get hashCode => Object.hash(
    borderColor,
    borderWidth,
    // ignore: deprecated_member_use_from_same_package
    fieldHoverBorderWidth,
    focusBorderWidth,
    errorBorderWidth,
  );
}
