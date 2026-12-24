// dart test -p chrome test/theme/island_theme_browser_test.dart
@TestOn('browser')
library;

import 'package:jaspr/client.dart' show ClientAppBinding;
import 'package:jaspr/dom.dart' show Color, css, div;
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_test/client_test.dart';
import 'package:naki_ui/framework.dart' show ThemeMode;
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/theme.dart';
import 'package:universal_web/web.dart' as web;

const _teal = ColorSeed(tide: Color('#0f766e'));

const _pageTokens = ':root{--naki-tide:#123456;}';
const _pageStyles = '.server-only{color:red;}';

Future<void> _settle() =>
    Future<void>.delayed(const Duration(milliseconds: 50));

web.HTMLElement get _root => web.document.documentElement! as web.HTMLElement;

String _variable(String name, String selector) => web.window
    .getComputedStyle(web.document.querySelector(selector)!)
    .getPropertyValue(name)
    .trim();

/// The hex colour `--naki-tide` resolves to on [selector]'s element.
String _tide(String selector) => _variable('--naki-tide', selector);

Component _probe(String id) => div(id: id, const []);

web.Element _add(web.Element parent, String tag, {String? id, String? text}) {
  final element = web.document.createElement(tag);
  if (id != null) element.id = id;
  if (text != null) element.textContent = text;

  parent.appendChild(element);
  return element;
}

/// Adds what a server-rendered [NakiApp] leaves on the page, and two island
/// roots.
void _renderPage() {
  final head = web.document.head!;
  final body = web.document.body!;

  _root.setAttribute('data-naki-app', '');

  // Jaspr updates the head between these markers
  head.appendChild(web.document.createComment(r'$'));
  _add(head, 'style', id: 'naki-styles', text: _pageStyles);
  _add(head, 'style', id: 'naki-island-styles');
  _add(head, 'style', id: 'naki-tokens', text: _pageTokens);
  head.appendChild(web.document.createComment('/'));

  _add(body, 'div', id: 'island-a');
  _add(body, 'div', id: 'island-b');
}

/// Mounts [component] as an app of its own, as Jaspr does for each
/// `@client` component.
ClientAppBinding _mount(String id, Component component) {
  final binding = ClientAppBinding()
    ..attachRootComponent(component, attachTo: '#$id');

  addTearDown(() {
    if (binding.rootElement != null) binding.detachRootComponent();
  });

  return binding;
}

String _text(String id) => web.document.getElementById(id)?.textContent ?? '';

void main() {
  setUpAll(_renderPage);
  tearDown(() => _root.className = '');

  group('islands on a page rendered by NakiApp', () {
    test('keep the page theme and styles', () async {
      _mount(
        'island-a',
        NakiThemeProvider(
          mode: ThemeMode.dark,
          builder: (_) => const Scaffold(body: NakiText('A')),
        ),
      );
      _mount('island-b', const Scaffold(body: NakiText('B')));
      await _settle();

      expect(_text('naki-tokens'), _pageTokens);
      expect(_text('naki-styles'), _pageStyles);
      expect(_tide('html'), '#123456');

      // the islands' own styles go in one element, after the page's
      expect(web.document.querySelectorAll('#naki-island-styles').length, 1);
      expect(_text('naki-island-styles'), contains('.naki-text'));
    });

    test('keep their styles when another island is removed', () async {
      Component styled(String name) => NakiThemeProvider(
        builder: (_) => StyleScope(
          id: name,
          rules: [
            css('.$name').styles(raw: {'color': 'red'}),
          ],
          child: _probe(name),
        ),
      );

      final first = _mount('island-a', styled('first'));
      final second = _mount('island-b', styled('second'));
      await _settle();

      expect(_text('naki-island-styles'), contains('.first'));
      expect(_text('naki-island-styles'), contains('.second'));

      first.detachRootComponent();
      await _settle();

      expect(_text('naki-island-styles'), isNot(contains('.first')));
      expect(_text('naki-island-styles'), contains('.second'));

      second.detachRootComponent();
      await _settle();

      expect(_text('naki-island-styles'), isEmpty);
    });

    test('allocate ids that no other island has', () async {
      Component field() => NakiThemeProvider(
        builder: (_) => Column(
          children: [
            Switch(onChange: (_) {}),
            Switch(onChange: (_) {}),
          ],
        ),
      );

      _mount('island-a', field());
      _mount('island-b', field());
      await _settle();

      final ids = <String>[];
      final elements = web.document.querySelectorAll('[id*="_nakidom_"]');
      for (var i = 0; i < elements.length; i++) {
        ids.add((elements.item(i)! as web.Element).id);
      }

      expect(ids, isNotEmpty);
      expect(ids.toSet(), hasLength(ids.length));
      expect(ids.every((id) => id.contains('_nakidom_island-')), isTrue);
    });

    test('keep their styles when the head changes', () async {
      _mount(
        'island-a',
        NakiThemeProvider(
          builder: (_) => StyleScope(
            id: 'lasting',
            rules: [
              css('.lasting').styles(raw: {'color': 'red'}),
            ],
            child: _probe('lasting'),
          ),
        ),
      );
      await _settle();

      _mount('island-b', const Document.head(meta: {'late': 'true'}));
      await _settle();

      expect(web.document.querySelector('meta[name="late"]'), isNotNull);
      expect(_text('naki-island-styles'), contains('.lasting'));
      expect(_text('naki-styles'), _pageStyles);
    });

    test('take a colour seed', () async {
      _mount(
        'island-a',
        NakiThemeProvider(
          mode: ThemeMode.light,
          colorSeed: _teal,
          builder: (_) => _probe('seeded'),
        ),
      );
      await _settle();

      expect(_tide('#seeded'), _teal.palette.tide[40].value);
      expect(_tide('html'), '#123456');
    });

    test('switch the page with setMode, not with mode', () async {
      late _ModeHarnessState harness;
      late BuildContext inner;

      _mount(
        'island-a',
        _ModeHarness(
          onReady: (state) => harness = state,
          onBuild: (context) => inner = context,
        ),
      );
      await _settle();

      harness.mode = ThemeMode.dark;
      await _settle();

      expect(
        web.document.querySelector('#mode')!.className,
        contains('naki-dark-mode'),
      );
      expect(_root.className, isEmpty);

      NakiThemeProvider.setMode(inner, ThemeMode.light);
      await _settle();
      await _settle();

      expect(_root.className, contains('naki-light-mode'));
    });

    test('render a NakiApp as its body only', () async {
      _mount('island-b', const Scaffold(body: NakiText('Beside')));
      _mount(
        'island-a',
        NakiApp(
          title: 'Island',
          home: const Scaffold(body: NakiText('Inside')),
        ),
      );
      await _settle();

      expect(_text('island-a'), contains('Inside'));
      expect(_text('island-b'), contains('Beside'));

      // the page's head, theme and styles stay as the server left them
      expect(web.document.title, isNot('Island'));
      expect(_text('naki-tokens'), _pageTokens);
      expect(_text('naki-styles'), _pageStyles);
      expect(_tide('html'), '#123456');
      expect(_text('naki-island-styles'), contains('.naki-text'));
    });
  });
}

/// Changes the mode of an island's provider in place.
class _ModeHarness extends StatefulComponent {
  final void Function(_ModeHarnessState) onReady;
  final ValueChanged<BuildContext> onBuild;

  const _ModeHarness({required this.onReady, required this.onBuild});

  @override
  State<_ModeHarness> createState() => _ModeHarnessState();
}

class _ModeHarnessState extends State<_ModeHarness> {
  ThemeMode _mode = ThemeMode.light;

  set mode(ThemeMode value) => setState(() => _mode = value);

  @override
  void initState() {
    super.initState();
    component.onReady(this);
  }

  @override
  Component build(BuildContext context) => NakiThemeProvider(
    mode: _mode,
    builder: (context) {
      component.onBuild(context);
      return _probe('mode');
    },
  );
}
