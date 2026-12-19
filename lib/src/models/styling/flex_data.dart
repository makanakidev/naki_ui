part of 'index.dart';

/// Flex attributes of a component inside a flex container.
class FlexData implements NakiStylable {
  /// Initial main size before free space is shared out.
  final Dim? basis;

  /// How much of the container's free space this component
  /// takes, relative to its siblings.
  final double? grow;

  /// How much this component shrinks when the container
  /// is too small, relative to its siblings.
  final double? shrink;

  final String _keyword;

  const FlexData._({String keyword = ''})
    : _keyword = keyword,
      basis = null,
      grow = null,
      shrink = null;

  /// Create new flex attributes; at least one value must be set.
  const FlexData({
    this.grow,
    this.shrink,
    this.basis,
  }) : _keyword = '',
       assert(
         grow != null || shrink != null || basis != null,
         'Either grow, shrink, or basis must be provided.',
       );

  /// Neither grows nor shrinks, keeping its content
  /// size (`flex: none`).
  static FlexData get none => const FlexData._(keyword: 'none');

  /// Grows and shrinks from its content size (`flex: auto`).
  static FlexData get auto => const FlexData._(keyword: 'auto');

  /// Create flex attributes that only set [grow].
  factory FlexData.grow(double value) => FlexData(grow: value);

  /// Create flex attributes that only set [shrink].
  factory FlexData.shrink(double value) => FlexData(shrink: value);

  /// Create flex attributes that only set [basis].
  factory FlexData.basis(Dim value) => FlexData(basis: value);

  @override
  /// Convert flex attributes to CSS styles.
  Map<String, String> get props => _keyword.isNotEmpty
      ? {'flex': _keyword}
      : {
          'flex-grow': ?grow?.toCleanString,
          'flex-shrink': ?shrink?.toCleanString,
          'flex-basis': ?basis?.cssText,
        };

  @override
  String get cssText => props.cssText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FlexData &&
          runtimeType == other.runtimeType &&
          _keyword == other._keyword &&
          grow == other.grow &&
          shrink == other.shrink &&
          basis == other.basis;

  @override
  int get hashCode => Object.hash(_keyword, grow, shrink, basis);
}
