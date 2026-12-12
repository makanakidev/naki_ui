import 'package:jaspr/dom.dart';
import 'package:naki_ui/src/models/styles/index.dart' show StyleRegistry;

List<StyleRule> _rules(String color) => [
  css('.probe').styles(raw: {'color': color}),
];

/// Exercises fallback behavior in a VM process with assertions disabled.
void main() {
  var assertionsEnabled = false;
  assert(assertionsEnabled = true);
  _check(!assertionsEnabled, 'Assertions must be disabled for this fixture.');

  final registry = StyleRegistry();
  _check(registry.register('', _rules('red')) == null, 'Empty key accepted.');

  final first = registry.register('probe', _rules('red'))!;
  final second = registry.register('probe', _rules('red'))!;
  final original = registry.css;

  _check(
    registry.register('probe', _rules('blue')) == null,
    'Conflicting registration accepted.',
  );
  _check(first.update(_rules('blue')) == null, 'Conflicting update accepted.');
  _check(registry.css == original, 'Rejected rules changed existing CSS.');

  first.release();
  _check(first.update(_rules('blue')) == null, 'Released handle updated.');
  second.release();
  _check(registry.css.isEmpty, 'Rejected owner leaked a reference.');

  final handle = registry.register('probe', _rules('red'))!;
  registry.dispose();

  _check(
    registry.register('late', _rules('red')) == null,
    'Disposed register.',
  );
  _check(handle.update(_rules('blue')) == null, 'Disposed update.');
  registry.addListener(() => throw StateError('Disposed listener notified.'));
  handle.release();

  _check(registry.length == 0, 'Disposed registry mutated.');
}

void _check(bool condition, String message) {
  if (!condition) throw StateError(message);
}
