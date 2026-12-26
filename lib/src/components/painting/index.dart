import 'dart:async';
import 'dart:math' as math;

import 'package:jaspr/dom.dart' hide Filter, Visibility;
import 'package:jaspr/jaspr.dart' hide Element;
import 'package:universal_web/js_interop.dart';
import 'package:universal_web/web.dart'
    show
        AddEventListenerOptions,
        DOMRect,
        Element,
        Event,
        EventListenerOptions,
        HTMLElement,
        document,
        window;

import '../../framework/framework/index.dart' show NakiStatefulMixin;
import '../../framework/lifecycle.dart' show BrowserLifecycleListeners;

import '../../models/naki/index.dart';
import '../../models/styling/index.dart';
import '../../utilities/enums/index.dart';
import '../../utilities/extensions/index.dart';

import '../../utilities/helpers/index.dart';
import '../layout/index.dart' show NakiWrapElement, SizedBox;
import '../style_scope.dart';

import 'styles.dart';

part 'backdrop_filter.dart';
part 'clip_oval.dart';
part 'clip_rect.dart';
part 'colored_box.dart';
part 'decorated_box.dart';
part 'opacity.dart';
part 'reveal.dart';
part 'rotated_box.dart';
part 'transform.dart';
part 'visibility.dart';
