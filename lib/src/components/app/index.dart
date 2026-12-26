import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import '../../framework/inherited/index.dart'
    show AppScope, isNakiClientComponent, nakiAppAttribute;
import '../../framework/navigator/index.dart';
import '../../models/naki/index.dart';
import '../../models/styles/index.dart';
import '../../models/styling/index.dart';
import '../../styles/rules.dart';
import '../../styles/text_style.dart';
import '../../theme/theme.dart';
import '../../theme/tokens.dart';
import '../../utilities/enums/index.dart';
import '../../utilities/extensions/index.dart';
import '../../utilities/helpers/index.dart';

import '../basics/index.dart';
import '../layout/index.dart';
import '../scaffold/index.dart';
import '../styling/index.dart';

part 'naki_app.dart';
part 'page_not_found.dart';

const String _defaultViewport =
    'width=device-width, initial-scale=1.0, viewport-fit=cover';
const String _defaultCharset = 'utf-8';
const String _defaultLocale = 'en';
const String _defaultBasePath = '/';

const String _cbScript =
    'packages/naki_ui/src/utilities/scripts/code_block/init.min.js';

const String _sliderScript =
    'packages/naki_ui/src/utilities/scripts/slider.min.js';

const String _pageWheelScript =
    'packages/naki_ui/src/utilities/scripts/page_wheel.min.js';

/// A builder that builds a component given a child.
/// The child should typically be part of the returned
/// component tree.
typedef NakiPageBuilder<T extends Component> =
    T Function(BuildContext context, T? child);
