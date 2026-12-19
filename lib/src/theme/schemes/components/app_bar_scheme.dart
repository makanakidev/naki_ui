part of '../../theme_data.dart';

/// Represents customizable tokens for `AppBar`.
class AppBarScheme {
  /// Appbar background color.
  final Color? backgroundColor;

  /// Appbar height.
  final Dim? height;

  /// Backdrop blur for blurred app bars.
  final Dim? glassBlur;

  /// Creates optional overrides for `AppBar` tokens.
  const AppBarScheme({
    this.backgroundColor,
    this.height,
    this.glassBlur,
  });

  /// Returns a copy of this scheme with the given fields replaced.
  AppBarScheme copyWith({
    Color? backgroundColor,
    Dim? height,
    Dim? glassBlur,
  }) => AppBarScheme(
    backgroundColor: backgroundColor ?? this.backgroundColor,
    height: height ?? this.height,
    glassBlur: glassBlur ?? this.glassBlur,
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AppBarScheme &&
        other.backgroundColor == backgroundColor &&
        other.height == height &&
        other.glassBlur == glassBlur;
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    height,
    glassBlur,
  );
}
