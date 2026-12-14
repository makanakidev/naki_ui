import 'tokens.dart' show Token;

/// A type role: the size, line height, weight and letter spacing that one
/// kind of text uses, such as body text or a button label.
///
/// Each part is its own CSS custom property, named
/// `--naki-type-<name>-size`, `-line`, `-weight` and `-tracking`, so a theme
/// can change one part of a role without restating the others.
class NakiTypeRole {
  /// The role's name, used in its CSS custom properties, e.g. `prose`.
  final String name;

  /// The font size (CSS variable: `--naki-type-<name>-size`).
  final Token size;

  /// The line height (CSS variable: `--naki-type-<name>-line`).
  final Token line;

  /// The font weight (CSS variable: `--naki-type-<name>-weight`).
  final Token weight;

  /// The letter spacing (CSS variable: `--naki-type-<name>-tracking`).
  final Token tracking;

  /// The font family, or `null` to inherit the surrounding text's family
  /// (CSS variable: `--naki-type-<name>-face`).
  final Token? face;

  /// Creates a type role named [name] from its parts.
  const NakiTypeRole({
    required this.name,
    required this.size,
    required this.line,
    required this.weight,
    required this.tracking,
    this.face,
  });

  /// The role's tokens, in emission order.
  List<Token> get tokens => [size, line, weight, tracking, ?face];

  /// The role's CSS custom properties and their values.
  Map<String, String> get variables => {
    for (final token in tokens) token.name: token.value,
  };

  /// CSS declarations that set text in this role, each reading the role's
  /// custom property with its value as the fallback.
  Map<String, String> get styles => {
    'font-size': _var(size),
    'line-height': _var(line),
    'font-weight': _var(weight),
    'letter-spacing': _var(tracking),
    if (face != null) 'font-family': _var(face!),
  };

  static String _var(Token token) => 'var(${token.name}, ${token.value})';
}
