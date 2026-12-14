part of 'index.dart';

/// Flex attributes of an item in a flex container.
class FlexData implements NakiStylable {
  /// Flex basis
  final Dim? basis;

  final double? grow;

  final double? shrink;

  final String _keyword;

  const FlexData._({String keyword = ''})
    : _keyword = keyword,
      basis = null,
      grow = null,
      shrink = null;

  const FlexData({
    this.grow,
    this.shrink,
    this.basis,
  }) : _keyword = '',
       assert(
         grow != null || shrink != null || basis != null,
         'Either grow, shrink, or basis must be provided.',
       );

  static FlexData get none => const FlexData._(keyword: 'none');

  static FlexData get auto => const FlexData._(keyword: 'auto');

  factory FlexData.grow(double value) => FlexData(grow: value);

  factory FlexData.shrink(double value) => FlexData(shrink: value);

  factory FlexData.basis(Dim value) => FlexData(basis: value);

  @override
  /// Converts flex attributes to CSS properties.
  Map<String, String> get props => _keyword.isNotEmpty
      ? {'flex': _keyword}
      : {
          'flex-grow': ?grow?.toCleanString,
          'flex-shrink': ?shrink?.toCleanString,
          'flex-basis': ?basis?.cssText,
        };

  @override
  String get cssText => props.cssText;
}
