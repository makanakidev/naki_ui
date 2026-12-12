import 'package:jaspr/dom.dart';

import '../../styles/rules.dart';

/// Pure CSS rules for overlay model hosts.
abstract final class OverlayModelStyles {
  /// Runtime rules for the portal that renders imperative overlays.
  static List<StyleRule> get overlayHost => [Rules.nakiContentBoxRules];
}
