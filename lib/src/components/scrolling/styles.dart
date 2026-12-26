import 'package:jaspr/dom.dart';

import '../../styles/rules.dart';

/// Pure CSS rules for scrolling components.
abstract final class ScrollingStyles {
  /// Runtime rules for mounted single child scroll view components.
  static List<StyleRule> get singleChildScrollView => [
    Rules.nakiSingleChildScrollViewRules,
  ];

  /// Runtime rules for mounted list view components.
  static List<StyleRule> get listView => [Rules.nakiListViewRules];

  /// Runtime rules for mounted table components.
  static List<StyleRule> get table => Rules.nakiTableRules;

  /// Runtime rules for mounted page view components.
  static List<StyleRule> get pageView => [
    Rules.nakiPageViewRules,
    Rules.nakiGlobalPageViewRules,
  ];

  /// Runtime rules for mounted grid view components.
  static List<StyleRule> get gridView => [Rules.nakiGridViewRules];

  /// Runtime rules for mounted carousel view components.
  static List<StyleRule> get carouselView => [Rules.nakiCarouselRules];

  /// Runtime rules for mounted staggered view components.
  static List<StyleRule> get staggeredView => [Rules.nakiStaggeredRules];
}
