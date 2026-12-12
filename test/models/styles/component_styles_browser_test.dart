@TestOn('browser')
library;

import 'dart:async';
import 'dart:js_interop';

import 'package:jaspr/dom.dart' show div;
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_test/client_test.dart';
import 'package:naki_ui/src/models/styles/index.dart'
    show StyleHost, StyleRegistry;
import 'package:universal_web/web.dart' as web;

import 'fixtures/component_style_cases.dart';

/// Samples DOM and CSS before the browser paints, without a settling timer.
Future<void> _frame() {
  final completed = Completer<void>();
  web.window.requestAnimationFrame(((double _) => completed.complete()).toJS);
  return completed.future;
}

/// Keeps one host mounted while removing its only styled subtree.
class _ConsumerHarness extends StatefulComponent {
  final Component child;
  final StyleRegistry registry;
  final void Function(_ConsumerHarnessState) onReady;

  const _ConsumerHarness({
    required this.child,
    required this.registry,
    required this.onReady,
  });

  @override
  State<_ConsumerHarness> createState() => _ConsumerHarnessState();
}

class _ConsumerHarnessState extends State<_ConsumerHarness> {
  bool _visible = true;

  @override
  void initState() {
    super.initState();
    component.onReady(this);
  }

  void hide() => setState(() => _visible = false);

  @override
  Component build(BuildContext context) => StyleHost(
    registry: component.registry,
    child: _visible ? component.child : const div([]),
  );
}

void main() {
  for (final sample in componentStyleCases) {
    testClient('${sample.name} injects before paint and releases on removal', (
      tester,
    ) async {
      final registry = StyleRegistry();
      addTearDown(registry.dispose);
      late _ConsumerHarnessState harness;

      tester.pumpComponent(
        _ConsumerHarness(
          registry: registry,
          child: sample.build(),
          onReady: (state) => harness = state,
        ),
      );
      await _frame();

      final region = web.document.getElementById('naki-styles')!;
      expect(region.textContent, contains(sample.selector));
      expect(registry.length, greaterThan(0));
      expect(web.document.querySelectorAll('#naki-styles').length, 1);

      harness.hide();
      await _frame();

      expect(registry.length, 0);
      expect(registry.css, isEmpty);
      expect(region.textContent, isEmpty);
    });
  }
}
