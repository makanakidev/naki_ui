// dart test -p chrome test/models/styles/client_styles_browser_test.dart
@TestOn('browser')
library;

import 'package:jaspr/client.dart' show ClientAppBinding;
import 'package:jaspr/dom.dart' show css, div;
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_test/client_test.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:universal_web/web.dart' as web;

/// What a server-rendered `NakiApp` writes for [_probe]: its rule, then the
/// key list. The hash is the one the server computes, so a match here also
/// shows the browser computes the same.
const _serverStyles =
    '.client-probe{color:rgb(1, 2, 3);}'
    '/*naki-keys client.probe:df099ddf*/';

Component _probe({String color = 'rgb(1, 2, 3)'}) => StyleScope(
  id: 'client.probe',
  rules: [
    css('.client-probe').styles(raw: {'color': color}),
  ],
  child: const div(classes: 'client-probe', []),
);

Future<void> _settle() =>
    Future<void>.delayed(const Duration(milliseconds: 50));

web.Element _add(web.Element parent, String tag, {String? id, String? text}) {
  final element = web.document.createElement(tag);
  if (id != null) element.id = id;
  if (text != null) element.textContent = text;

  parent.appendChild(element);
  return element;
}

/// Adds what a server-rendered `NakiApp` leaves on the page, and roots for
/// `@client` components.
void _renderPage() {
  final head = web.document.head!;
  final body = web.document.body!;

  web.document.documentElement!.setAttribute('data-naki-app', '');

  // Jaspr updates the head between these markers
  head.appendChild(web.document.createComment(r'$'));
  _add(head, 'style', id: 'naki-styles', text: _serverStyles);
  head.appendChild(web.document.createComment('/'));
  _add(head, 'link', id: 'site-css');

  _add(body, 'div', id: 'client-a');
  _add(body, 'div', id: 'client-b');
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

  test(
    'a client component without a host writes no sheet of its own',
    () async {
      _mount('client-a', Button.text('Like'));
      await _settle();

      expect(web.document.getElementById('naki.button-style'), isNull);
      expect(web.document.getElementById('naki.text-style'), isNull);
      expect(_text('naki-client-styles'), contains('.naki-button'));
    },
  );

  test('the client sheet goes right after the head Jaspr manages', () async {
    _mount('client-a', Button.text('Like'));
    await _settle();

    final sheet = web.document.getElementById('naki-client-styles')!;

    expect(sheet.previousSibling?.nodeValue, '/');
    expect(sheet.nextElementSibling?.id, 'site-css');
  });

  test(
    'the client sheet outlasts a head change from another component',
    () async {
      // sets only the title, so Jaspr reads the head before the sheet exists
      final titled = _mount(
        'client-a',
        const Document.head(title: 'Client components'),
      );
      await _settle();

      _mount('client-b', Button.text('Like'));
      await _settle();

      titled.detachRootComponent();
      await _settle();

      expect(_text('naki-client-styles'), contains('.naki-button'));
    },
  );

  test('a client component leaves out rules the server wrote', () async {
    _mount('client-b', _probe());
    await _settle();

    expect(_text('naki-client-styles'), isNot(contains('.client-probe')));
    expect(_text('naki-styles'), _serverStyles);
    expect(
      web.window
          .getComputedStyle(web.document.querySelector('div.client-probe')!)
          .color,
      'rgb(1, 2, 3)',
    );
  });

  test('a client component keeps rules that differ from the server', () async {
    _mount('client-b', _probe(color: 'rgb(4, 5, 6)'));
    await _settle();

    expect(_text('naki-client-styles'), contains('rgb(4, 5, 6)'));
  });
}
