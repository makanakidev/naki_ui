@TestOn('browser')
library;

import 'dart:async';
import 'dart:js_interop';

import 'package:jaspr/dom.dart' show InputType, Styles, div;
import 'package:jaspr/jaspr.dart';
// ClientTester resets the body, but head adapters outlive its test bindings.
// ignore: implementation_imports
import 'package:jaspr/src/components/document/document_client.dart'
    show AttachAdapter, AttachTarget;
import 'package:jaspr_test/client_test.dart';
import 'package:naki_ui/framework.dart' show NakiPageRoute, Navigator;
import 'package:naki_ui/naki_ui.dart';
import 'package:universal_web/web.dart' as web;

const _probeSelector = '#first-paint-probe';

const _fallbackStyleIds = [
  'naki.button-style',
  'naki.icon-style',
  'naki.row-style',
  'naki.column-style',
  'naki.spinner-style',
  'naki.text-style',
  'naki.card-style',
  'naki.opacity-style',
  'naki.checkbox-style',
  'naki.textField-style',
  'naki.listView-style',
];

/// Inserts fallback consumers after their parent has already painted.
class _FallbackHarness extends StatefulComponent {
  final Component child;

  final void Function(_FallbackHarnessState) onReady;

  const _FallbackHarness({required this.child, required this.onReady});

  @override
  State<_FallbackHarness> createState() => _FallbackHarnessState();
}

class _FallbackHarnessState extends State<_FallbackHarness> {
  late Component _child;

  @override
  void initState() {
    super.initState();
    _child = component.child;
    component.onReady(this);
  }

  void show() => setState(() => _child = _componentContent());

  void clear() => setState(() => _child = const div([]));

  @override
  Component build(BuildContext context) => _child;
}

/// Gives each test an independently rebuildable subtree without a style host.
_FallbackHarnessState _pumpFallback(ClientTester tester, Component child) {
  late _FallbackHarnessState harness;
  tester.pumpComponent(
    _FallbackHarness(child: child, onReady: (state) => harness = state),
  );
  addTearDown(() async {
    harness.clear();
    await Future<void>.delayed(Duration.zero);
  });

  return harness;
}

/// Mounts the pilots and migrated families with properties supplied by their CSS.
/// Row and Column need scroll/inset descendants to exercise their shared rules.
Component _componentContent() => div(
  id: 'first-paint-probe',
  styles: const Styles(raw: {'--naki-body-inset-top': '13px'}),
  [
    Button.text('First frame'),
    const Icon(MaterialIcons.icon_content_copy),
    const Row(
      children: [
        div(classes: 'naki-expanded', [
          div(classes: 'naki-fill-scroll', []),
        ]),
      ],
    ),
    const Column(
      scrollable: true,
      children: [div(id: 'inset-probe', [])],
    ),
    const Spinner(),
    const Card(child: div([])),
    const Opacity(opacity: 0.5, child: div(classes: 'opacity-probe', [])),
    Checkbox(onChange: (_) {}),
    TextField(id: 'first-frame-input', type: InputType.text),
    const ListView(children: [div([])]),
  ],
);

/// Reads computed styles inside the first rendering opportunity with the probe.
///
/// Start observing before the action. A delayed overlay may take more than one
/// frame to mount; never skip a frame once its DOM exists, even during entrance
/// animations. Do not await registry notifications, styles, or settling timers.
/// requestAnimationFrame runs before paint, so missing CSS here can flash.
Future<Map<String, String>> _firstFrame(VoidCallback action) {
  final result = Completer<Map<String, String>>();
  var frames = 0;
  var frameId = 0;

  void sample(double timestamp) {
    final root = web.document.querySelector(_probeSelector);

    if (root == null) {
      if (++frames >= 60) {
        result.completeError(
          StateError('Probe did not mount within 60 frames.'),
        );
      } else {
        frameId = web.window.requestAnimationFrame(sample.toJS);
      }
      return;
    }

    String property(String selector, String name) {
      final element = root.querySelector(selector);
      if (element == null) return '<missing $selector>';

      return web.window.getComputedStyle(element).getPropertyValue(name).trim();
    }

    result.complete({
      'button cursor': property('.naki-button', 'cursor'),
      'button border': property('.naki-button', 'border-top-style'),
      'icon display': property('.naki-icon', 'display'),
      'row child alignment': property(
        '.naki-row > .naki-expanded',
        'align-self',
      ),
      'column inset': property('#inset-probe', '--naki-body-inset-top'),
      'spinner width': property('.naki-spinner', 'width'),
      'spinner border': property('.naki-spinner', 'border-top-style'),
      'text selection': property('.naki-text', 'user-select'),
      'card box sizing': property('.naki-card', 'box-sizing'),
      'painting opacity': property('.opacity-probe', 'opacity'),
      'checkbox position': property('.naki-checkbox', 'position'),
      'input padding': property('.naki-input', 'padding-left'),
      'list box sizing': property('.naki-listview', 'box-sizing'),
      'regions': '${web.document.querySelectorAll('#naki-styles').length}',
    });
  }

  frameId = web.window.requestAnimationFrame(sample.toJS);
  addTearDown(() => web.window.cancelAnimationFrame(frameId));
  action();

  return result.future.timeout(const Duration(seconds: 5));
}

const _styled = {
  'button cursor': 'pointer',
  'button border': 'none',
  'icon display': 'inline-block',
  'row child alignment': 'stretch',
  'column inset': '0px',
  'spinner width': '24px',
  'spinner border': 'solid',
  'text selection': 'none',
  'card box sizing': 'border-box',
  'painting opacity': '0.5',
  'checkbox position': 'relative',
  'input padding': '15px',
  'list box sizing': 'border-box',
  'regions': '1',
};

final _fallbackStyled = {..._styled, 'regions': '0'};

/// Requires a cold fallback path so an earlier test cannot mask missing CSS.
void _expectNoComponentStyles() {
  expect(web.document.getElementById('naki-styles'), isNull);

  for (final id in _fallbackStyleIds) {
    expect(
      web.document.getElementById(id)?.textContent ?? '',
      isEmpty,
      reason: id,
    );
  }
}

/// Confirms the passing computed styles came from the dedicated head styles.
void _expectFallbackStyles() {
  expect(web.document.getElementById('naki-styles'), isNull);

  for (final id in _fallbackStyleIds) {
    final element = web.document.getElementById(id);
    expect(element, isA<web.HTMLStyleElement>(), reason: id);
    expect(element!.parentElement, web.document.head, reason: id);
    expect(element.textContent, isNotEmpty, reason: id);
  }
}

/// Exercises the real show helpers and imperative navigation, without awaiting
/// their completion futures (which resolve only when the UI is dismissed).
void _open(String action, BuildContext context) {
  switch (action) {
    case 'showDialog':
      unawaited(
        showDialog<void>(context: context, builder: (_) => _componentContent()),
      );

    case 'showCustomDialog':
      unawaited(
        showCustomDialog<void>(
          context: context,
          builder: (_) => _componentContent(),
        ),
      );

    case 'showModalBottomSheet':
      unawaited(
        showModalBottomSheet<void>(
          context: context,
          builder: (_) => _componentContent(),
        ),
      );

    case 'showSnackbar':
      showSnackbar(
        context,
        Snackbar(
          content: _componentContent(),
          duration: const Duration(minutes: 1),
        ),
      );

    case 'Navigator.push':
      unawaited(
        Navigator.push<void>(
          context,
          NakiPageRoute<void>(builder: (_) => _componentContent()),
        ),
      );
  }
}

/// Runs in the frame sample's microtask continuation, before the same paint.
void _expectHostStyles(String action) {
  if (action == 'Navigator.push') {
    final home = web.document.body!.querySelector('[navigator-home]')!;
    expect(web.window.getComputedStyle(home).display, 'none');
  } else {
    final portal = web.document.body!.querySelector('naki-overlayhost')!;
    expect(web.window.getComputedStyle(portal).display, 'contents');
  }
}

void main() {
  setUp(() {
    // Reproduce a fresh document for the component styles. Removing DOM nodes alone
    // is insufficient: cached head entries can restore or shadow them later.
    // Reset only the component fixture entries, leaving the runner's head intact.
    final head = AttachAdapter.instanceFor(AttachTarget.head);
    head.initialKeyedNodes.removeWhere(
      (id, _) => id.endsWith('-style'),
    );
    for (final entry in head.renderObjects.toList()) {
      if (entry.children.any(
        (node) =>
            node.nodeType == 1 && (node as web.Element).id.endsWith('-style'),
      )) {
        head.unregister(entry);
      }
    }

    final styles = web.document.head!.querySelectorAll(r'style[id$="-style"]');
    for (var i = 0; i < styles.length; i++) {
      final element = styles.item(i)! as web.Element;
      element.textContent = '';
      element.remove();
    }
  });

  testClient('bare migrated components are styled on their initial frame', (
    tester,
  ) async {
    _expectNoComponentStyles();

    final first = await _firstFrame(
      () => _pumpFallback(tester, _componentContent()),
    );

    expect(first, _fallbackStyled);
    _expectFallbackStyles();
  });

  testClient('late fallback consumers are styled on their first frame', (
    tester,
  ) async {
    final harness = _pumpFallback(tester, const div([]));

    // Let the empty parent paint once; the later update must supply its own CSS.
    final ready = Completer<void>();
    web.window.requestAnimationFrame(
      ((double _) {
        web.window.requestAnimationFrame(((double _) => ready.complete()).toJS);
      }).toJS,
    );
    await ready.future;
    _expectNoComponentStyles();

    expect(await _firstFrame(harness.show), _fallbackStyled);
    _expectFallbackStyles();
  });

  for (final action in [
    'showDialog',
    'showCustomDialog',
    'showModalBottomSheet',
    'showSnackbar',
    'Navigator.push',
  ]) {
    testClient('$action uses fallback styles without an app or scaffold', (
      tester,
    ) async {
      late BuildContext launchContext;
      _pumpFallback(
        tester,
        Navigator(
          home: Builder(
            builder: (context) {
              launchContext = context;
              return const div([]);
            },
          ),
        ),
      );
      await Future<void>.delayed(Duration.zero);
      _expectNoComponentStyles();

      final first = await _firstFrame(() => _open(action, launchContext));

      expect(first, _fallbackStyled);
      _expectFallbackStyles();
      _expectHostStyles(action);
    });
  }

  testClient('frame probe detects disabled fallback styles', (tester) async {
    _expectNoComponentStyles();
    expect(
      await _firstFrame(() => _pumpFallback(tester, _componentContent())),
      _fallbackStyled,
    );
    _expectFallbackStyles();

    final sheets = _fallbackStyleIds.map((id) {
      final element = web.document.getElementById(id)! as web.HTMLStyleElement;
      return element.sheet!;
    }).toList();
    addTearDown(() {
      for (final sheet in sheets) {
        sheet.disabled = false;
      }
    });

    final unstyled = await _firstFrame(() {
      for (final sheet in sheets) {
        sheet.disabled = true;
      }
    });

    expect(unstyled['button cursor'], isNot(_fallbackStyled['button cursor']));
    expect(
      unstyled['row child alignment'],
      isNot(_fallbackStyled['row child alignment']),
    );
    expect(unstyled['column inset'], '13px');
    expect(
      unstyled['spinner border'],
      isNot(_fallbackStyled['spinner border']),
    );
  });

  for (final standalone in [false, true]) {
    final shell = standalone ? 'standalone Scaffold' : 'NakiApp';

    for (final action in [
      'showDialog',
      'showCustomDialog',
      'showModalBottomSheet',
      'showSnackbar',
      'Navigator.push',
    ]) {
      testClient('$action in $shell is styled on its first frame', (
        tester,
      ) async {
        late BuildContext launchContext;
        final home = Builder(
          builder: (context) {
            launchContext = context;
            return const div([]);
          },
        );

        tester.pumpComponent(
          standalone ? Scaffold(body: home) : NakiApp(home: home),
        );

        // Establish the shell before opening anything. Only navigator/portal
        // rules may be registered; consumer styles must still start cold.
        await Future<void>.delayed(Duration.zero);
        expect(web.document.querySelector(_probeSelector), isNull);
        final shellStyles = web.document
            .getElementById('naki-styles')!
            .textContent!;
        expect(shellStyles, contains('.hide'));
        expect(shellStyles, contains('naki-overlayhost'));
        for (final selector in [
          '.naki-button',
          '.naki-spinner',
          '.naki-input',
          '.naki-card',
        ]) {
          expect(shellStyles, isNot(contains(selector)));
        }

        final first = await _firstFrame(() => _open(action, launchContext));

        expect(
          first,
          _styled,
          reason: 'Computed styles before the first paint.',
        );
        _expectHostStyles(action);
      });
    }
  }

  testClient('frame probe detects an unstyled subtree when CSS is disabled', (
    tester,
  ) async {
    tester.pumpComponent(NakiApp(home: _componentContent()));
    expect(await _firstFrame(() {}), _styled);

    final element =
        web.document.getElementById('naki-styles')! as web.HTMLStyleElement;
    final sheet = element.sheet!;
    addTearDown(() => sheet.disabled = false);

    final unstyled = await _firstFrame(() => sheet.disabled = true);

    expect(unstyled['button cursor'], isNot(_styled['button cursor']));
    expect(
      unstyled['row child alignment'],
      isNot(_styled['row child alignment']),
    );
    expect(unstyled['column inset'], '13px');
    expect(unstyled['spinner border'], isNot(_styled['spinner border']));
  });
}
