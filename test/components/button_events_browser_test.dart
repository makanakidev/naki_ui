@TestOn('browser')
library;

import 'dart:async';

import 'package:jaspr/dom.dart' show ButtonType;
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_test/client_test.dart';
import 'package:naki_ui/framework.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:universal_web/web.dart' as web;

/// Waits for button rebuilds and async callback completion.
Future<void> _settle() =>
    Future<void>.delayed(const Duration(milliseconds: 50));

/// Finds the native button rendered by the current test component.
web.HTMLElement get _button =>
    web.document.querySelector('button')! as web.HTMLElement;

/// Rebuilds one Button state with replacement callbacks and disabled flags.
class _ButtonHarness extends StatefulComponent {
  final void Function(_ButtonHarnessState) onReady;

  const _ButtonHarness({required this.onReady});

  @override
  State<_ButtonHarness> createState() => _ButtonHarnessState();
}

class _ButtonHarnessState extends State<_ButtonHarness> {
  Events? events;
  bool disabled = false;

  @override
  void initState() {
    super.initState();
    component.onReady(this);
  }

  /// Replaces event configuration while retaining the existing button state.
  void update(Events? next, {bool disabled = false}) {
    setState(() {
      events = next;
      this.disabled = disabled;
    });
  }

  @override
  Component build(BuildContext context) {
    return Button.text(
      'Action',
      events: events,
      disabled: disabled,
    );
  }
}

void main() {
  testClient('Events.onClick alone receives the browser click', (tester) async {
    web.Event? received;

    tester.pumpComponent(
      Button.text(
        'Action',
        events: Events(onClick: (event) => received = event),
      ),
    );

    final event = web.MouseEvent('click');
    _button.dispatchEvent(event);
    await _settle();

    expect(received, same(event));
  });

  testClient('validation runs before the event action', (tester) async {
    var valid = false;
    var calls = 0;

    tester.pumpComponent(
      FormBuilder(
        formKey: GlobalNodeKey<web.HTMLFormElement>(),
        children: [
          TextField(
            id: 'button-event-field',
            type: .text,
            validator: (_) => valid ? null : 'Invalid value',
          ),
          Button.text(
            'Action',
            validateForm: true,
            events: Events(onClick: (_) => calls++),
          ),
        ],
      ),
    );
    await _settle();

    _button.click();
    await _settle();

    expect(calls, 0);

    valid = true;
    _button.click();
    await _settle();

    expect(calls, 1);
  });

  testClient('onTap takes precedence without dropping other events', (
    tester,
  ) async {
    var taps = 0;
    var clicks = 0;
    var focuses = 0;

    tester.pumpComponent(
      Button.text(
        'Action',
        onTap: () => taps++,
        events: Events(
          onClick: (_) => clicks++,
          onFocus: (_) => focuses++,
        ),
      ),
    );

    _button.focus();
    _button.click();
    await _settle();

    expect(taps, 1);
    expect(clicks, 0);
    expect(focuses, 1);
  });

  testClient('rebuilds replace and remove event callbacks', (tester) async {
    late _ButtonHarnessState harness;
    var first = 0;
    var second = 0;

    tester.pumpComponent(_ButtonHarness(onReady: (state) => harness = state));

    harness.update(Events(onClick: (_) => first++));
    await _settle();
    _button.click();
    await _settle();

    harness.update(Events(onClick: (_) => second++));
    await _settle();
    _button.click();
    await _settle();

    harness.update(null);
    await _settle();
    _button.click();
    await _settle();

    expect(first, 1);
    expect(second, 1);
  });

  testClient('disabled buttons reject synthetic clicks too', (tester) async {
    var calls = 0;

    tester.pumpComponent(
      Button.text(
        'Action',
        disabled: true,
        events: Events(onClick: (_) => calls++),
      ),
    );

    _button.dispatchEvent(web.MouseEvent('click'));
    await _settle();

    expect(calls, 0);
    expect(_button.hasAttribute('disabled'), isTrue);
  });

  testClient('async onTap retains loading and duplicate-click protection', (
    tester,
  ) async {
    final complete = Completer<void>();
    var calls = 0;

    tester.pumpComponent(
      Button.text(
        'Action',
        showLoadingIndicator: true,
        onTap: () async {
          calls++;
          await complete.future;
        },
      ),
    );

    _button.click();
    await _settle();
    _button.click();
    await _settle();

    expect(calls, 1);
    expect(_button.textContent, isNot(contains('Action')));

    complete.complete();
    await _settle();

    expect(_button.textContent, contains('Action'));
  });

  testClient('event action follows managed submit behavior', (tester) async {
    var clicks = 0;
    var submits = 0;

    tester.pumpComponent(
      FormBuilder(
        formKey: GlobalNodeKey<web.HTMLFormElement>(),
        onSubmit: () => submits++,
        children: [
          Button.text(
            'Action',
            type: ButtonType.submit,
            events: Events(onClick: (_) => clicks++),
          ),
        ],
      ),
    );

    _button.click();
    await _settle();

    expect(clicks, 1);
    expect(submits, 0);
    expect(_button.getAttribute('type'), 'button');
  });
}
