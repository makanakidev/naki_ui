@TestOn('browser')
library;

import 'dart:async';

import 'package:jaspr/dom.dart' show Styles, css, div;
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_test/client_test.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/src/components/basics/styles.dart' show BasicsStyles;
import 'package:naki_ui/src/models/styles/index.dart'
    show StyleHost, StyleRegistry;
import 'package:universal_web/web.dart' as web;

import 'fixtures/custom_style_rules.dart';

/// Allows component rebuilds and the registry's batched notification to finish.
Future<void> _settle() =>
    Future<void>.delayed(const Duration(milliseconds: 50));

String get _css =>
    web.document.getElementById('naki-styles')?.textContent ?? '';

/// Controls mounted owners and the registry supplied to one persistent host.
class _StyleHarness extends StatefulComponent {
  final StyleRegistry registry;
  final void Function(_StyleHarnessState) onReady;

  const _StyleHarness({required this.registry, required this.onReady});

  @override
  State<_StyleHarness> createState() => _StyleHarnessState();
}

class _StyleHarnessState extends State<_StyleHarness> {
  late StyleRegistry registry;
  bool first = true;
  bool second = true;

  @override
  void initState() {
    super.initState();
    registry = component.registry;
    component.onReady(this);
  }

  /// Changes owners without recreating the host or remaining button state.
  void update({bool? first, bool? second, StyleRegistry? registry}) {
    setState(() {
      this.first = first ?? this.first;
      this.second = second ?? this.second;
      this.registry = registry ?? this.registry;
    });
  }

  @override
  Component build(BuildContext context) {
    return StyleHost(
      registry: registry,
      child: div([
        if (first) Button.text('First', key: const ValueKey('first')),
        if (second) Button.text('Second', key: const ValueKey('second')),
      ]),
    );
  }
}

void main() {
  testClient('custom rules parse, apply, update, and release in the region', (
    tester,
  ) async {
    final registry = StyleRegistry();
    addTearDown(registry.dispose);
    tester.pumpComponent(
      StyleHost(
        registry: registry,
        child: const div(
          styles: Styles(
            raw: {
              'container-type': 'inline-size',
              'width': '200px',
              '--naki-test-size': '20px',
            },
          ),
          [div(classes: 'custom-rule-probe', [])],
        ),
      ),
    );
    final lease = registry.register('custom-rules', customStyleRules())!;
    await _settle();

    final probe = web.document.querySelector('.custom-rule-probe')!;
    final region =
        web.document.getElementById('naki-styles')! as web.HTMLStyleElement;
    final rules = region.sheet!.cssRules;

    expect(rules.length, 3);
    expect(rules.item(0)!.cssText, startsWith('@property'));
    expect(rules.item(1)!.cssText, startsWith('@container'));
    expect(rules.item(2)!.cssText, startsWith('@starting-style'));
    expect(region.textContent, isNot(contains('\n')));
    expect(web.window.getComputedStyle(probe).width, '7px');
    expect(web.window.getComputedStyle(probe).height, '11px');

    lease.update(customStyleRules(height: 17));
    await _settle();
    expect(web.window.getComputedStyle(probe).height, '17px');

    lease.release();
    await _settle();
    expect(registry.css, isEmpty);
    expect(region.textContent, isEmpty);
  });

  testClient('shared owners retain CSS until the last button unmounts', (
    tester,
  ) async {
    final registry = StyleRegistry();
    late _StyleHarnessState harness;

    tester.pumpComponent(
      _StyleHarness(registry: registry, onReady: (state) => harness = state),
    );
    await _settle();

    expect(registry.length, 2);
    expect(_css, contains('.naki-button'));
    expect(
      web.document.head!.querySelectorAll('#naki-styles').length,
      1,
    );

    harness.update(first: false);
    await _settle();

    expect(registry.length, 2);
    expect(_css, contains('.naki-button'));

    harness.update(second: false);
    await _settle();

    expect(registry.length, 0);
    expect(_css, isEmpty);
  });

  testClient(
    'registry replacement transfers ownership and detaches listeners',
    (tester) async {
      final first = StyleRegistry();
      final second = StyleRegistry();
      late _StyleHarnessState harness;

      tester.pumpComponent(
        _StyleHarness(registry: first, onReady: (state) => harness = state),
      );
      await _settle();

      harness.update(registry: second);
      await _settle();

      expect(first.length, 0);
      expect(second.length, 2);
      expect(_css, contains('.naki-button'));

      tester.binding.detachRootComponent();
      await _settle();

      expect(second.length, 0);
      expect(second.isDisposed, isFalse);
      expect(web.document.getElementById('naki-styles'), isNull);

      final lease = second.register('late', BasicsStyles.button);
      await _settle();

      expect(web.document.getElementById('naki-styles'), isNull);
      lease!.release();
      first.dispose();
      second.dispose();
    },
  );

  testClient('async loading injects and then removes Spinner rules', (
    tester,
  ) async {
    final completed = Completer<void>();

    tester.pumpComponent(
      StyleHost(
        child: Button.text(
          'Load',
          showLoadingIndicator: true,
          onTap: () => completed.future,
        ),
      ),
    );
    await _settle();

    expect(_css, isNot(contains('.naki-spinner')));

    (web.document.querySelector('button')! as web.HTMLElement).click();
    await _settle();

    expect(_css, contains('.naki-spinner'));
    expect(
      web.window
          .getComputedStyle(web.document.querySelector('naki-spinner')!)
          .display,
      isNot('inline'),
    );

    completed.complete();
    await _settle();

    expect(_css, isNot(contains('.naki-spinner')));
    expect(_css, contains('.naki-button'));
  });

  testClient('NakiApp and nested Scaffold mount exactly one head region', (
    tester,
  ) async {
    tester.pumpComponent(
      NakiApp(
        home: const Scaffold(
          body: Column(
            children: [
              Row(children: [Icon(MaterialIcons.icon_content_copy)]),
              Spinner(),
            ],
          ),
        ),
      ),
    );
    await _settle();

    expect(
      web.document.head!.querySelectorAll('#naki-styles').length,
      1,
    );
    expect(_css, contains('.naki-column'));
    expect(_css, contains('.naki-row'));
    expect(_css, contains('.naki-icon'));
    expect(_css, contains('.naki-spinner'));
  });

  testClient('standalone Scaffold supplies its own style region', (
    tester,
  ) async {
    tester.pumpComponent(const Scaffold(body: Spinner()));
    await _settle();

    expect(
      web.document.head!.querySelectorAll('#naki-styles').length,
      1,
    );
    expect(_css, contains('.naki-spinner'));
  });

  testClient('rule updates repaint the existing region and release cleans up', (
    tester,
  ) async {
    final registry = StyleRegistry();

    tester.pumpComponent(
      StyleHost(
        registry: registry,
        child: const div(classes: 'style-probe', []),
      ),
    );

    final lease = registry.register('probe', [
      css('.style-probe').styles(raw: {'color': 'red'}),
    ]);
    await _settle();

    final probe = web.document.querySelector('.style-probe')!;
    expect(web.window.getComputedStyle(probe).color, 'rgb(255, 0, 0)');
    expect(_css, '.style-probe{color:red;}');

    lease!.update([
      css('.style-probe').styles(raw: {'color': 'blue'}),
    ]);
    await _settle();

    expect(web.window.getComputedStyle(probe).color, 'rgb(0, 0, 255)');
    expect(_css, '.style-probe{color:blue;}');
    expect(web.document.querySelectorAll('#naki-styles').length, 1);

    lease.release();
    await _settle();

    expect(_css, isEmpty);
  });

  testClient('hydration adopts SSR styles without duplicating the node', (
    tester,
  ) async {
    final existing = web.HTMLStyleElement()
      ..id = 'naki-styles'
      ..textContent = BasicsStyles.button
          .map((rule) => rule.toCss())
          .join('\n');
    web.document.head!.appendChild(existing);

    tester.pumpComponent(StyleHost(child: Button.text('Hydrated')));
    await _settle();

    expect(
      web.document.getElementById('naki-styles'),
      same(existing),
    );
    expect(web.document.querySelectorAll('#naki-styles').length, 1);
    expect(existing.textContent, contains('.naki-button'));

    tester.binding.detachRootComponent();
    await _settle();

    expect(existing.textContent, isEmpty);
  });

  testClient('host disposal clears owned registry and pending work', (
    tester,
  ) async {
    late StyleRegistry registry;

    tester.pumpComponent(
      StyleHost(
        child: Builder(
          builder: (context) {
            registry = StyleRegistry.maybeOf(context)!;
            return Button.text('Owned');
          },
        ),
      ),
    );
    await _settle();

    tester.binding.detachRootComponent();
    await _settle();

    expect(registry.isDisposed, isTrue);
    expect(registry.length, 0);
    expect(web.document.getElementById('naki-styles'), isNull);
  });
}
